local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map318_ ----------------
-- Phoenix Cave: Entrance

local commonEvents = require 'ff6.event.common'
local _0c2109 = commonEvents!._0c2109

map.start=||do
	changeMapPalette(14, 12)
	setMapLayer{layer=1, x=9, y=7, w=1, h=1, data={23}}
	setMapLayer{layer=1, x=6, y=6, w=2, h=2, data={45, 46, 61, 62}}
	refreshMapLayerChanges()
	if eventFlagGet(438) then return end
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 0, 1)
		until false
	end}
end

map.touch[0]=||do
	if not eventFlagGet(435) or not eventFlagGet(436) then return end
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 7)
		sleep(4/15)
	end}
	fadeOut()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	return _0c2109()
end

return map
