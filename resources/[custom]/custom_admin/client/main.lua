local function handleStaffTag(enabled)
    if enabled then
        lib.notify({
            title = 'Staff Tag',
            description = 'Your staff tag is active.',
            type = 'success',
        })
    else
        lib.notify({
            title = 'Staff Tag',
            description = 'Your staff tag is now hidden.',
            type = 'inform',
        })
    end
end

CreateThread(function()
    local state = LocalPlayer.state
    if state.staffTagEnabled ~= nil then
        handleStaffTag(state.staffTagEnabled)
    end

    AddStateBagChangeHandler('staffTagEnabled', nil, function(bagName, key, value, _reserved, replicated)
        if not replicated then
            return
        end

        local player = GetPlayerFromStateBagName(bagName)
        if player ~= PlayerId() then
            return
        end

        if value ~= nil then
            handleStaffTag(value)
        end
    end)
end)
