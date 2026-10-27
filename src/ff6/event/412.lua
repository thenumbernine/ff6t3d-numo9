local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map412_ ----------------
-- Kefka's Tower: Behind Poltergeist

local commonEvents = require 'ff6.event.common'

map.touch[1] = commonEvents!.SavePoint

map.touch[0]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	setMapLayer{layer=2, x=82, y=46, w=1, h=2, data={29, 30}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		changeLayerPriority(3)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	setMap{mapIndex=411, dir=2, pos={0x6d, 0x2a}, noFadeIn=true, useStartEvent=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		changeLayerPriority(2)
	end}
	playSound(186)
	fadeIn(8)
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	playSound(181)
	setScreenLocked(false)
	setUserControl(true)
end

return map
