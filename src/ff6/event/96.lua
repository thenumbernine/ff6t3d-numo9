local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map96_ ----------------
--- Mt. Kolts: Lower Exterior

map.start=||do
	changeSpritePalette{func=5, color=7, intensity=0, 96, 111}
end

map.touch[0]=||do
	if eventFlagGet(13) then return end
	eventFlagSet(13, true)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 25, 17)
		sleep(16/15)
		objAction(objIndex, 9, false)
		sleep(1/15)
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 9, false)
		sleep(1/15)
		objAction(objIndex, 22, false)
		sleep(8/15)
		objMove(objIndex, 0, 2)
		objSetPos(objIndex, 0, 0)
	end}
end

map.touch[1]=||do
	if eventFlagGet(15) then return end
	eventFlagSet(15, true)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 10, 11)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 4)
		objSetVisible(objIndex, false)
	end}
end

return map
