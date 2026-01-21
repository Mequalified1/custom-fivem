fx_version 'cerulean'

game 'gta5'

name 'custom_jobs'
version '1.0.0'

description 'Custom job hooks for ESX Legacy'

lua54 'yes'

dependency 'es_extended'

shared_scripts {
    'shared/jobs.lua',
}

server_scripts {
    'server/main.lua',
}
