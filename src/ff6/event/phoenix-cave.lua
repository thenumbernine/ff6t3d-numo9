local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- phoenix cave

local commonEvents = require 'ff6.event.common'
local _0acca4 = commonEvents!._0acca4
local RestorePartyHP = commonEvents!.RestorePartyHP

M.EnterPhoenixCave=||do	-- worldScript
	setMap{mapIndex=17, setParentMap=true, zUpper=true, dir=3, pos={0x10, 0x08}}
end

-- 313, 315
M._0c27d7=||do
	playSound(139)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	for i=1,3 do
		objIncHP(49, -128)
		objIncHP(50, -128)
		objIncHP(51, -128)
		objIncHP(52, -128)
		objIncHP(49, -2)
		objIncHP(50, -2)
		objIncHP(51, -2)
		objIncHP(52, -2)
	end
	for i=1,5 do
		objIncHP(49, -2)
		objIncHP(50, -2)
		objIncHP(51, -2)
		objIncHP(52, -2)
	end
end

-- 17 only
M._0a0429=||do
	_0acca4()
	objSetVisible(49, false)
	partySetMap(1, 17)
	partySetMap(2, 17)
	sortObjects()
	setScreenLocked(true)
	partySetActive(1)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 10)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(2)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 10)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
end

-- 17 only
M._0a0469=||do
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 7)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
end

-- 17 only
M._0a0456=||do
	partySetActive(1)
	sortObjects()
	updateParty()
	fadeIn()
	waitForFade()
	M._0a0469()
	partySetActive(2)
	sortObjects()
	updateParty()
	M._0a0469()
end

M.PhoenixCave = ||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	dialog"Right.\nWe're going in!"
	RestorePartyHP()
	openSelectPartyMenu(2, 0, true)
	M._0a0429()
	M._0a0456()
	setMap{mapIndex=318, dir=2, pos={0x08, 0x07}, noFadeIn=true, useStartEvent=true}

	--_0c2090
	setScreenLocked(true)
	partySetMap(1, 318)
	partySetMap(2, 318)
	partySetActive(2)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 6, 0)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(1)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 0)
	end}
	objSetVisible(49, true)
	updateParty()
	fadeIn()
	waitForFade()
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 7)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
	end}
	playSound(181)
	sleep(1/2)
	updateParty()
	partySetActive(2)
	sortObjects()
	updateParty()
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 6)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
	end}
	playSound(181)
	updateParty()
	partySetActive(1)
	sortObjects()
	updateParty()
	sleep(1/2)
	setScreenLocked(false)
	dialog("Split up into 2 parties.\nUse the Y Button to switch between groups.", {hideBG=true,bottomOfScreen=true})
	eventFlagSet(462, true)
	setUserControl(true)

	eventFlagSet(703, true)
end

return M
