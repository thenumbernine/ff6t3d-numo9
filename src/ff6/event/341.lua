local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map341_ ----------------
-- Thamasa: Exterior (Kefka Attack)

local commonEvents = require 'ff6.event.common'
local _0c6928 = commonEvents!._0c6928
local _0b6a22 = commonEvents!._0b6a22
local _0b6a37 = commonEvents!._0b6a37
local PostBattle = commonEvents!.PostBattle
local _0b39ac = commonEvents!._0b39ac
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local espervilleEvents = require 'ff6.event.esperville'
local _0b38ac = espervilleEvents!._0b38ac
local _0b3995 = espervilleEvents!._0b3995

local SetNightPal = require 'ff6.event.thamasa'!.SetNightPal

-- only called by map341
local _0c0960=||do
	if eventFlagGet(155) or not eventFlagGet(394) then return end
	dialog"M.TEK TROOPER: General Leo, prepare yourself!"
	eventBattle{eventBattleOptionsIndex=75, background=63}
	PostBattle()
	fadeIn()
	dialog"LEO: No.\nI won't let this happen!"
end

map.start=||do
	objScript{objIndex=29, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 28, 30)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 33, 26)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 30, 29)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 9, 30)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 23, 45)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 26, 16)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	if eventFlagGet(155) then return end
	playSong(22)
end

