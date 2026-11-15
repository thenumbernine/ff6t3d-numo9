local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map73_ ----------------
-- Cave to South Figaro: Turtle Room (Terra/Locke/Edgar)

local commonEvents = require 'ff6.event.common'
local _0ba3ec = commonEvents!._0ba3ec

map.touch[0]=||do
	if eventFlagGet(177) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	eventFlagSet(177, true)
	_0ba3ec()
end

-- also map70_touch2, map133_touch1, map133_touch2, map133_touch3, map133_touch4:
-- TODO put in common?
map.touch[1]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0ba3ec()
end

return map
