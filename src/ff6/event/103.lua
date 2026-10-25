local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map103_ ----------------
--- Mt. Kolts: Save Point

map.touch[0] = require 'ff6.event.common'!.SavePoint

return map
