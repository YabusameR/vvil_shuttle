Config = {}

-- Language for menus and notifications: 'ja' or 'en' (see locales.lua)
Config.Locale = 'en'

-- Driver ped standing at each stop
Config.PedModel = 's_m_m_gentransport'
-- Bus shelter prop placed at stops that have `shelter` (a GTA V base-game prop, no download needed)
Config.ShelterModel = 'prop_busstop_05'
-- true: snap the shelter heading to be parallel/perpendicular to the nearest road (within 20 degrees of `shelter.w`)
Config.ShelterAlignToRoad = false

-- Fare for destinations without `free = true`. Paid from cash first, then bank. 0 makes every ride free.
-- Needs qbx_core, qb-core or es_extended on the server (see server.lua)
Config.Fare = 100

-- Driver and shelter appear when a player is within this distance (meters) of the stop, and are removed when they leave
Config.SpawnDistance = 50.0
-- Screen fade time (ms) for the ride
Config.FadeMs = 800

-- Map blip for stops with `blip = true`. label = nil uses the locale text
Config.Blip = { sprite = 198, color = 5, scale = 0.6, label = nil }

--[[
Stops. Every driver offers rides to every other stop. Free destinations are listed first.

  label    Name shown in the menu
  icon     Font Awesome icon name for the menu (without "fa-")
  free     true: riding TO this stop is free (otherwise Config.Fare is charged)
  blip     true: show a map blip at this stop
  ped      vec4(x, y, z, heading) of the driver. z is the ground under the feet (player z - 1.0).
           The driver is snapped to the ground, so small height errors are fine.
  land     vec4(x, y, z, heading) where riders arrive. Use the player's coordinates as shown by a coords tool.
  shelter  (optional) vec4(x, y, z, heading) of the bus shelter. z is the ground, heading faces the road.

The stops below are an example from the Virtual Village server.
]]
Config.Places = {
    { label = 'Diamond Casino', icon = 'dice', free = true,
      ped = vec4(912.76, 72.30, 78.15, 248.7), land = vec4(911.72, 71.22, 79.15, 316.1),
      shelter = vec4(913.73, 73.37, 78.16, 46.1) },
    { label = 'Del Perro Pier', icon = 'dice', free = true,
      ped = vec4(-1807.00, -1188.76, 12.02, 77.7), land = vec4(-1805.99, -1187.65, 13.02, 137.7),
      shelter = vec4(-1807.81, -1189.58, 12.02, 227.7) },
    { label = 'Legion Square', icon = 'location-dot', blip = true,
      ped = vec4(231.20, -968.81, 28.34, 99.6), land = vec4(231.73, -967.40, 29.34, 159.2),
      shelter = vec4(230.71, -970.20, 28.34, 249.2) },
    { label = 'Paleto Bay', icon = 'location-dot', blip = true,
      ped = vec4(99.86, 6454.91, 30.42, 244.5), land = vec4(98.82, 6453.82, 31.42, 316.3),
      shelter = vec4(100.67, 6455.97, 30.42, 46.3) },
    { label = 'Pink Cage Motel', icon = 'bed', blip = true,
      ped = vec4(327.31, -247.22, 52.89, 34.0), land = vec4(328.70, -247.79, 53.89, 67.8),
      shelter = vec4(326.10, -246.57, 52.89, 157.8) },
    { label = 'Pillbox Hill Medical Center', icon = 'hospital', blip = true,
      ped = vec4(278.70, -586.97, 42.32, 279.5), land = vec4(278.15, -588.36, 43.32, 338.3),
      shelter = vec4(279.52, -585.63, 42.31, 68.3) },
}
