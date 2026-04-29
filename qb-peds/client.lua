local QBCore = exports['qb-core']:GetCoreObject()

lib.registerContext({
    id = 'peds_cars_menu',
    title = 'Car Menu',
    options = { 
        {
            title = 'Camaro',
            description = 'Spawn a Camaro vehicle',
            onSelect = function()
                TriggerEvent('peds:client:spawnvehicle', 'sultan') 
            end
        }
    }
})

RegisterNetEvent('peds:client:openmenu', function()
    lib.showContext('peds_cars_menu')
end)    

RegisterNetEvent('peds:client:spawnvehicle', function(vehicle)  
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    
    QBCore.Functions.SpawnVehicle(vehicle, function(veh)  
        SetEntityHeading(veh, GetEntityHeading(ped))
        TaskWarpPedIntoVehicle(ped, veh, -1)  
    end, coords, true)
end)

CreateThread(function()
    local model = `a_m_y_business_02`
    RequestModel(model)
    while not HasModelLoaded(model) do
        Wait(0)
    end
    
    local ped = CreatePed(4, model, vector4(-1538.44, 850.58, 184.38, 197.25), false, true)
    SetEntityInvincible(ped, true)
    FreezeEntityPosition(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    
    exports['qb-target']:AddTargetEntity(ped, {
        options = {  
            {
                type = "client",
                event = "peds:client:openmenu",
                icon = "fas fa-car",
                label = "Open Vehicle Menu",
            }
        },
        distance = 2.0
    })
    

end)