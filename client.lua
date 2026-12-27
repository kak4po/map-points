-- From a client script:
--   exports['map-points']:AddPoint({ id = 'shop', label = 'My shop', category = 'shops', x = 1, y = 2, z = 3 })
--   exports['map-points']:RemovePoint('shop')
--   exports['map-points']:SetCategoryVisible('shops', false)
--   exports['map-points']:SetRoute('shop')        GPS route to it

local points, hidden = {}, {}

local function hide(p)
    if p.blip then RemoveBlip(p.blip) p.blip = nil end
end

local function show(p)
    hide(p)
    if hidden[p.category] then return end
    p.blip = AddBlipForCoord(p.x, p.y, p.z)
    if p.sprite then SetBlipSprite(p.blip, p.sprite) end
    if p.scale then SetBlipScale(p.blip, p.scale) end
    SetBlipName(p.blip, p.label)
end

local function addPoint(p)
    assert(type(p) == 'table' and p.id and p.x and p.y, 'a point needs id, label, x, y and z')
    if points[p.id] then hide(points[p.id]) end
    p.z, p.label, p.category, p.owner = p.z or 0, p.label or p.id, p.category or 'other', GetInvokingResource()
    points[p.id] = p
    show(p)
end

local function removePoint(id)
    if points[id] then hide(points[id]) points[id] = nil end
end

local function setRoute(id)
    local p = points[id]
    if p then SetNewWaypoint(p.x, p.y, p.z) end
    return p ~= nil
end

exports('AddPoint', addPoint)
exports('RemovePoint', removePoint)
exports('SetRoute', setRoute)
exports('GetPoints', function() return points end)
exports('SetCategoryVisible', function(category, on)
    hidden[category] = not on or nil
    for _, p in pairs(points) do if p.category == category then if on then show(p) else hide(p) end end end
end)

RegisterNetEvent('map-points:add', addPoint)
RegisterNetEvent('map-points:remove', removePoint)
RegisterNetEvent('map-points:all', function(list) for _, p in pairs(list) do addPoint(p) end end)

RegisterCommand('points', function()
    for id, p in pairs(points) do print(id .. '  -  ' .. p.label .. '  (' .. p.category .. ')') end
end, false, 'lists the places on the map')
RegisterCommand('route', function(_, args)
    if not setRoute(args[1] or '') then print('route <id>   (ids are in: points)') end
end, false, 'route <id>: GPS to a place on the map')

AddEventHandler('onResourceStop', function(name)
    for id, p in pairs(points) do if name == GetCurrentResourceName() or p.owner == name then removePoint(id) end end
end)

for _, p in ipairs(Config.Points) do addPoint(table.clone(p)) end
TriggerServerEvent('map-points:hello')

if Config.LabelDistance > 0 then
    CreateThread(function()
        while true do
            local near, at = false, GetEntityCoords(PlayerPedId())
            if at then
                for _, p in pairs(points) do
                    if p.blip and #(vector3(p.x, p.y, p.z) - at) < Config.LabelDistance then
                        near = true
                        SudoSix.DrawText3D(p.label, p.x, p.y, p.z + 1.2, { size = 20, bold = true, color = { 241, 230, 210, 255 } })
                    end
                end
            end
            Wait(near and 0 or 500)
        end
    end)
end
