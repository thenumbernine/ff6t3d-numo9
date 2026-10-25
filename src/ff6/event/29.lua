local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map29_ ----------------
-- Narshe: Cafe

map.start = require 'ff6.event.30'!.start

return map
