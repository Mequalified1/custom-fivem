fx_version 'cerulean'

game 'gta5'

name 'custom_menu'
version '1.0.0'

description 'Custom context menu using ox_lib'

lua54 'yes'

shared_scripts {
    '@ox_lib/init.lua',
}

client_scripts {
    'client/main.lua',
}
