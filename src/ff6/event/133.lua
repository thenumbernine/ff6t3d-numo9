local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map133_ ----------------
-- Phantom Forest: Recovery Spring

local commonEvents = require 'ff6.event.common'
local _0ba3ec = commonEvents!._0ba3ec

map.touch[0]=||do
	if eventFlagGet(402) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 2)
	end}
	eventFlagSet(402, true)
	_0ba3ec()
end

local map70_touch2 = require 'ff6.event.70'.touch![2]
map.touch[1] = map70_touch2
map.touch[2] = map70_touch2
map.touch[3] = map70_touch2
map.touch[4] = map70_touch2

map.touch[5]=||do
	if eventFlagGet(433) and eventFlagGet(436) then
		return _0ba3ec()
	end
end

return map
