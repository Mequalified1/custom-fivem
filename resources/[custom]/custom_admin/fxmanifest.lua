fx_version 'cerulean'

game 'gta5'

name 'custom_admin'
version '1.0.0'

description 'Admin commands: /setgroup and /stafftag'

lua54 'yes'

dependency 'es_extended'

dependency 'ox_lib'

shared_scripts {
    '@ox_lib/init.lua',
}

server_scripts {
    'server/main.lua',
}

client_scripts {
    'client/main.lua',
}
