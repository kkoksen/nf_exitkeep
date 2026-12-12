-- Validates client-written steering state so it cannot hold junk values.
AddStateBagChangeHandler(Config.StateKey, nil, function(bagName, key, value)
    if value == nil then return end

    local netId = tonumber(bagName:match('^entity:(%d+)$'))
    if not netId then return end

    local entity = NetworkGetEntityFromNetworkId(netId)
    if entity == 0 or not DoesEntityExist(entity) then return end

    if type(value) ~= 'number' or value ~= value or math.abs(value) > Config.MaxAngle then
        Entity(entity).state:set(key, nil, true)
    end
end)
