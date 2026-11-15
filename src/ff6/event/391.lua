local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map391_ ----------------
-- Cave to the Sealed Gate: Gate

local commonEvents = require 'ff6.event.common'
local _0b0e1c = commonEvents!._0b0e1c
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local espervilleEvents = require 'ff6.event.esperville'
local _0b38ac = espervilleEvents!._0b38ac
local _0b3995 = espervilleEvents!._0b3995

-- map391 only
local _0b3890=||do
	spcInterrupt(0x1e0083)
	changeBackgroundPalette{func=2, color=6, intensity=0, 99, 99}
	spcInterrupt(0x640082)
	playSound(227)
	changeBackgroundPalette{func=7, color=6, intensity=3, 99, 99}
	nop()
	spcInterrupt(0xff0082)
	spcInterrupt(0x800083)
end

-- map391 only
local _0b3980=||do
	objScript{objIndex=50, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
end

map.start=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	changeMapPalette(14, 19)
	changeMapPalette(15, 14)
end
map.touch[0]=map.npc[6]:=map.npc[7]:=map.npc[8]:=||do
	if eventFlagGet(121) then return end
	spcInterrupt(0x783910)
	_0b3890()
	_0b3980()
	createObj(22)
	createObj(23)
	createObj(24)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
	end}
	_0b0e1c()
	partySetChars(0, 255, 255, 255)
	SetPartyForCharFlag()
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 7)
	end}
	sleep(6/4)
	spcInterrupt(0x966481)
	_0b38ac()
	dialog("This is the sealed gate.", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 4)
	end}
	_0b3890()
	sleep(6/4)

	--_0b3f9a
	setCharSwitchFlags(0xde)
	if eventFlagGet(417) then
		objScript{objIndex=1, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
		end}
		dialog"[LOCKE]: Beyond is the Esper World…"
		sleep(1/2)
	end
	if eventFlagGet(418) then
		objScript{objIndex=2, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
		end}
		dialog"[CYAN]: What an eerie place."
		sleep(1/2)
	end
	if eventFlagGet(420) then
		objScript{objIndex=4, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
		end}
		dialog"[EDGAR]: From here on, it's all up to [TERRA]…"
		sleep(1/2)
	end
	if eventFlagGet(421) then
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
		end}
		dialog"[SABIN]: We're counting on you, [TERRA]…"
		sleep(1/2)
	end
	if eventFlagGet(425) then
		objScript{objIndex=9, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
		end}
		dialog"[SETZER]: Why'd you bring me to such an awful place!?"
		sleep(1/2)
	end

	spcInterrupt(0xc83281)
	sleep(6/4)
	setScreenLocked(false)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 0, 1)
	end}
	dialog"[TERRA]: ……"
	objWaitFor(0)
	sleep(1/2)
	spcInterrupt(0xff6481)
	_0b3890()
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	sleep(3/4)
	setScreenLocked(true)
	sleep(1)
	spcInterrupt(0x000081)
	playSound(205)
	sleep(2)
	nop()
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
	end}
	spcInterrupt(0xff1f10)
	objWaitFor(48)
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	dialog"[TERRA]! [PAUSE]\n…the gate.quickly!"
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	_0b38ac()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	fadeOut()
	waitForFade()
	objSetVisible(0, false)
	charSetParty(0, 0)
	charResetStats(15, 42)
	createObj(15)
	sortObjects()
	charSetName(15, 42)
	objSetSprite(15, 21)
	objSetPal(15, 3)
	objStatusAnd(15, 0xfff7)
	objIncHP(15, math.huge)
	objIncMP(15, math.huge)
	_0acfbd()
	eventBattle{eventBattleOptionsIndex=121, background=63, noSound=true}
	PostBattle()
	charSetParty(15, 0)
	spcInterrupt(0x963910)
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 9, 15)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetPos(objIndex, 7, 15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 15)
		sleep(1/15)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	objSetVisible(0, true)
	fadeIn()
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}

	--_0b38c8
	for i=1,9 do
		changeSpritePalette{func=4, color=4, intensity=3, 33, 47}
	end
	playSound(64)
	sleep(1/2)
	for i=1,9 do
		changeSpritePalette{func=6, color=4, intensity=3, 33, 47}
	end
	for i=1,9 do
		changeSpritePalette{func=4, color=2, intensity=3, 33, 47}
	end
	playSound(64)
	sleep(1/2)
	for i=1,9 do
		changeSpritePalette{func=6, color=2, intensity=3, 33, 47}
	end
	for i=1,9 do
		changeSpritePalette{func=4, color=1, intensity=3, 33, 47}
	end
	playSound(64)
	sleep(1/2)
	for i=1,9 do
		changeSpritePalette{func=6, color=1, intensity=3, 33, 47}
	end
	objSetVisible(0, false)
	objSetSprite(0, 18)
	objSetPal(0, 6)
	changeMapPalette(14, 8)
	objSetVisible(0, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	for i=1,9 do
		changeSpritePalette{func=4, color=4, intensity=3, 97, 111}
	end
	playSound(64)
	sleep(1/2)
	for i=1,9 do
		changeSpritePalette{func=6, color=4, intensity=3, 97, 111}
	end
	for i=1,9 do
		changeSpritePalette{func=4, color=2, intensity=3, 97, 111}
	end
	playSound(64)
	sleep(1/2)
	for i=1,9 do
		changeSpritePalette{func=6, color=2, intensity=3, 97, 111}
	end
	for i=1,9 do
		changeSpritePalette{func=4, color=1, intensity=3, 97, 111}
	end
	playSound(64)
	sleep(1/2)
	for i=1,9 do
		changeSpritePalette{func=6, color=1, intensity=3, 97, 111}
	end

	dialog"[TERRA]: Espers…\nPlease heed my call…"
	sleep(1/2)
	spcInterrupt(0x640082)
	playSound(165)
	sleep(2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	sleep(6/4)
	shakeScreen(148)
	spcInterrupt(0x002882)
	sleep(6/4)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	shakeScreen(246)
	spcInterrupt(0xff0082)
	playSound(165)
	sleep(1)
	sleep(6/4)
	objStatusAnd(15, 0xfff7)
	objIncHP(15, math.huge)
	objIncMP(15, math.huge)
	eventBattle{eventBattleOptionsIndex=122, background=63, noSound=true, noBlur=true}
	PostBattle()
	playSound(199)
	deleteObj(15)
	deleteObj(23)
	deleteObj(24)
	sortObjects()
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	charSetParty(0, 1)
	partySetChars(0, 255, 255, 255)
	fadeInPrevSong(32)
	objSetSprite(0, 0)
	objSetPal(0, 2)
	_0b3980()
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 8, 17)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 6)
	end}
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 136, 143}
	end
	fadeIn(4)
	waitForFade()

	--_0b3c58
	spcInterrupt(0x640081)
	playSong(72)
	shakeScreen(245)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 5)
	end}
	dialog("Hey! The gate!!!", {bottomOfScreen=true})
	spcInterrupt(0xff0081)
	shakeScreen(246)
	createObj(26)
	sortObjects()
	objSetVisible(26, true)
	objSetSolid(26, false)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
	end}
	sleep(1/2)
	playSound(240)
	createObj(31)
	sortObjects()
	objSetVisible(31, true)
	objSetSolid(31, false)
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(240)
	createObj(33)
	sortObjects()
	objSetVisible(33, true)
	objSetSolid(33, false)
	objScript{objIndex=33, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	playSound(240)
	createObj(29)
	sortObjects()
	objSetVisible(29, true)
	objSetSolid(29, false)
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
	end}
	sleep(1/2)
	playSound(240)
	createObj(32)
	sortObjects()
	objSetVisible(32, true)
	objSetSolid(32, false)
	objScript{objIndex=32, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	playSound(240)
	createObj(28)
	sortObjects()
	objSetVisible(28, true)
	objSetSolid(28, false)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	playSound(240)
	createObj(30)
	sortObjects()
	objSetVisible(30, true)
	objSetSolid(30, false)
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 4)
	end}
	sleep(3/4)
	playSound(240)
	createObj(36)
	sortObjects()
	objSetVisible(36, true)
	objSetSolid(36, false)
	objScript{objIndex=36, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 8)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	sleep(3/4)
	playSound(240)
	createObj(34)
	sortObjects()
	objSetVisible(34, true)
	objSetSolid(34, false)
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
	end}
	objScript{objIndex=36, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(1/2)
	playSound(240)
	createObj(27)
	sortObjects()
	objSetVisible(27, true)
	objSetSolid(27, false)
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(240)
	createObj(35)
	sortObjects()
	objSetVisible(35, true)
	objSetSolid(35, false)
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 6)
		objJump(objIndex)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(240)
	createObj(37)
	sortObjects()
	objSetVisible(37, true)
	objSetSolid(37, false)
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	playSound(240)
	createObj(38)
	sortObjects()
	objSetVisible(38, true)
	objSetSolid(38, false)
	objScript{objIndex=38, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		sleep(4/15)
	end}
	sleep(3/4)
	playSound(240)
	objScript{objIndex=38, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 6)
	end}
	sleep(3/4)
	fadeOutSong(64)
	shakeScreen(245)
	sleep(6/4)
	fadeInSong(57, 32)
	shakeScreen(244)

	sleep(12/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 5)
	end}
	spcInterrupt(0x643910)
	objScript{objIndex=50, cb=|objIndex|do
		sleep(12/15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		sleep(24/15)
		objAction(objIndex, 9, false)
	end}
	sleep(10/4)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	spcInterrupt(0x7d3910)
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	spcInterrupt(0x963910)
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	dialog"What about those Espers…?"
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objMove(objIndex, 0, 1)
	end}
	spcInterrupt(0xaa3910)
	dialog"[TERRA]: Look,\nlet's return to the airship."
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(3/15)
		objSetDir(objIndex, 1)
	end}
	fadeOut(8)
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
	end}
	sleep(5/4)
	PartySetSolid()
	setScreenLocked(false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(1134, false)
	eventFlagSet(1135, false)
	eventFlagSet(1136, false)
	eventFlagSet(1137, true)
	eventFlagSet(1613, true)
	eventFlagSet(1612, false)
	eventFlagSet(121, true)
	setMap{mapIndex=384, dir=2, pos={0x0a, 0x1c}, noFadeIn=true, useStartEvent=true, async=true}
	_0b3995()
	fadeIn()
	setUserControl(true)
end

return map
