local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map97_ ----------------
--- Mt. Kolts: Upper Exterior

map.touch[0]=||do
	if eventFlagGet(14) then return end
	eventFlagSet(14, true)
	eventFlagSet(814, false)
	objScript{objIndex=16, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, false)
		sleep(4/15)
		objMove(objIndex, 1, 1)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objSetPos(objIndex, 0, 0)
	end}
end

map.start=||do
	changeSpritePalette{func=5, color=7, intensity=0, 96, 111}
end

return map
