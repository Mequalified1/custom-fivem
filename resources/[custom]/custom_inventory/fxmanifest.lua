fx_version 'cerulean'

game 'gta5'

name 'custom_inventory'
version '1.0.0'

description 'Custom inventory wrapper for ox_inventory'

lua54 'yes'

dependency 'ox_inventory'

dependency 'custom_core'

shared_scripts {
    'shared/items.lua',
}

server_scripts {
    'server/main.lua',
}
