local pedModel = Config.Peds.pedModel
local vehicleModel = "adder"
local vehiclespawned = false
local player = PlayerPedId()


local function delivernpc()
    loadmodels(pedModel)

    local ped = CreatePed(1, Config.Peds.pedModel, Config.Peds.pedPos, Config.Peds.pedHeading, true, false)
end

RegisterCommand("Arre", function()
    if not vehiclespawned then
    loadmodels(vehicleModel)
    local vehicle = CreateVehicle("adder", GetEntityCoords(player), GetEntityHeading(player), true, false)
    SetPedIntoVehicle(PlayerPedId(), vehicle, 0)
    vehiclespawned = true
    else
        print("Vehicle already spawned")
    end
    local pedCoords = GetEntityCoords(PlayerPedId())
    local dst = #(GetEntityCoords(pedCoords) - pedCoords)

    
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