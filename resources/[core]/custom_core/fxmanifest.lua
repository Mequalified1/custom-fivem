fx_version 'cerulean'

game 'gta5'

name 'custom_core'
version '1.0.0'

description 'Core helper utilities for ESX Legacy custom server'

lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/config.lua',
}

server_scripts {
    'server/main.lua',
}

client_scripts {
    'client/main.lua',
}
