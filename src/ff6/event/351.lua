local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map351_ ----------------
-- Thamasa: Burning Building

local commonEvents = require 'ff6.event.common'
local _0b6a37 = commonEvents!._0b6a37
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local DogBark = commonEvents!.DogBark

map.npc[12] = DogBark

map.start=||do
	objEnableCollisionEvent(16, true)
	objEnableCollisionEvent(17, true)
	objEnableCollisionEvent(18, true)
	objEnableCollisionEvent(23, true)
	objEnableCollisionEvent(25, true)
	objEnableCollisionEvent(26, true)
	objEnableCollisionEvent(30, true)
	objEnableCollisionEvent(31, true)
	objEnableCollisionEvent(32, true)
	objEnableCollisionEvent(33, true)
	objEnableCollisionEvent(34, true)
	objEnableCollisionEvent(35, true)
end

map.touch[0]=||do
	eventFlagSet(1290, false)
	if not eventFlagGet(400) then return end
	SetPartyForCharFlag()
	partySetChars(0, 1, 7, 255)
	sortObjects()
	PartySetNotSolid()
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	dialog"[LOCKE]: Try to avoid the flames.\n[TERRA]: Easier said than done.[CLEAR][STRAGO]: Hurry!\nWe have to find [RELM]!"
	eventFlagSet(400, false)
	eventFlagSet(143, true)
	objScript{objIndex=1, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
end

map.touch[1]=||do
	eventFlagSet(1290, true)
	objSetSolid(49, false)
	dialog("Huh!? [SLEEP 2][KEYPRESS][END]", {async=true,bottomOfScreen=true})
	playSound(137)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
	createObj(19)
	createObj(20)
	createObj(21)
	createObj(22)
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 21, 21)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 21, 21)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 21, 21)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 21)
	end}
	objSetVisible(19, true)
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	objWaitFor(19)
	objWaitFor(20)
	objWaitFor(21)
	objWaitFor(22)
	sleep(1/2)
	playSound(137)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
	end}
	objWaitFor(19)
	objWaitFor(20)
	objWaitFor(21)
	objWaitFor(22)
	sleep(3/4)
	eventBattle{eventBattleOptionsIndex=45, background=63}
	PostBattle()
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	deleteObj(19)
	deleteObj(20)
	deleteObj(21)
	deleteObj(22)
	objSetSolid(19, true)
	objSetSolid(20, true)
	objSetSolid(21, true)
	objSetSolid(22, true)
	objSetSolid(49, true)
	fadeIn()
	eventFlagSet(1290, false)
end

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(16, false)
	deleteObj(16)
	fadeIn()
end
map.npc[1]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(17, false)
	deleteObj(17)
	fadeIn()
end
map.npc[2]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(18, false)
	deleteObj(18)
	fadeIn()
end
map.npc[7]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(23, false)
	deleteObj(23)
	fadeIn()
end
map.npc[9]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(25, false)
	deleteObj(25)
	fadeIn()
end
map.npc[10]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(26, false)
	deleteObj(26)
	fadeIn()
end
map.npc[14]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(30, false)
	deleteObj(30)
	fadeIn()
end
map.npc[15]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(31, false)
	deleteObj(31)
	fadeIn()
end
map.npc[16]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(32, false)
	deleteObj(32)
	fadeIn()
end
map.npc[17]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(33, false)
	deleteObj(33)
	fadeIn()
end
map.npc[18]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(34, false)
	deleteObj(34)
	fadeIn()
end
map.npc[19]=||do
	eventBattle{eventBattleOptionsIndex=31, background=63}
	PostBattle()
	objSetVisible(35, false)
	deleteObj(35)
	fadeIn()
