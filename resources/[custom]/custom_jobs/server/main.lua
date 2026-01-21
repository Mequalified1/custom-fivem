local ESX = exports['es_extended']:getSharedObject()

local function ensureJob(jobName)
    local job = CustomJobs[jobName]
    if not job then
        return false
    end

    if not ESX.DoesJobExist(jobName, 0) then
        for grade, data in pairs(job.grades) do
            ESX.AddJob(jobName, data.label, data.salary, grade)
        end
    end

    return true
end

AddEventHandler('onResourceStart', function(resource)
    if resource ~= GetCurrentResourceName() then
        return
    end

    for jobName in pairs(CustomJobs) do
        ensureJob(jobName)
    end
end)

RegisterCommand('setjob', function(source, args)
    local jobName = args[1]
    local grade = tonumber(args[2]) or 0

    if not jobName then
        TriggerClientEvent('ox_lib:notify', source, {
            title = 'Jobs',
            description = 'Usage: /setjob [job] [grade]',
            type = 'error',
        })
        return
    end

    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then
        return
    end

    if not ensureJob(jobName) then
        TriggerClientEvent('ox_lib:notify', source, {
            title = 'Jobs',
            description = 'Unknown job.',
            type = 'error',
        })
        return
    end

    xPlayer.setJob(jobName, grade)
    TriggerClientEvent('ox_lib:notify', source, {
        title = 'Jobs',
        description = ('Job set to %s (grade %s)'):format(jobName, grade),
        type = 'success',
    })
end, false)
