local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map279_ ----------------
-- Gogo's Cave: Save Point

map.touch[0] = require 'ff6.event.common'!.SavePoint

return map
