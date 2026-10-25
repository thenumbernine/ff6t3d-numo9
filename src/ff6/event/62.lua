local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map62_ ----------------
-- Figaro Castle: Upper Basement

map.npc[0] = require 'ff6.event.59'.npc![10]

return map
