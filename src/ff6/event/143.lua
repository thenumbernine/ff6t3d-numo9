local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map143_ ----------------
-- Phantom Train: Exterior (Cyan's Dream)

local commonEvents = require 'ff6.event.common'
local _0b6a4c = commonEvents!._0b6a4c

map.start=||do
	setMapLayer{layer=1, x=93, y=8, w=4, h=3, data={189, 201, 200, 190, 205, 222, 221, 206, 234, 238, 237, 235}}
	setMapLayer{layer=1, x=65, y=5, w=1, h=6, data={151, 169, 7, 23, 220, 236}}
	setMapLayer{layer=1, x=64, y=8, w=1, h=3, data={200, 216, 232}}
	setMapLayer{layer=1, x=91, y=5, w=1, h=1, data={151}}
	refreshMapLayerChanges()
	_0b6a4c()
end

map.touch[1]=||do
	if eventFlagGet(407) then return end
	eventFlagSet(1347, true)
	changeMapPalette(15, 4)
	changeMapPalette(14, 0)
	_0b6a4c()
	createObj(16)
	createObj(17)
	sortObjects()
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetSolid(16, false)
	objSetSolid(17, false)
	setUserControl(true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 6)
		objAction(objIndex, 15, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	setMapLayer{layer=1, x=83, y=5, w=1, h=1, data={152}, refresh=true}
	playSound(169)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objAction(objIndex, 31, false)
		sleep(6/15)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objEnableAnimation(objIndex)
		objAction(objIndex, 40, false)
		sleep(5/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objWaitFor(17)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, true)
		sleep(4/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 6)
		objSetVisible(objIndex, false)
	end}
	objSetSolid(16, true)
	objSetSolid(17, true)
	eventFlagSet(1347, false)
	eventFlagSet(407, true)
end

map.touch[0]=||do
	setMap{mapIndex=146, dir=0, pos={0x08, 0x0c}, useStartEvent=true}
end

return map
