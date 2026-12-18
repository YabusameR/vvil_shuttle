local peds = {}
local shelters = {}
local blips = {}
local moving = false
local OPTION = 'vvil_shuttle:menu'

local function isFree(place)
    return place.free == true or (Config.Fare or 0) <= 0
end

local function travel(dest, destIndex)
    if moving then return end
    if IsPedInAnyVehicle(cache.ped, false) then
        lib.notify({ description = T('in_vehicle'), type = 'error' })
        return
    end
    moving = true
    if not isFree(dest) then
        -- The server checks the destination and takes the fare
        local ok, how = lib.callback.await('vvil_shuttle:pay', false, destIndex)
        if not ok then
            lib.notify({ description = T('no_money', Config.Fare), type = 'error' })
            moving = false
            return
        end
        if how == 'cash' or how == 'bank' then
            lib.notify({ description = T('paid_' .. how, Config.Fare), type = 'inform' })
        end
    end
    DoScreenFadeOut(Config.FadeMs)
    while not IsScreenFadedOut() do Wait(50) end
    local ped = cache.ped
    SetEntityCoords(ped, dest.land.x, dest.land.y, dest.land.z - 1.0, false, false, false, false)
    SetEntityHeading(ped, dest.land.w)
    local t = GetGameTimer()
    while not HasCollisionLoadedAroundEntity(ped) and GetGameTimer() - t < 5000 do Wait(50) end
    Wait(300)
    DoScreenFadeIn(Config.FadeMs)
    lib.notify({ description = T('arrived', dest.label), type = 'success' })
    moving = false
end

-- Every stop except the current one: free destinations first, then paid ones
local function openMenu(fromIndex)
    local options = {}
    for _, wantFree in ipairs({ true, false }) do
        for i, place in ipairs(Config.Places) do
            if i ~= fromIndex and isFree(place) == wantFree then
                options[#options + 1] = {
                    title = place.label,
                    description = wantFree and T('free') or T('fare', Config.Fare),
                    icon = place.icon,
                    onSelect = function() travel(place, i) end,
                }
            end
        end
    end
    lib.registerContext({ id = 'vvil_shuttle_menu', title = T('menu_title'), options = options })
    lib.showContext('vvil_shuttle_menu')
end

-- Ground z under a point, if it is close to the configured z (so a slightly wrong z neither floats nor sinks)
local function groundZ(v)
    local found, ground = GetGroundZFor_3dCoord(v.x, v.y, v.z + 1.5, false)
    if found and math.abs(ground - v.z) < 3.0 then return ground end
    return v.z
end

-- Heading snapped to the nearest road (parallel or perpendicular), when Config.ShelterAlignToRoad is on
local function shelterHeading(s)
    if not Config.ShelterAlignToRoad then return s.w end
    local found, _, roadHeading = GetClosestVehicleNodeWithHeading(s.x, s.y, s.z, 1, 3.0, 0)
    if not found then return s.w end
    local best, bestDiff = s.w, 360.0
    for k = 0, 3 do
        local h = (roadHeading + k * 90.0) % 360.0
        local diff = math.abs((h - s.w + 180.0) % 360.0 - 180.0)
        if diff < bestDiff then best, bestDiff = h, diff end
    end
    return bestDiff <= 20.0 and best or s.w
end

local function spawnStop(i, place)
    if peds[i] and DoesEntityExist(peds[i]) then return end
    local hash = joaat(Config.PedModel)
    if not lib.requestModel(hash, 10000) then return end
    local ped = CreatePed(4, hash, place.ped.x, place.ped.y, groundZ(place.ped), place.ped.w, false, false)
    SetModelAsNoLongerNeeded(hash)
    FreezeEntityPosition(ped, true)
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetPedCanRagdoll(ped, false)
    TaskStartScenarioInPlace(ped, 'WORLD_HUMAN_CLIPBOARD', 0, true)
    exports.ox_target:addLocalEntity(ped, {
        {
            name = OPTION,
            icon = 'fa-solid fa-van-shuttle',
            label = T('target'),
            distance = 2.5,
            onSelect = function() openMenu(i) end,
        },
    })
    peds[i] = ped

    local s = place.shelter
    local model = joaat(Config.ShelterModel)
    if s and lib.requestModel(model, 10000) then
        local obj = CreateObjectNoOffset(model, s.x, s.y, groundZ(s), false, false, false)
        SetEntityHeading(obj, shelterHeading(s))
        FreezeEntityPosition(obj, true)
        SetModelAsNoLongerNeeded(model)
        shelters[i] = obj
    end
end

local function removeStop(i)
    local ped = peds[i]
    if ped and DoesEntityExist(ped) then
        exports.ox_target:removeLocalEntity(ped, OPTION)
        DeleteEntity(ped)
    end
    peds[i] = nil
    if shelters[i] and DoesEntityExist(shelters[i]) then DeleteEntity(shelters[i]) end
    shelters[i] = nil
end

for i, place in ipairs(Config.Places) do
    lib.points.new({
        coords = place.ped.xyz,
        distance = Config.SpawnDistance,
        onEnter = function() spawnStop(i, place) end,
        onExit = function() removeStop(i) end,
    })

    if place.blip then
        local b = AddBlipForCoord(place.ped.x, place.ped.y, place.ped.z)
        SetBlipSprite(b, Config.Blip.sprite)
        SetBlipColour(b, Config.Blip.color)
        SetBlipScale(b, Config.Blip.scale)
        SetBlipAsShortRange(b, true)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentSubstringPlayerName(Config.Blip.label or T('blip'))
        EndTextCommandSetBlipName(b)
        blips[#blips + 1] = b
    end
end

AddEventHandler('onResourceStop', function(res)
    if res ~= GetCurrentResourceName() then return end
    for i in pairs(peds) do removeStop(i) end
    for i in pairs(shelters) do removeStop(i) end
    for _, b in ipairs(blips) do RemoveBlip(b) end
    if moving then DoScreenFadeIn(0) end
end)
