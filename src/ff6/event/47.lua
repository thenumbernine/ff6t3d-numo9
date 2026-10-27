local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map47_ ----------------
-- South Figaro: Exterior (Sneaking Out)

local docksEvents = require 'ff6.event.docks'

map.start = docksEvents!.DocksStart
map.npc[0] = docksEvents!.NikeahBound

return map
