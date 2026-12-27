-- From a server script, for every player at once (also for the ones who join later):
--   exports['map-points']:AddPoint({ id = 'event', label = 'Event', category = 'events', x = 1, y = 2, z = 3 })
--   exports['map-points']:RemovePoint('event')

local points = {}

exports('AddPoint', function(p)
    assert(type(p) == 'table' and p.id and p.x and p.y, 'a point needs id, label, x, y and z')
    points[p.id] = p
    TriggerClientEvent('map-points:add', -1, p)
end)

exports('RemovePoint', function(id)
    points[id] = nil
    TriggerClientEvent('map-points:remove', -1, id)
end)

RegisterNetEvent('map-points:hello', function() TriggerClientEvent('map-points:all', source, points) end)