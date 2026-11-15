local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map127_ ----------------
-- Duncan's House: Exterior

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local _0c0f2e=||do
	playSound(96)
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 11, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 0, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 2, false)
	end}
end

local _0c0f3d=||do
	playSound(96)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 11, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 3, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 5, false)
	end}
end

map.touch[0]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(421) then return end
	if eventFlagGet(687) then return end
	fadeOutSong(160)
	createObj(16)
	sortObjects()
	playSound(44)
	setMapLayer{layer=1, x=7, y=8, w=1, h=2, data={4, 20}, refresh=true}
	objSetVisible(16, true)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(5, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 7)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
		objMove(objIndex, 0, 1)
	end}
	dialog"[SABIN]: Duncan!!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
		sleep(8/15)
	end}
	sleep(6/4)
	for i=1,8 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 29, true)
		end}
		sleep(2/60)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 30, true)
		end}
		sleep(2/60)
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"DUNCAN: Wa, ha, ha…\nWhy the surprised face?\nDid you think I'd…gone?"
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(6/4)
	dialog"[SABIN]: Duncan…\nI'm so glad you're safe!!!"
	sleep(1)
	playSound(106)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(106)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 30, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	playSound(106)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 20, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(106)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"DUNCAN: Whoa?!\n[SABIN], this can't be.\nTears??"
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1/4)
	playSound(106)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 4)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,8 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 29, true)
		end}
		sleep(2/60)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 30, true)
		end}
		sleep(2/60)
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("DUNCAN: Wa, ha, ha… Nothing happened to me! The earth yawned right open to take me but I scrambled to safety!", {bottomOfScreen=true})
	playSong(10)
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	sleep(2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog("DUNCAN: [SABIN]!!\nIt is now time to complete your training. Use these new skills to smash Kefka!", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog("Put 'em up!", {bottomOfScreen=true})
	sleep(1)
	setScreenLocked(true)
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 10, true)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objAction(objIndex, 15, true)
		objJump(objIndex)
		objMoveDiag(objIndex, 7)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	flashScreenColor(224)
	playSound(96)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 11)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	sleep(1/2)
	flashScreenColor(224)
	for i=1,12 do
		_0c0f2e()
	end
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
	end}
	sleep(1/2)
	flashScreenColor(224)
	for i=1,12 do
		_0c0f3d()
	end
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1/2)
	flashScreenColor(224)
	for i=1,20 do
		_0c0f2e()
	end
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	sleep(1)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	for i=1,2 do
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objJump(objIndex)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objJump(objIndex)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		flashScreenColor(224)
		for i=1,2 do
			_0c0f2e()
		end
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 0)
		end}
		flashScreenColor(224)
		for i=1,2 do
			_0c0f3d()
		end
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		flashScreenColor(224)
		for i=1,2 do
			_0c0f2e()
		end
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objEnableAnimation(objIndex)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 0)
		end}
		flashScreenColor(224)
		for i=1,2 do
			_0c0f3d()
		end
	end
	sleep(1/2)
	playSound(106)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(1/15)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 4)
		sleep(4/15)
	end}
	flashScreenColor(224)
	for i=1,16 do
		playSound(96)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 3, false)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 5, false)
		end}
	end
	flashScreenColor(224)
	playSound(66)
	sleep(1)
	playSound(186)
	objScript{objIndex=16, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 9)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 7)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 3)
		sleep(8/15)
	end}
	sleep(1/2)
	dialog"I call this the “Bum Rush”!!"
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	dialog"DUNCAN: Go!\nGive Kefka the boot!"
	sleep(1)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	sleep(2)
	fadeOutSong(160)
	fadeOut(4)
	waitForFade()
	objScript{objIndex=5, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	setScreenLocked(false)
	objSetVisible(16, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	fadeIn(4)
	waitForFade()
	playSong(35)
	eventFlagSet(687, true)
	eventFlagSet(1717, false)
	eventFlagSet(1727, true)
	unlockBumRush()
	setUserControl(true)
end

return map
