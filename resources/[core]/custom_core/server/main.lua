local function debugLog(message)
    if Config.Server.Debug then
        print(('[custom_core] %s'):format(message))
    end
end

AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() then
        return
    end

    debugLog('Core resource started.')
end)

exports('GetStarterItems', function()
    return Config.Inventory.StarterItems
end)
