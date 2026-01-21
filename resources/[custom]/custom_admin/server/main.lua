local ESX = exports['es_extended']:getSharedObject()

local function notify(source, message, notifyType)
    TriggerClientEvent('ox_lib:notify', source, {
        title = 'Admin',
        description = message,
        type = notifyType or 'inform',
    })
end

RegisterCommand('setgroup', function(source, args)
    if source == 0 then
        return
    end

    local targetId = tonumber(args[1])
    local group = args[2]

    if not targetId or not group then
        notify(source, 'Usage: /setgroup [playerId] [group]', 'error')
        return
    end

    local xTarget = ESX.GetPlayerFromId(targetId)
    if not xTarget then
        notify(source, 'Target player not found.', 'error')
        return
    end

    xTarget.setGroup(group)
    notify(source, ('Set group for %s to %s.'):format(GetPlayerName(targetId), group), 'success')
    notify(targetId, ('Your group is now %s.'):format(group), 'success')
end, false)

RegisterCommand('stafftag', function(source)
    if source == 0 then
        return
    end

    local playerState = Player(source).state
    local current = playerState.staffTagEnabled
    local nextValue = not current

    playerState:set('staffTagEnabled', nextValue, true)

    if nextValue then
        notify(source, 'Staff tag enabled.', 'success')
    else
        notify(source, 'Staff tag disabled.', 'inform')
    end
end, false)
