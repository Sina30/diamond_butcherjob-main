fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Snow Morales'
description 'Diamond Butcher Job Script'
version '1.0.0'

-- ox_lib init (required for vec3/lib.progressBar)
shared_scripts {
    '@ox_lib/init.lua',
    'config.lua',
    'locale.lua',
}

-- your files live in subfolders, so point to them explicitly
client_scripts {
    'client/client.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/server.lua'
}

-- make sure these start before/with your resource
dependencies {
    'es_extended',
    'ox_lib',
    'ox_target'
}