map.npc[17]=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("LEO: Kefka!\n[PAUSE]Your behavior is dishonorable!\nI can't allow this!", {bottomOfScreen=true})
	charResetStats(15, 44)
	createObj(15)
	sortObjects()
	charSetName(15, 44)
	objSetSprite(15, 21)
	objSetPal(15, 3)
	objStatusAnd(15, 0x0000)
	objIncHP(15, math.huge)
	objIncMP(15, math.huge)
	eventBattle{eventBattleOptionsIndex=124, background=63}
	PostBattle()
	playSong(0)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	fadeIn()
	setScreenLocked(true)
	waitForFade()
	sleep(1)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(5/4)
	objScript{objIndex=33, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(33)
	sleep(3/4)
	playSound(106)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	sleep(3/4)
	playSound(205)
	for i=1,9 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(2)
	playSound(24)
	for i=1,2 do SetNightPal() end
	playSound(24)
	changeBackgroundPalette{func=7, color=6, intensity=3}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1/4)
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1/4)
	end
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,3 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1)
	playSound(24)
	for i=1,2 do SetNightPal() end
	changeBackgroundPalette{func=7, color=7, intensity=3}
	for i=1,2 do SetNightPal() end
	playSound(24)
	changeBackgroundPalette{func=7, color=7, intensity=3}
	sleep(1)
	objScript{objIndex=33, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		sleep(3/15)
		objJumpHigh(objIndex)
		sleep(3/15)
	end}
	playSound(163)
	flashScreenColor(32)
	sleep(1/4)
	playSound(163)
	flashScreenColor(96)
	sleep(1/4)
	playSound(163)
	flashScreenColor(192)
	sleep(1/4)
	playSound(163)
	flashScreenColor(160)
	sleep(1/4)
	playSound(163)
	flashScreenColor(32)
	sleep(1/4)
	objWaitFor(33)
	shakeScreen(254)
	playSound(165)
	objScript{objIndex=33, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	dialog("KEFKA: Whoa! Yes, I feel some incredible magic power here, today! Wave after wave of pure, magical energy…", {bottomOfScreen=true})
	fadeOut(2)
	spcInterrupt(0x005a82)
	sleep(2)
	waitForFade()
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	shakeScreen(252)
	setScreenLocked(false)
	eventFlagSet(155, true)
	sleep(6/4)

	--_0b3f08 begin
	fadeOutSong(64)
	eventFlagSet(1278, true)
	eventFlagSet(1275, true)
	setMap{mapIndex=391, dir=0, pos={0x08, 0x0e}, noFadeIn=true, useStartEvent=true, async=true}
	spcInterrupt(0x003910)
	spcInterrupt(0x782881)
	--_0b3dcf begin
	objSetSolid(26, false)
	objSetSolid(27, false)
	objSetSolid(28, false)
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objSetSolid(32, false)
	objSetSolid(33, false)
	objSetSolid(34, false)
	objSetSolid(35, false)
	objSetSolid(36, false)
	objSetSolid(37, false)
	objSetSolid(38, false)
	--_0b3dcf end
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 8)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 7)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 8)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 8)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 7)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 8)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 8)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 8)
	end}
	objScript{objIndex=34, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 7)
	end}
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 7)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 7)
	end}
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 7)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 6)
	end}
	_0b39ac()
	fadeIn(4)
	waitForFade()
	sleep(1)
	sleep(6/4)
	--_0b3dea begin
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	playSound(243)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	playSound(243)
	nop()
	sleep(10/4)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 6)
	end}
	shakeScreen(246)
	sleep(2)
	spcInterrupt(0xff4810)
	shakeScreen(247)
	sleep(16/4)
	flashScreenColor(224)
	deleteObj(16)
	deleteObj(17)
	deleteObj(18)
	deleteObj(19)
	deleteObj(20)
	deleteObj(21)
	sortObjects()
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	playSound(240)
	objScript{objIndex=38, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		sleep(2/15)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 10)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	sleep(10/4)
	flashScreenColor(224)
	playSound(240)
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=36, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		sleep(2/15)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		sleep(2/15)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		sleep(4/15)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		sleep(4/15)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		sleep(4/15)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		sleep(6/15)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objSetVisible(objIndex, false)
		sleep(5/15)
	end}
	--_0b3ed2 begin
	deleteObj(26)
	deleteObj(27)
	deleteObj(28)
	deleteObj(29)
	deleteObj(30)
	deleteObj(31)
	deleteObj(32)
	deleteObj(33)
	deleteObj(34)
	deleteObj(35)
	deleteObj(36)
	deleteObj(37)
	deleteObj(38)
	sortObjects()
	objSetVisible(26, false)
	objSetVisible(27, false)
	objSetVisible(28, false)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(32, false)
	objSetVisible(33, false)
	objSetVisible(34, false)
	objSetVisible(35, false)
	objSetVisible(36, false)
	objSetVisible(37, false)
	objSetVisible(38, false)
	--_0b3ed2 end
	--_0b3dea end
	sleep(6/4)
	shakeScreen(244)
	spcInterrupt(0x002882)
	sleep(6/4)
	_0b38ac()
	fadeOut()
	waitForFade()
	setScreenLocked(false)
	playSong(31)
	eventFlagSet(460, true)	-- songOverride
	eventFlagSet(1278, false)
	eventFlagSet(1275, false)
	_0b3995()
	--_0b3f08 end

	eventBattle{eventBattleOptionsIndex=105, background=63, noSound=true, noBlur=true}
	setMap{mapIndex=0, dir=2, pos={0xb5, 0xc5}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		objSetVisible(objIndex, false)
		miniMapVisible = true
		changeCameraDir(180)
		changeMoveDir(180)
		vehicleMove(32, 48)
		sleep(3/60)
		vehicleMove(8, 32)
		sleep(8/60)
		vehicleMove(4, 32)
		sleep(16/60)
		vehicleMove(64, 48)
		vehicleMove(8, 88)
		sleep(16/60)
		vehicleMove(32, 80)
		sleep(17/60)
		vehicleMove(16, 32)
		sleep(5/60)
		vehicleMove(64, 80)
		vehicleMove(2, 16)
		sleep(5/60)
		vehicleMove(32, 64)
		vehicleMove(8, 16)
		vehicleMove(4, 2)
		vehicleMove(64, 48)
	end}
	setMap{mapIndex=341, zUpper=true, dir=2, pos={0x18, 0x13}, noFadeIn=true, useStartEvent=true}
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(32, false)
	objSetVisible(17, false)
	objSetVisible(25, false)
	objSetVisible(26, false)
	deleteObj(18)
	deleteObj(29)
	deleteObj(30)
	deleteObj(31)
	deleteObj(32)
	deleteObj(17)
	deleteObj(25)
	deleteObj(26)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 21)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetPos(objIndex, 27, 24)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	shakeScreen(254)
	fadeIn(2)
	waitForFade()
	sleep(3/4)
	dialog("KEFKA: I'd say you're all charged up, boys and girls…or whatever…[CLEAR]Say, remind me to show you my Magicite collection someday! You might see a few familiar faces!!!", {bottomOfScreen=true})
	sleep(5/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog("KEFKA: Now for a little Magicite hocus-pocus…!", {bottomOfScreen=true})
	objSetSolid(33, false)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(5/15)
		objAction(objIndex, 22, false)
	end}
	dialog("KEFKA: First, let's neutralize your abilities.", {bottomOfScreen=true})
	sleep(3/4)
	playSound(11)
	flashScreenColor(224)
	sleep(1/2)
	playSound(11)
	flashScreenColor(224)
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	playSound(11)
	flashScreenColor(224)
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	sleep(5/60)
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	sleep(1/4)
	sleep(3/4)
	setFixedColorMathAdd(5, 3, 3)
	playSound(11)
	for i=1,2 do
		objSetVisible(22, false)
		objSetVisible(23, false)
		objSetVisible(24, false)
		sleep(5/60)
		objSetVisible(22, true)
		objSetVisible(23, true)
		objSetVisible(24, true)
		sleep(1/4)
	end
	disableFixedColorMath()
	sleep(1/2)
	setFixedColorMathAdd(5, 3, 3)
	playSound(11)
	for i=1,2 do
		objSetVisible(22, false)
		objSetVisible(23, false)
		objSetVisible(24, false)
		sleep(5/60)
		objSetVisible(22, true)
		objSetVisible(23, true)
		objSetVisible(24, true)
		sleep(1/4)
	end
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	deleteObj(22)
	deleteObj(23)
	deleteObj(24)
	sortObjects()
	sleep(1/2)
	playSound(11)
	disableFixedColorMath()
	sleep(1/4)
	playSound(11)
	flashScreenColor(224)
	sleep(1/2)
	shakeScreen(253)
	sleep(1/2)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(5/4)
	for i=1,4 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objAction(objIndex, 24, false)
	end}
	dialog("KEFKA: Now, little Espers…\nLet's see whatcha got!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	eventFlagSet(1527, true)
	createObj(27)
	sortObjects()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 24, 18)
	end}
	objSetVisible(27, true)
	objSetSolid(27, false)
	sleep(3/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	flashScreenColor(96)
	sleep(1/4)
	for i=1,2 do
		playSound(109)
		flashScreenColor(96)
		sleep(1/4)
	end
	createObj(28)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 25, 11)
	end}
	objSetVisible(28, true)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
	end}
	sleep(1/4)
	objSetVisible(28, false)
	sleep(1)
	for i=1,4 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(3/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	eventFlagSet(1527, true)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 24, 18)
	end}
	objSetVisible(27, true)
	sleep(3/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
	end}
	sleep(1/2)
	flashScreenColor(160)
	sleep(1/4)
	for i=1,2 do
		playSound(109)
		flashScreenColor(160)
		sleep(1/4)
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 24, 26)
	end}
	objSetVisible(28, true)
	sleep(1/2)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 4)
	end}
	sleep(1/4)
	objSetVisible(28, false)
	sleep(1)
	for i=1,4 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(1)
	playSound(163)
	flashScreenColor(32)
	sleep(1/4)
	playSound(163)
	flashScreenColor(96)
	sleep(1/4)
	playSound(163)
	flashScreenColor(192)
	sleep(1/4)
	playSound(163)
	flashScreenColor(160)
	sleep(1/4)
	playSound(163)
	flashScreenColor(32)
	sleep(1)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("KEFKA: Eh?!\nYou wanna take me on?\nFine. Here I am…", {bottomOfScreen=true})
	charResetStats(15, 43)
	createObj(15)
	sortObjects()
	charSetName(15, 43)
	objSetSprite(15, 21)
	objSetPal(15, 3)
	objStatusAnd(15, 0x0000)
	objIncHP(15, math.huge)
	objIncMP(15, math.huge)
	eventBattle{eventBattleOptionsIndex=97, background=63}
	fadeIn(4)
	waitForFade()
	sleep(1)
	dialog("KEFKA: This is ridiculous!\nI had no idea you were such wimps! [PAUSE]Time to put a stop to all of this.", {bottomOfScreen=true})
	sleep(5/4)
	for i=1,7 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 16, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 17, false)
		end}
	end
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	createObj(34)
	createObj(35)
	createObj(36)
	createObj(37)
	createObj(42)
	createObj(44)
	sortObjects()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 24, 18)
	end}
	playSound(1)
	objSetVisible(27, true)
	objSetVisible(34, true)
	objSetVisible(35, true)
	objSetVisible(36, true)
	objSetVisible(37, true)
	objSetVisible(42, true)
	objSetVisible(44, true)
	sleep(5/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	playSound(70)
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
	end}
	objScript{objIndex=36, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=42, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
	end}
	objScript{objIndex=44, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	sleep(1/2)
	flashScreenColor(32)
	playSound(109)
	sleep(1/4)
	flashScreenColor(64)
	playSound(109)
	sleep(1/4)
	flashScreenColor(96)
	playSound(109)
	sleep(1/4)
	flashScreenColor(128)
	playSound(109)
	sleep(1/4)
	flashScreenColor(160)
	playSound(109)
	sleep(1/4)
	flashScreenColor(192)
	playSound(109)
	sleep(1/4)
	flashScreenColor(224)
	playSound(109)
	sleep(3/4)
	shakeScreen(248)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	objSetVisible(27, false)
	objSetVisible(34, false)
	objSetVisible(35, false)
	objSetVisible(36, false)
	objSetVisible(37, false)
	objSetVisible(42, false)
	objSetVisible(44, false)
	deleteObj(27)
	deleteObj(34)
	deleteObj(35)
	deleteObj(36)
	deleteObj(37)
	deleteObj(42)
	deleteObj(44)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 25, 11)
	end}
	objSetVisible(28, true)
	createObj(38)
	createObj(39)
	createObj(40)
	createObj(41)
	createObj(43)
	createObj(45)
	sortObjects()
	objSetVisible(38, true)
	objSetVisible(39, true)
	objSetVisible(40, true)
	objSetVisible(41, true)
	objSetVisible(43, true)
	objSetVisible(45, true)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=38, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=39, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 5)
	end}
	objScript{objIndex=40, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 6)
	end}
	objScript{objIndex=41, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
	end}
	objScript{objIndex=43, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=45, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
	end}
	sleep(5/4)
	flashScreenColor(224)
	playSound(23)
	objSetVisible(28, false)
	objSetVisible(38, false)
	objSetVisible(39, false)
	objSetVisible(40, false)
	objSetVisible(41, false)
	objSetVisible(43, false)
	objSetVisible(45, false)
	sleep(1)
	dialog("KEFKA: Phew…\nI think I have plenty of Magicite for the time being…[CLEAR]that is, until I make my way through your precious sealed gate!!", {async=true,bottomOfScreen=true})
	for i=1,9 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	waitForDialogWindow()
	sleep(3/4)
	for i=1,3 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(3/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("KEFKA: I don't believe this!", {bottomOfScreen=true})
	fadeOut(2)
	playSound(205)
	for i=1,9 do
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	eventFlagSet(460, false)	-- songOverride
	waitForFade()
	eventFlagSet(1527, false)
	eventFlagSet(1309, false)
	eventFlagSet(1590, false)
	eventFlagSet(1591, false)
	eventFlagSet(1593, false)
	eventFlagSet(1594, false)
	eventFlagSet(1592, false)
	setScreenLocked(false)
	createObj(1)
	createObj(0)
	sortObjects()
	charSetParty(1, 1)
	charSetParty(0, 1)
	sortObjects()
	charSetParty(14, 0)
	deleteObj(14)
	sortObjects()
	createObj(8)
	createObj(7)
	sortObjects()
	charSetParty(8, 1)
	charSetParty(7, 1)
	sortObjects()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	fadeOutSong(24)
	waitForSPC(3)
	sleep(2)
	setMap{mapIndex=340, dir=2, pos={0x36, 0x13}, noFadeIn=true, async=true}
	setMapLayer{layer=1, x=50, y=18, w=2, h=7, data={2, 2, 2, 2, 2, 2, 61, 61, 240, 240, 240, 59, 240, 240}}
	setMapLayer{layer=2, x=50, y=18, w=2, h=7, data={207, 174, 159, 190, 201, 205, 153, 157, 169, 173, 185, 189, 201, 201}}
	refreshMapLayerChanges()
	playSong(5)
	SetPartyForCharFlag()
	PartySetNotSolid()
	objSetVisible(49, true)
	objSetVisible(0, true)
	objSetVisible(1, true)
	objSetVisible(8, true)
	objSetVisible(7, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	fadeIn(4)
	waitForFade()
	setScreenLocked(true)
	sleep(2)
	dialog("[TERRA]: General Leo…", {bottomOfScreen=true})
	eventFlagSet(156, true)

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'HolyKnight'
	gameState.unlockJob'Regulator'

	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	setMapLayer{layer=2, x=54, y=17, w=1, h=1, data={34}, refresh=true}
	sleep(5/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		sleep(8/15)
		objAction(objIndex, 33, false)
	end}
	sleep(6/4)
	setScreenLocked(false)
	dialog("[TERRA]: People only seem to want power. Do they really want to be like me?", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("[TERRA]: I…I wanted to learn so much more from you…", {bottomOfScreen=true})
	sleep(5/4)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(12/4)
	for i=1,7 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			sleep(1/15)
		end}
	end
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	playSound(151)
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog"Interceptor!?\nThat's a nasty wound!"
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[LOCKE]: We not only lost Leo, but [SHADOW], too…\n[PAUSE]Curse the Empire!"
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(10/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objAction(objIndex, 34, false)
	end}
	dialog"[LOCKE]: This'll have to do…"
	objScript{objIndex=7, cb=|objIndex|do
		sleep(8/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"[CELES]: He was so gentle…"
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, false)
	end}
	dialog"[RELM]: I'll go with you."
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[LOCKE]: Now I'm worried about [EDGAR] and the others…[CLEAR][TERRA]: I wish I could say they were safe."
	objWaitFor(0)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objWaitFor(1)
	objWaitFor(0)
	objWaitFor(17)
	objWaitFor(7)
	fadeOut(4)
	waitForFade()
	sleep(1)
	playSong(29)
	eventFlagSet(460, true)	-- songOverride
	setMap{mapIndex=0, dir=1, pos={0xd3, 0xaa}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleMove(4, 15)
		sleep(5/60)
		vehicleMove(8, 18)
		sleep(43/60)
		vehicleMove(2, 15)
		sleep(2/60)
		fadeOut()
		sleep(2/60)
	end}
	setMap{mapIndex=340, zUpper=true, dir=2, pos={0x16, 0x1c}, noFadeIn=true, useStartEvent=true}
	setScreenLocked(true)
	eventFlagSet(460, false)	-- songOverride
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	SetPartyForCharFlag()
	partySetChars(0, 1, 7, 8)
	sortObjects()
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	objWaitFor(1)
	objWaitFor(0)
	objWaitFor(7)
	objWaitFor(8)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 26, 30)
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(1527, true)
	createObj(16)
	sortObjects()
	fadeIn(4)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 6)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 6)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 6)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 6)
	end}
	sleep(3/4)
	dialog"[SETZER]: We've been had!!\nThe Emperor is a liar!"
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 2)
	end}
	dialog("[CYAN]: Thanks to [EDGAR], we escaped before anything bad happened…", {bottomOfScreen=true})
	objScript{objIndex=1, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, false)
			sleep(3/15)
			objSetDir(objIndex, 3)
			sleep(5/15)
		until false
	end}
	dialog("[LOCKE]: Way to go, [EDGAR]!", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
	end}
	dialog"[EDGAR]: I got to know the gal who brought us tea.\nAfter a while, she just blurted out the whole crooked plan."
	objWaitFor(22)
	for i=1,5 do
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(5/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[SABIN]: So…you finally hit pay dirt, eh?"
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		end}
	end
	dialog"[EDGAR]: Watch your mouth!\nThere're ladies present!\nI was a perfect gentleman."
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(3/15)
		objAction(objIndex, 35, false)
	end}
	dialog"[LOCKE]: General Leo's gone…\n[PAUSE]Kefka did him in… [PAUSE]"
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(5/15)
		objAction(objIndex, 32, false)
	end}
	dialog("[CYAN]: Sir Leo?! Gone?!\n[PAUSE]What a waste…\nHe was their finest soldier…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[EDGAR]: We need to rethink our plans. Let's return to the airship."
	sleep(3/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	for i=1,2 do
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objAction(objIndex, 13, false)
		end}
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objAction(objIndex, 12, false)
		end}
	end
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[STRAGO]: May I accompany you?"
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
	end}
	dialog"[EDGAR]: Who're you?"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[LOCKE]: He's one of this town's citizens."
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	dialog"[TERRA]: He's descended from the Mage Warriors of yore.\nI think he can be a big help."
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	_0b6a22()
	sleep(3/4)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(10/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[STRAGO]: We must expect the Empire to flex its new-found muscle soon."
	objWaitFor(7)
	objScript{objIndex=8, cb=|objIndex|do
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
			sleep(3/15)
			objAction(objIndex, 35, true)
			sleep(3/15)
		until false
	end}
	dialog"[RELM]: Me too! [PAUSE]\n[STRAGO]: I don't think so."
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	for i=1,5 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[SABIN]: Yeah, right kid!"
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		repeat
			objSetDir(objIndex, 0)
			sleep(1/15)
			objAction(objIndex, 23, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(13/15)
		objAction(objIndex, 24, false)
	end}
	dialog"[RELM]: What?\nWho is this puffed up aerobics instructor, anyway?[CLEAR][SABIN]: Kid's got quite a lip!"
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objAction(objIndex, 24, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[RELM]: Aaack!\nI'm gonna paint your portrait!"
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(5/4)
	objScript{objIndex=1, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=0, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=7, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
		until false
	end}
	dialog"Uwaaa! S…stop!"
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 26)
	end}
	_0b6a22()
	sleep(3/4)
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		sleep(5/15)
		objAction(objIndex, 29, false)
	end}
	dialog"[STRAGO]: All right all ready!\nIf you insist…\n[RELM]: That's better!"
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(3/15)
		objAction(objIndex, 24, false)
	end}
	dialog"[SABIN]: Let's go!"
	PartySetNotSolid()
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(17, false)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 7)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 7)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(4/15)
		objMove(objIndex, 3, 6)
		sleep(4/15)
		objMove(objIndex, 1, 5)
	end}
	dialog"[RELM]: What's wrong, lover boy?\n[EDGAR]: How old are you?\n[RELM]: 10…why?"
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 25, false)
		sleep(3/15)
		objAction(objIndex, 26, false)
		sleep(3/15)
		objAction(objIndex, 25, false)
		sleep(3/15)
		objAction(objIndex, 26, false)
	end}
	createObj(16)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 20, 28)
	end}
	_0b6a22()
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[RELM]: I'm coming along, too."
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 32, false)
	end}
	dialog("[EDGAR]: You've grown up entirely too fast!\n[PAUSE]Lighten up, okay?!", {bottomOfScreen=true})
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
	end}
	PartySetSolid()
	setScreenLocked(false)
	fadeOut(4)
	objWaitFor(22)
	waitForFade()
	deleteObj(16)
	sortObjects()
	eventFlagSet(1527, false)
	eventFlagSet(754, false)	-- charAvail_cyan
	eventFlagSet(755, false)	-- charAvail_shadow
	eventFlagSet(756, false)	-- charAvail_edgar
	eventFlagSet(757, false)	-- charAvail_sabin
	eventFlagSet(761, false)	-- charAvail_setzer
	eventFlagSet(763, false)	-- charAvail_gau
	eventFlagSet(758, false)	-- charAvail_celes
	objSetFullHPMP(2)
	objSetFullHPMP(3)
	objSetFullHPMP(4)
	objSetFullHPMP(5)
	objSetFullHPMP(9)
	objSetFullHPMP(11)
	objSetFullHPMP(6)
	eventFlagSet(754, true)	-- charAvail_cyan
	eventFlagSet(756, true)	-- charAvail_edgar
	eventFlagSet(757, true)	-- charAvail_sabin
	eventFlagSet(761, true)	-- charAvail_setzer
	eventFlagSet(763, true)	-- charAvail_gau
	eventFlagSet(758, true)	-- charAvail_celes
	--_0c0935 begin
	if eventFlagGet(762) then		-- charAvail_mog
		eventFlagSet(762, false)	-- charAvail_mog
		objSetFullHPMP(10)
		eventFlagSet(762, true)		-- charAvail_mog
	end
	--_0c0935 end
	objStatusAnd(3, 0x0000)
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(157, true)		-- Thamasa_Completed
	eventFlagSet(442, true)		-- airshipIsOnGround
	eventFlagSet(1370, true)
	eventFlagSet(1369, true)
	eventFlagSet(1312, false)
	eventFlagSet(1384, true)
	_0c6928()
	_0acfbd()
	_0b6a37()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objSetSolid(19, true)
	objSetSolid(20, true)
	objSetSolid(21, true)
	objSetSolid(17, true)
	setMap{mapIndex=0, dir=0, pos={0xf9, 0x80}, async=true}
	worldScript{cb=|objIndex|do
		airshipSetPos(249, 127)
	end}
	endScript()
end

map.touch[0]=map.touch[1]:=map.touch[2]:=map.touch[3]:=map.touch[4]:=map.touch[5]:=map.npc[6]:=||do
	_0c0960()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
end
map.touch[6]=map.touch[7]:=map.touch[8]:=map.touch[9]:=map.touch[10]:=map.touch[11]:=map.npc[7]:=||do
	_0c0960()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
end

map.touch[12]=map.touch[13]:=map.touch[14]:=map.touch[15]:=map.npc[8]:=||do
	_0c0960()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
end

return map
