-- Takes the fare for paid destinations: cash first, then bank.
-- Works with qbx_core, qb-core or es_extended, whichever is running. Without one of them, paid rides are refused.

local function bridge()
    if GetResourceState('qbx_core') == 'started' then
        return {
            get = function(src, account)
                local p = exports.qbx_core:GetPlayer(src)
                return p and p.PlayerData.money[account] or 0
            end,
            take = function(src, account, amount, reason)
                local p = exports.qbx_core:GetPlayer(src)
                return p and p.Functions.RemoveMoney(account, amount, reason) or false
            end,
        }
    elseif GetResourceState('qb-core') == 'started' then
        local QBCore = exports['qb-core']:GetCoreObject()
        return {
            get = function(src, account)
                local p = QBCore.Functions.GetPlayer(src)
                return p and p.PlayerData.money[account] or 0
            end,
            take = function(src, account, amount, reason)
                local p = QBCore.Functions.GetPlayer(src)
                return p and p.Functions.RemoveMoney(account, amount, reason) or false
            end,
        }
    elseif GetResourceState('es_extended') == 'started' then
        local ESX = exports.es_extended:getSharedObject()
        local name = { cash = 'money', bank = 'bank' }
        return {
            get = function(src, account)
                local p = ESX.GetPlayerFromId(src)
                local a = p and p.getAccount(name[account])
                return a and a.money or 0
            end,
            take = function(src, account, amount)
                local p = ESX.GetPlayerFromId(src)
                if not p then return false end
                p.removeAccountMoney(name[account], amount)
                return true
            end,
        }
    end
end

local money

lib.callback.register('vvil_shuttle:pay', function(src, destIndex)
    local place = Config.Places[tonumber(destIndex) or 0]
    if not place or place.free then return true, 'free' end
    local fare = Config.Fare or 0
    if fare <= 0 then return true, 'free' end
    money = money or bridge()
    if not money then
        print('[vvil_shuttle] Paid rides need qbx_core, qb-core or es_extended. Set Config.Fare = 0 to make every ride free.')
        return false
    end
    local reason = ('vvil_shuttle: %s'):format(place.label)
    for _, account in ipairs({ 'cash', 'bank' }) do
        if money.get(src, account) >= fare and money.take(src, account, fare, reason) then
            return true, account
        end
    end
    return false
end)
