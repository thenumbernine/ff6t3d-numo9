local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map279_ ----------------
-- Gogo's Cave: Save Point

local commonEvents = require 'ff6.event.common'
map.touch[0] = commonEvents!.SavePoint

return map
