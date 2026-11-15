local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map358_ ----------------
-- Floating Island: Save Point

local commonEvents = require 'ff6.event.common'

local floatingContinentEvents = require 'ff6.event.floating-continent'
local _0ad97a = floatingContinentEvents!._0ad97a
local _0ad995 = floatingContinentEvents!._0ad995

map.touch[0] = commonEvents!.SavePoint

map.touch[1]=||do
	if eventFlagGet(437) then return end
	setScreenLocked(true)
	playSound(48)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
		objSetVisible(objIndex, false)
	end}
	setMap{mapIndex=394, zUpper=true, dir=2, pos={0x5a, 0x2a}, noFadeIn=true, useStartEvent=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 90, 45)
	end}
	fadeIn()
	_0ad97a()
	objSetVisible(49, true)
	sortObjects()
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 3)
	end}
	sleep(1/4)
	_0ad995()
	objWaitFor(49)
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

return map
