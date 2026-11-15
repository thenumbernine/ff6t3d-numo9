local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map134_ ----------------
-- Phantom Forest: Fork

-- TODO doors[1] entranceSetMap() will run first, and set the map to the world map first.
-- before touchTriggers[0] which spawns a thread, yields, goes here, tests, then sets to the phantom train...
map.touch[0]=||do
	if eventFlagGet(58) then return end
	setMap{mapIndex=135, dir=0, pos={0x03, 0x0c}}
end

return map