end
map.touch[2]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	SetPartyForCharFlag()
	partySetChars(7, 0, 1, 255)
	PartySetNotSolid()
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	dialog("Is this the source of our blaze.?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	eventBattle{eventBattleOptionsIndex=79, background=63}
	PostBattle()
	objSetVisible(24, false)
	deleteObj(24)
	fadeIn()
	eventFlagSet(144, true)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(true)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
		until false
	end}
	dialog"[STRAGO]: [RELM]!!!\nWhere are you?!"
	sleep(3/4)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	DogBark()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	sleep(1/2)
	objScript{objIndex=27, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(19/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(19/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(19/15)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(27)
	objWaitFor(28)
	objScript{objIndex=27, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(27)
	objWaitFor(28)
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do DogBark() end
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 7)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 5)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog("[STRAGO]: [RELM]!!!!!", {async=true,bottomOfScreen=true})
	objScript{objIndex=7, cb=|objIndex|do
		repeat
			objAction(objIndex, 23, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
		until false
	end}
	sleep(6/4)
	waitForDialogWindow()
	playSound(137)
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("Uwaaa!!\nToo late! [SLEEP 5][KEYPRESS][END]", {async=true,bottomOfScreen=true})
	shakeScreen(251)
	sleep(10/4)
	shakeScreen(248)
	playSound(137)
	fadeOut(8)
	playSong(0)
	playSound(137)
	playSound(137)
	shakeScreen(251)
	sleep(10/4)
	shakeScreen(248)
	waitForFade()
	eventFlagSet(1378, true)
	createObj(29)
	sortObjects()
	objSetVisible(29, true)
	sleep(15/4)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 45, 41)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 45, 42)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 46, 44)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 44, 43)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 41)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 47, 42)
		objSetDir(objIndex, 3)
	end}
	DogBark()
	fadeIn(4)
	playSong(74)
	waitForFade()
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
	end}
	DogBark()
	objWaitFor(28)
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(16)
	objWaitFor(28)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
	end}
	DogBark()
	objSetSolid(18, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
		sleep(6/15)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	DogBark()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(5/4)
	playSound(154)
	sleep(1/2)
	playSound(186)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	sleep(1)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		sleep(3/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=28, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		sleep(2/15)
		objJump(objIndex)
		sleep(2/15)
	end}
	for i=1,2 do DogBark() end
	objWaitFor(28)
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	sleep(2)
	objSetSolid(29, false)
	objSetSolid(17, false)
	objScript{objIndex=29, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	playSound(164)
	sleep(1/4)
	playSound(164)
	sleep(1/4)
	playSound(164)
	sleep(2)
	playSound(45)
	objSetVisible(25, false)
	sleep(3/4)
	playSound(45)
	objSetVisible(17, false)
	sleep(1/4)
	playSound(45)
	objSetVisible(18, false)
	sleep(1/4)
	playSound(45)
	objSetVisible(16, false)
	sleep(1/4)
	playSound(45)
	objSetVisible(23, false)
	sleep(6/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		sleep(2/15)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	DogBark()
	objWaitFor(28)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objJump(objIndex)
		sleep(2/15)
		objJump(objIndex)
		sleep(2/15)
	end}
	sleep(2)
	objScript{objIndex=28, cb=|objIndex|do
		sleep(15/15)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 9, false)
		sleep(15/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog("[SHADOW]: Let's get outta here! [PAUSE]I'll use a Smoke Bomb!!", {bottomOfScreen=true})
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(1/15)
		objAction(objIndex, 25, false)
		sleep(5/15)
		objSetDir(objIndex, 2)
	end}
	pixelateScreen(5)
	playSound(133)
	fadeOut(5)
	waitForFade()
	eventFlagSet(1287, false)
	eventFlagSet(1286, false)
	eventFlagSet(1302, true)
	eventFlagSet(1290, true)
	setScreenLocked(false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 51, 34)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetPos(objIndex, 51, 34)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 51, 34)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	sleep(1/2)
	setMap{mapIndex=349, dir=0, pos={0x40, 0x10}, noFadeIn=true, async=true}
	playSong(0)
	SetPartyForCharFlag()
	partySetChars(0, 1, 7, 255)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 65, 13)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 3)
		objAction(objIndex, 34, true)
		changeLayerPriority(2)
	end}
	fadeIn(4)
	waitForFade()
	sleep(6/4)
	objScript{objIndex=22, cb=|objIndex|do
		sleep(15/15)
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objSetDir(objIndex, 3)
		sleep(10/15)
		objSetDir(objIndex, 1)
		sleep(10/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		sleep(5/15)
		repeat
			objAction(objIndex, 34, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(3/15)
		until false
	end}
	dialog"[STRAGO]: Are you okay?\n[RELM]: Yes. Thanks, Grandpa!"
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[STRAGO]: Save your thanks for these people.\n[RELM]: Thank you…"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(5/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[STRAGO]: I guess our town's little secret is out now…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	dialog"[LOCKE]: Can everyone here use magic? What's going on here?"
	sleep(3/4)
	playSong(23)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(6/15)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
		sleep(3/15)
		objAction(objIndex, 34, false)
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[STRAGO]: This is…\n[PAUSE]…the village of the Mage Warriors…"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[STRAGO]: Long ago humans used Magicite to gain magical powers. They came to be known as Mage Warriors."
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"[LOCKE]: But I thought they perished centuries ago…"
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objSetDir(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	dialog"[STRAGO]: After the War of the Magi, the Espers fled to their new world behind the sealed gate.[CLEAR]They wished to live peacefully, without fear of being used by humans. They left us here to fend for ourselves…[CLEAR]But we were despised by normal people. Everyone felt we had begun that war…"
	objWaitFor(7)
	objScript{objIndex=7, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objAction(objIndex, 33, false)
	end}
	dialog"[STRAGO]: They sent people to hunt us down like animals.\nThere weren't even any trials…[CLEAR][TERRA]: Even though the only difference was that you could use magic…?"
	objWaitFor(7)
	objScript{objIndex=7, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[STRAGO]: A few Mage Warriors escaped and found their way here. They were our ancestors.[CLEAR]Our powers have weakened over time, but some of it remains."
	objWaitFor(7)
	sleep(6/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	dialog"[TERRA]: Look, if you're up to it, we could use your help. [PAUSE][CLEAR][STRAGO]: So, you're after the Espers, eh…?"
	objWaitFor(0)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(5/4)
	objScript{objIndex=7, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[STRAGO]: Well, I owe you for saving [RELM]. [PAUSE]I'll help you find your Espers."
	objWaitFor(7)
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		repeat
			objAction(objIndex, 15, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(13/15)
		repeat
			objAction(objIndex, 35, false)
			sleep(2/15)
			objAction(objIndex, 35, true)
			sleep(2/15)
		until false
	end}
	dialog"[RELM]: Me too! [PAUSE]\n[STRAGO]: I don't think so."
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 32, false)
	end}
	dialog"[RELM]: What a fuddy duddy…"
	sleep(1)
	dialog"[LOCKE]: But…where do we start looking?[CLEAR][STRAGO]: Hmm…\n[PAUSE]If they're here, they must be  hiding in the mountains to the west."
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		sleep(26/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		sleep(21/15)
		objMove(objIndex, 0, 1)
		sleep(21/15)
		objMove(objIndex, 0, 1)
		sleep(15/15)
		objMove(objIndex, 1, 2)
		sleep(15/15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog"[LOCKE]: Why there?\n[STRAGO]: Those mountains have powerful magical properties.[CLEAR]They say the Espers were created there…"
	objScript{objIndex=22, cb=|objIndex|do
		sleep(29/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		sleep(40/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(4/15)
		repeat
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
		until false
	end}
	dialog"[TERRA]: Maybe they're drawn to that place?"
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	dialog"[LOCKE]: I think it's worth a look."
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	PartySetNotSolid()
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objWaitFor(7)
	objWaitFor(0)
	PartySetSolid()
	_0b6a37()
	_0acfbd()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(1305, true)
	eventFlagSet(1288, false)
	eventFlagSet(1302, false)
	eventFlagSet(1290, false)
	eventFlagSet(1527, false)
	eventFlagSet(1306, true)
	eventFlagSet(145, true)
	eventFlagSet(152, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	setUserControl(true)
	objWaitFor(22)
	objWaitFor(23)
end

return map
