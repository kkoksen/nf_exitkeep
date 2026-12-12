Config = {}

-- Vehicle exit control (75 = F / INPUT_VEH_EXIT)
Config.ExitControl = 75

-- Statebag key replicated to every client
Config.StateKey = 'nf_steer'

-- Angles below this (degrees) are treated as straight wheels and not stored
Config.MinAngle = 1.0

-- Angles above this (degrees) are rejected by the server as invalid
Config.MaxAngle = 90.0

-- Only vehicles within this distance (meters) of the local player get the angle applied
Config.ApplyDistance = 100.0

-- Apply loop interval in ms while at least one vehicle is tracked
Config.ApplyInterval = 50

-- Scan interval in ms for vehicles that streamed in with a stored angle
Config.ScanInterval = 2000
