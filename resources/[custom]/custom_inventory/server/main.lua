local function registerItems()
    for itemName, itemData in pairs(CustomItems) do
        local ok, err = pcall(function()
            exports.ox_inventory:RegisterItem(itemName, itemData)
        end)

        if not ok then
            print(('[custom_inventory] Failed to register item %s: %s'):format(itemName, err))
        end
    end
end

AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() then
        return
    end

    registerItems()
end)

RegisterNetEvent('esx:playerLoaded', function(playerId)
    local starterItems = exports.custom_core:GetStarterItems()

    for _, item in ipairs(starterItems) do
        exports.ox_inventory:AddItem(playerId, item.name, item.amount)
    end
end)

RegisterCommand('giveitem', function(source, args)
    if source == 0 then
        return
    end

    local itemName = args[1]
    local amount = tonumber(args[2]) or 1

    if not itemName then
        TriggerClientEvent('ox_lib:notify', source, {
            title = 'Inventory',
            description = 'Usage: /giveitem [item] [amount]',
            type = 'error',
        })
        return
    end

    exports.ox_inventory:AddItem(source, itemName, amount)
end, false)
