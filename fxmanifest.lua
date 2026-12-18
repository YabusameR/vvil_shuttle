fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'vvil_shuttle'
description 'Shuttle bus stops: talk to the driver at a stop and get a fade-teleport ride to any other stop. Free or paid per destination.'
author 'Virtual Village'
version '1.0.0'
repository 'https://github.com/YabusameR/vvil_shuttle'

shared_scripts { '@ox_lib/init.lua', 'config.lua', 'locales.lua' }
client_script 'client.lua'
server_script 'server.lua'

dependencies { 'ox_lib', 'ox_target' }
