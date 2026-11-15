local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map409_ ----------------
-- Kefka's Tower: Tube Room

-- also map355_touch8
map.touch[0]=map.touch[2]:=||do
	if not eventFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 28, true)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end

-- also map355_touch9
map.touch[1]=map.touch[3]:=||do
	if not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 28, true)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
end

return map
