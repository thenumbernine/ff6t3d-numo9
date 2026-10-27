local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map33_ ----------------
-- Narshe: North Exterior (WoR)

map.start = require 'ff6.event.32'!.start

return map
