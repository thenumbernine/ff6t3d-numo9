local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map366_ ----------------
-- Fanatics' Tower: Top Treasure Room

map.touch[0]=||do
	eventFlagSet(730, true)
	if eventFlagGet(731) then return end
	eventFlagSet(1689, true)
end

return map
