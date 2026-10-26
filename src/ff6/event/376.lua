local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map376_ ----------------
-- Floating Island: Exterior (Start of Collapse)

map.start=||do
	changeMapPalette(15, 16)
end

return map
