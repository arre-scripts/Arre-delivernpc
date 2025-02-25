local pedModel = Config.Peds.pedModel


local function delivernpc()
    loadmodels(pedModel)

    local ped = CreatePed(1, Config.Peds.pedModel, Config.Peds.pedPos, Config.Peds.pedHeading, true, false)
end

RegisterCommand("Arre", function ()
    
end)


function loadmodels()
    RequestModel(pedModel)
    while not HasModelLoaded(pedModel) do
        Wait(0)
    end
end

delivernpc()