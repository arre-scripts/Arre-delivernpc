local pedModel = Config.Peds.pedModel
local vehicleModel = "cog552"
local vehiclespawned = false
local player = PlayerPedId()
local wasInVehicle = false


local function delivernpc()
    loadmodels(pedModel)

    local ped = CreatePed(1, Config.Peds.pedModel, Config.Peds.pedPos, Config.Peds.pedHeading, true, false)
end

RegisterCommand("Arre", function()
    if not vehiclespawned then
    loadmodels(vehicleModel)
    local vehicle = CreateVehicle("cog552", GetEntityCoords(player), GetEntityHeading(player), true, false)
    SetPedIntoVehicle(PlayerPedId(), vehicle, 0)
    vehiclespawned = true
    else
        print("Vehicle already spawned")
    end
end)

CreateThread(function()
    while true do
        Wait(1)
        local playerCoords = GetEntityCoords(Config.Peds.pedMode)
        local dst = #(GetEntityCoords(PlayerPedId()) - playerCoords)

        local inVehicle = IsPedInAnyVehicle(player, false)
        if inVehicle and not wasInVehicle then
            print("In the car")
            print(dst, GetEntityCoords(PlayerPedId()))
            if dst < 3 then
                print("Du är nära nu")
            wasInVehicle = true
        elseif wasInVehicle and not inVehicle then
            print("Outside")
            wasInVehicle = false
            end
        end
    end
end)


function loadmodels()
    RequestModel(pedModel)
    while not HasModelLoaded(pedModel) do
        Wait(0)
    end

    RequestModel(vehicleModel)
    while not HasModelLoaded(vehicleModel) do
        Wait(0)
    end
end

delivernpc()