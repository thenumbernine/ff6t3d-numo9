local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map366_ ----------------
-- Fanatics' Tower: Top Treasure Room

map.touch[0]=||do
	mapFlagSet(730, true)
	if mapFlagGet(731) then return end
	mapFlagSet(1689, true)
end

return map
