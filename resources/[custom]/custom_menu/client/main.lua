local function openMainMenu()
    lib.registerContext({
        id = 'custom_main_menu',
        title = 'Custom Menu',
        options = {
            {
                title = 'Open Inventory',
                description = 'Open ox_inventory UI',
                icon = 'box',
                onSelect = function()
                    TriggerEvent('ox_inventory:openInventory')
                end,
            },
            {
                title = 'Show Player Info',
                description = 'Display your server id',
                icon = 'user',
                onSelect = function()
                    local playerId = GetPlayerServerId(PlayerId())
                    lib.notify({
                        title = 'Player Info',
                        description = ('Your server ID is %s'):format(playerId),
                        type = 'success',
                    })
                end,
            },
        },
    })

    lib.showContext('custom_main_menu')
end

RegisterCommand('menu', function()
    openMainMenu()
end, false)
