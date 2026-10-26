local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map336_ ----------------
-- Kefka's Tower

map.start=||do
	changeMapPalette(5, 22)
	return _0af290()
end

return map
