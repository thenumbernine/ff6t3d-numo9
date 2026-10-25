local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map47_ ----------------
-- South Figaro: Exterior (Sneaking Out)

-- TODO docks.lua?
map.npc[0] = require 'ff6.event.91'.npc![0]

map.start=||do
	changeMapPalette(14, 17)
end

return map
