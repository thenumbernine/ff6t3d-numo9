local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map240_ ----------------
-- Vector: Town Exterior (After Train Ride)

local commonEvents = require 'ff6.event.common'
local _0a9d14 = commonEvents!._0a9d14
local _0ac807 = commonEvents!._0ac807
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local _0ac7fe = commonEvents!._0ac7fe
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.touch[3] = commonEvents!.SavePoint

-- only called by map240
local _0c818c=||do
	playSong(26)
	eventFlagSet(460, true)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[SETZER]: I was starting to worry…"
	sleep(1/2)
	SetPartyForCharFlag()
	partySetChars(1, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	dialog"[SETZER]: ?\nWhat's up with [CELES]?\n[LOCKE]: ……"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	for i=1,3 do
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end
	sleep(1/2)
	dialog"[SETZER]: We'll talk later.\nLet's get outta here!"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/4)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	setScreenLocked(true)
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
	end}
	fadeOut()
	waitForFade()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	sortObjects()
	eventFlagSet(106, true)
	setScreenLocked(false)
	setMap{mapIndex=244, dir=0, pos={0x12, 0x10}, noFadeIn=true, async=true}
	updateParty()
	objSetVisible(49, false)
	sortObjects()
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 24)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 5)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog"KEFKA: Crud!\nWhat a mess!!"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 1, 5)
		objMove(objIndex, 0, 2)
	end}
	setMapLayer{layer=1, x=17, y=11, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	setMap{mapIndex=250, dir=0, pos={0x70, 0x31}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	createObj(26)
	objSetVisible(26, true)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetPos(objIndex, 110, 54)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
	objWaitFor(26)
	sleep(3/4)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	dialog"KEFKA: I don't think so…!\nYou won't get away!"
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	playSound(150)
	sleep(1/2)
	spcInterrupt(0xa00182)
	playSound(165)
	shakeScreen(250)
	sleep(1)
	setMap{mapIndex=241, dir=0, pos={0x12, 0x07}, noFadeIn=true}
	spcInterrupt(0xff0182)
	playSong(0)
	shakeScreen(250)
	changeMapPalette(14, 15)
	objSetVisible(49, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1)
	playSong(73)
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	sleep(16/4)
	fadeOut()
	waitForFade()
	objSetFullHPMP(9)
	createObj(9)
	charSetParty(9, 1)
	sortObjects()
	eventFlagSet(745, true)		-- charInit_setzer
	eventFlagSet(761, true)		-- charAvail_setzer

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Gambler'

	eventFlagSet(1579, false)
	eventFlagSet(1605, false)
	eventFlagSet(1613, true)
	eventFlagSet(1612, true)
	eventFlagSet(1595, false)
	eventFlagSet(107, true)
	shakeScreen(248)
	setScreenLocked(false)
	updateParty()
	objSetVisible(49, true)

	--_0b3ff1
	setMap{mapIndex=6, dir=3, pos={0x14, 0x06}, noFadeIn=true, async=true}
	eventFlagSet(582, true)
	setScreenLocked(false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 5)
		objSetDir(objIndex, 2)
	end}
	fadeIn(8)
	objWaitFor(49)
	updateParty()
	SetPartyForCharFlag()
	partySetChars(1, 9, 255, 255)
	PartySetNotSolid()
	objScript{objIndex=9, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 1)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 3)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 2)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
		sleep(1/15)
	end}
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 35, false)
	end}
	dialog("[LOCKE]: Let's not overstay our visit. We're outta here on the double!", {bottomOfScreen=true})
	objWaitFor(1)
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objAction(objIndex, 33, false)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		sleep(8/15)
	end}
	sleep(3/4)
	objScript{objIndex=9, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(15/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[SETZER]: Right. [PAUSE]\nSpeaking of which…\nMaybe we should be leaving.", {bottomOfScreen=true})
	objWaitFor(9)
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	for i=1,3 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		sleep(1/2)
	end
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 19, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 19, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
	end}

	--_0b40f2
	setCharSwitchFlags(0xde)
	if eventFlagGet(418) then
		dialog("[CYAN]: Whoa!\nWhat IS that?!", {bottomOfScreen=true})
		eventFlagSet(496, true)
	end
	if not eventFlagGet(496) then
		if eventFlagGet(420) then
			dialog("[EDGAR]: Something horrible's coming!!", {bottomOfScreen=true})
			eventFlagSet(497, true)
		end
		if not eventFlagGet(497) then
			if eventFlagGet(421) then
				dialog("[SABIN]: Uwaaoo!\nWhat in the.?", {bottomOfScreen=true})
				eventFlagSet(498, true)
			end
			if not eventFlagGet(498) and eventFlagGet(427) then
				dialog("[GAU]: Gau!\n[GAU] go!!", {bottomOfScreen=true})
				eventFlagSet(499, true)
			end
		end
	end

	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	sleep(1)
	sleep(1/2)
	for i=1,3 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		sleep(1/2)
	end
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 19, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 19, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	sleep(1/2)
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
	end}

	--_0b4132
	setCharSwitchFlags(0xde)
	if eventFlagGet(418) and not eventFlagGet(496) then
		dialog("[CYAN]: Whoa!\nWhat IS that?!", {bottomOfScreen=true})
		eventFlagSet(500, true)
	end
	if eventFlagGet(420) and not eventFlagGet(500) and not eventFlagGet(497) then
		dialog("[EDGAR]: Something horrible's coming!!", {bottomOfScreen=true})
		eventFlagSet(501, true)
	end
	if eventFlagGet(421) and not eventFlagGet(501) and not eventFlagGet(498) then
		dialog("[SABIN]: Uwaaoo!\nWhat in the.?", {bottomOfScreen=true})
		eventFlagSet(502, true)
	end
	if eventFlagGet(427) and not eventFlagGet(502) and not eventFlagGet(499) then
		dialog("[GAU]: Gau!\n[GAU] go!!", {bottomOfScreen=true})
	end

	objScript{objIndex=9, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 35, true)
		sleep(1/15)
	end}
	PartySetSolid()
	eventFlagSet(460, false)
	fadeOut()
	waitForFade()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	_0acfbd()
	eventBattle{eventBattleOptionsIndex=71, background=37}
	PostBattle()
	for i=1,6 do
		changeBackgroundPalette{func=7, color=7, intensity=3}
	end

	if eventFlagGet(559) then return end
	--_0ac3c7
	eventFlagSet(460, true)
	playSong(53)
	setMap{mapIndex=0, dir=0, pos={0x79, 0xbc}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleMove(41, 72)
		vehicleMove(36, 32)
		vehicleMove(72, 32)
		vehicleMove(80, 32)
		vehicleMove(48, 32)
		sleep(16/60)
	end}
	setMap{mapIndex=6, zUpper=true, dir=3, pos={0x0f, 0x06}, noFadeIn=true}
	SetPartyForCharFlag()
	objSetVisible(9, true)
	partySetChars(1, 9, 255, 255)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetPos(objIndex, 8, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 15, 7)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetPos(objIndex, 16, 6)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	fadeIn()
	waitForFade()
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objAction(objIndex, 34, false)
	end}
	dialog"[LOCKE]: I'm worried about [TERRA]. Let's return to Zozo."
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	dialog"[SETZER]: [TERRA]?\nWho's that?[CLEAR][LOCKE]: I'll explain on the way…\n…about [TERRA]…Espers…the Returners…"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	fadeOut()
	waitForFade()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setMap{mapIndex=0, dir=0, pos={0x60, 0xa2}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleMove(52, 24)
		sleep(8/60)
		vehicleMove(8, 24)
		sleep(8/60)
		vehicleMove(16, 16)
		sleep(16/60)
		vehicleMove(36, 16)
		sleep(10/60)
		vehicleMove(50, 4)
		vehicleMove(16, 88)
		vehicleMove(2, 6)
		sleep(16/60)
		vehicleMove(80, 48)
		vehicleMove(83, 32)
		sleep(8/60)
		airshipSetPos(22, 90)
	end}
	setMap{mapIndex=226, setParentMap=true, zUpper=true, dir=0, pos={0x52, 0x25}, noFadeIn=true}
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		setCharSwitchFlags(0xde)
		if not eventFlagGet(427) then
			objSetFullHPMP(11)
			objIncHP(11, math.huge)
			objIncMP(11, math.huge)
			objStatusAnd(11, 0x0000)
			eventFlagSet(822, true)
		end
	end
	--_0ac474
	if not eventFlagGet(418) then
		objSetFullHPMP(2)
		objIncHP(2, math.huge)
		objIncMP(2, math.huge)
		objStatusAnd(2, 0x0000)
		eventFlagSet(819, true)
	end
	--_0ac488
	if not eventFlagGet(420) then
		objSetFullHPMP(4)
		objIncHP(4, math.huge)
		objIncMP(4, math.huge)
		objStatusAnd(4, 0x0000)
		eventFlagSet(820, true)
	end
	--_0ac49c
	if not eventFlagGet(421) then
		objSetFullHPMP(5)
		objIncHP(5, math.huge)
		objIncMP(5, math.huge)
		objStatusAnd(5, 0x0000)
		eventFlagSet(821, true)
	end
	--_0ac4b0
	setMap{mapIndex=226, zUpper=true, dir=0, pos={0x52, 0x1a}, useStartEvent=true, async=true}
	eventFlagSet(107, true)
	eventFlagSet(1557, false)
	eventFlagSet(1558, false)
	eventFlagSet(1559, false)
	eventFlagSet(1560, false)
	eventFlagSet(1562, false)
	eventFlagSet(1561, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
	end}
	dialog"We're all here…"
	fadeOutSong(128)
	SetPartyForCharFlag()
	partySetChars(1, 9, 255, 255)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 16, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	dialog"[LOCKE]: [TERRA]…"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	_0ac807()
	sleep(1/2)
	objScript{objIndex=9, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,3 do _0ac7fe() end
	objScript{objIndex=9, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	_0a9d14()
	dialog"[LOCKE]: Magicite!!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	playSound(94)
	for i=1,2 do
		for i=1,18 do
			changeSpritePalette{func=1, color=7, intensity=3, 96, 111}
			sleep(2/60)
		end
		objScript{objIndex=9, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		for i=1,18 do
			changeSpritePalette{func=3, color=7, intensity=3, 96, 111}
			sleep(2/60)
		end
	end
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetVisible(19, false)
	sortObjects()
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[TERRA]: Father…?"
	for i=1,4 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	dialog"[TERRA]: I remember it all…\nI was raised in the Esper's world."
	playSong(33)
	sleep(1)
	fadeOut(2)
	waitForFade()
	charResetStats(14, 30)
	objSetSprite(14, 48)
	objSetPal(14, 4)
	charSetParty(1, 0)
	charSetParty(14, 1)
	charSetParty(2, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(11, 0)
	charSetParty(9, 0)
	deleteObj(1)
	createObj(14)
	deleteObj(2)
	deleteObj(4)
	deleteObj(5)
	deleteObj(11)
	deleteObj(9)
	setMap{mapIndex=217, zUpper=true, dir=2, pos={0x20, 0x0c}, useStartEvent=true, async=true}
	shakeScreen(253)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objMove(objIndex, 0, 3)
		sleep(8/15)
		objMove(objIndex, 2, 3)
	end}
	sleep(1)
	dialog("\n\n[TAB 5]The Esper World… [SLEEP 18][KEYPRESS][END]M", {async=true,hideBG=true})
	sleep(40/4)
	fadeOut()
	objWaitFor(48)
	updateParty()
	setScreenLocked(false)
	setMap{mapIndex=219, zUpper=true, dir=2, pos={0x22, 0x0a}, async=true}
	shakeScreen(248)
	setUserControl(true)
	eventFlagSet(460, false)
	eventFlagSet(824, true)
	eventFlagSet(823, true)
	eventFlagSet(450, true)
end

map.start=||do
	shakeScreen(244)
end

map.touch[0]=||do
	if not eventFlagGet(105) or eventFlagGet(107) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	if not eventFlagGet(559) then return _0c818c() end
end

map.touch[2]=||do
	if not eventFlagGet(105) or eventFlagGet(107) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	if not eventFlagGet(559) then return _0c818c() end
end

map.touch[1]=||do
	if not eventFlagGet(105) or eventFlagGet(107) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	return _0c818c()
end

return map
