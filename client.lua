local KEY = Config.StateKey
local tracked = {} -- [netId] = angle
local exiting = nil -- vehicle the local ped is currently leaving

local function leaveVehicle(ped, vehicle)
    exiting = vehicle

    -- Only the driver defines the wheel angle
    if GetPedInVehicleSeat(vehicle, -1) == ped then
        local angle = GetVehicleSteeringAngle(vehicle)
        local value = math.abs(angle) >= Config.MinAngle and angle or nil
        Entity(vehicle).state:set(KEY, value, true)
    end

    -- 256 = exit without closing the door
    TaskLeaveVehicle(ped, vehicle, 256)
end

-- Exit handling for the local player
CreateThread(function()
    while true do
        local ped = PlayerPedId()
        local vehicle = GetVehiclePedIsIn(ped, false)

        if vehicle ~= 0 then
            DisableControlAction(0, Config.ExitControl, true)

            if IsDisabledControlJustPressed(0, Config.ExitControl) then
                leaveVehicle(ped, vehicle)
            end
            Wait(0)
        else
            exiting = nil
            Wait(250)
        end
    end
end)

-- Track vehicles whose state changes while in scope
AddStateBagChangeHandler(KEY, nil, function(bagName, _, value)
    local netId = tonumber(bagName:match('^entity:(%d+)$'))
    if not netId then return end

    tracked[netId] = type(value) == 'number' and value or nil
end)

-- Fallback: pick up vehicles that streamed in already carrying a stored angle
CreateThread(function()
    while true do
        local coords = GetEntityCoords(PlayerPedId())

        for _, vehicle in ipairs(GetGamePool('CVehicle')) do
            if #(GetEntityCoords(vehicle) - coords) <= Config.ApplyDistance
                and NetworkGetEntityIsNetworked(vehicle) then
                local angle = Entity(vehicle).state[KEY]
                if type(angle) == 'number' then
                    tracked[NetworkGetNetworkIdFromEntity(vehicle)] = angle
                end
            end
        end

        Wait(Config.ScanInterval)
    end
end)

-- Apply the stored angle to empty vehicles
CreateThread(function()
    while true do
        if next(tracked) == nil then
            Wait(500)
        else
            local ped = PlayerPedId()
            local coords = GetEntityCoords(ped)

            for netId, angle in pairs(tracked) do
                local vehicle = NetworkDoesNetworkIdExist(netId) and NetworkGetEntityFromNetworkId(netId) or 0

                if vehicle ~= 0 and DoesEntityExist(vehicle) then
                    local driver = GetPedInVehicleSeat(vehicle, -1)

                    if driver ~= 0 then
                        -- Someone took the wheel: that driver's own client clears the state
                        -- (skipped while we are still climbing out ourselves)
                        if driver == ped and exiting ~= vehicle then
                            Entity(vehicle).state:set(KEY, nil, true)
                        end
                    elseif #(GetEntityCoords(vehicle) - coords) <= Config.ApplyDistance then
                        SetVehicleSteeringAngle(vehicle, angle)
                    end
                end
            end
            Wait(Config.ApplyInterval)
        end
    end
end)
