local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map402_ ----------------
-- Ancient Castle: Save Point Cave

local commonEvents = require 'ff6.event.common'
map.touch[0] = commonEvents!.SavePoint

return map
