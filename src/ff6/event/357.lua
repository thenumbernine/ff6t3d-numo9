local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map357_ ----------------
-- Kefka's Tower: Top

map.npc[0] = require 'ff6.event.356'.npc![0]

return map
