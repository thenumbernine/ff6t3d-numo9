local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map410_ ----------------
-- Kefka's Tower: Inferno's Room

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

map.touch[3] = commonEvents!.SavePoint

map.touch[0]=||do
	if not eventFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objMove(objIndex, 0, 3)
	end}
	setMap{mapIndex=410, dir=0, pos={0x24, 0x2e}, useStartEvent=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	setMap{mapIndex=410, dir=0, pos={0x30, 0x1b}, useStartEvent=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		changeLayerPriority(0)
	end}
end

map.touch[1]=||do
	if not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	for i=1,3 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 22, false)
		end}
		sleep(2/60)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		sleep(2/60)
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
	end}
	setMap{mapIndex=410, dir=2, pos={0x1e, 0x25}}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	setMap{mapIndex=410, dir=2, pos={0x03, 0x0f}, noFadeIn=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 31, false)
	end}
	fadeIn()
	waitForFade()
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.touch[2]=||do
	if eventFlagGet(189) then return end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		sleep(2/60)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(2/60)
	end
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	playSound(186)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/4)
	eventBattle{eventBattleOptionsIndex=114, background=63}
	PostBattle()
	objSetVisible(16, false)
	eventFlagSet(1724, false)
	fadeIn()
	waitForFade()
	eventFlagSet(189, true)
	setUserControl(true)
end

return map
