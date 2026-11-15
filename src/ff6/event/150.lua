local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map150_ ----------------
-- Mobliz: Cave 2

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local _0acb25 = commonEvents!._0acb25
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local DogBark2 = commonEvents!.DogBark2

map.npc[4] = commonEvents!.DogBark2

map.touch[0]=||do
	if eventFlagGet(658) then return end
	createObj(18)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[TERRA]: Hey you guys!"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 3)
	end}
	setScreenLocked(false)
	sleep(1/2)
	dialog"[TERRA]: Katarin's having a baby."
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"KATARIN: I'm so happy to have had a child…\nBut Duane seems miserable."
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(2)
	objSetVisible(18, true)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	sleep(1)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 5)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"DUANE: Katarin… [PAUSE]… [PAUSE]\nI'm sorry.\nI didn't know how to handle this.[CLEAR]I've been an awful husband…\nBut I'm learning.\nPlease, come back with me."
	sleep(2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	fadeOutSong(160)
	sleep(2)
	shakeScreen(243)
	playSound(232)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	for i=1,2 do
		shakeScreen(243)
		playSound(232)
		sleep(1)
	end
	sleep(1/4)
	createObj(19)
	sortObjects()
	objSetVisible(19, true)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"Waaaaa!\nPhunbaba's back again!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	eventFlagSet(460, true)
	playSong(50)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	eventFlagSet(658, true)
	setUserControl(true)
end
map.npc[0]=||do
	dialog"[TERRA]: Please!\nSave this village!\nI simply can't fight…"
end
map.npc[2]=||do
	dialog"DUANE: I'll keep Katarin safe."
end
map.npc[1]=||do
	dialog"KATARIN: I feel safe when Duane's around."
end
map.npc[3]=||do
	dialog"Please!!\nRid us of Phunbaba once and for all!"
end
map.touch[1]=||do
	if eventFlagGet(191) or not eventFlagGet(658) then return end
	setScreenLocked(false)
	setMap{mapIndex=158, dir=2, pos={0x06, 0x14}, noFadeIn=true}
	objSetVisible(49, false)
	fadeIn()
	waitForFade()
	sleep(1/2)
	for i=1,4 do
		shakeScreen(243)
		playSound(232)
		sleep(1)
	end
	sleep(1/2)
	setMapLayer{layer=1, x=6, y=19, w=1, h=2, data={4, 20}, refresh=true}
	objSetVisible(49, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		shakeScreen(243)
		playSound(232)
		sleep(1)
	end
	eventFlagSet(460, false)
	eventBattle{eventBattleOptionsIndex=130, background=63}
	PostBattle()
	updateParty()
	setMapLayer{layer=1, x=6, y=19, w=1, h=2, data={4, 20}, refresh=true}
	createObj(29)
	createObj(28)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 24)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 2)
	end}
	changeMapPalette(15, 8)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	fadeIn()
	waitForFade()
	sleep(1)
	objSetVisible(29, true)
	sortObjects()
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[TERRA]!!"
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 36, false)
	end}
	sleep(10/60)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	for i=1,2 do
		playSound(103)
		for i=1,31 do
			changeSpritePalette{func=1, color=6, intensity=3, 32, 47}
		end
		for i=1,31 do
			changeSpritePalette{func=3, color=6, intensity=3, 32, 47}
		end
		sleep(1/2)
	end
	sleep(1/4)
	playSound(81)
	flashScreenColor(224)
	objSetVisible(28, true)
	objSetVisible(29, false)
	sleep(2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	_0acb25()
	createObj(0)
	charSetParty(0, 1)
	sortObjects()
	objSetFullHPMP(0)
	objOptEquip(0)
	eventFlagSet(752, true)
	objIncHP(0, math.huge)
	objIncMP(0, math.huge)
	objStatusAnd(0, 0x0000)
	objStatusOr(0, 0x0800)
	battleFlagSet(58, true)
	battleFlagSet(57, true)
	eventBattle{eventBattleOptionsIndex=131, background=63}
	PostBattle()
	deleteObj(0)
	charSetParty(0, 0)
	sortObjects()
	eventFlagSet(752, false)
	updateParty()
	battleFlagSet(58, false)
	setMap{mapIndex=158, dir=2, pos={0x0b, 0x15}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	playSong(57)
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 2)
	end}
	fadeIn(4)
	waitForFade()
	sleep(2)
	setMapLayer{layer=1, x=16, y=15, w=1, h=2, data={4, 20}, refresh=true}
	playSound(44)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(18)
	createObj(19)
	createObj(20)
	createObj(21)
	sortObjects()
	objSetVisible(18, true)
	objSetVisible(19, true)
	objSetVisible(20, true)
	objSetVisible(21, true)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(2/15)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(4/15)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(6/15)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 2, 2)
	end}
	setMapLayer{layer=1, x=6, y=19, w=1, h=2, data={4, 20}, refresh=true}
	playSound(44)
	createObj(22)
	createObj(23)
	createObj(24)
	sortObjects()
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(2/15)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 4)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(4/15)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
	end}
	sleep(2)
	spcInterrupt(0x400182)
	playSound(185)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	spcInterrupt(0x600182)
	sleep(1/4)
	spcInterrupt(0x800182)
	sleep(1/4)
	spcInterrupt(0xa00182)
	sleep(1/4)
	spcInterrupt(0xc00182)
	sleep(1/4)
	spcInterrupt(0xff0182)
	sleep(1/4)
	changeMapPalette(15, 8)
	createObj(28)
	sortObjects()
	objSetVisible(28, true)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, false)
	end}
	shakeScreen(241)
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(28, false)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 1)
		sleep(8/15)
	end}
	PartySetNotSolid()
	SetPartyForCharFlag()
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		sleep(4/15)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog("Monster again…\nI'm afraid…\nI'm always afraid…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(16/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	fadeOutSong(160)
	sleep(2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	sleep(2)
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	dialog"Mama… [PAUSE]\nIt is you, isn't it! [PAUSE]\nI can tell…"
	fadeInSong(5, 32, true)
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
		sleep(4/15)
	end}
	sleep(1/2)
	dialog("Huh? Mama?\n[TERRA]?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	dialog("Mama!!\n[TERRA]!!!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		sleep(4/15)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, false)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, false)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("[TERRA]: I…I can fight!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1/2)
	dialog("[TERRA]: Finally…\nI understand that feeling…\nEven though I kept it buried for so long.[CLEAR]I'm sure it's called…\n…… [PAUSE]…… [PAUSE]\n“Love!”[CLEAR]I now realize that we must fight for the future of our children.", {bottomOfScreen=true})
	sleep(1)
	playSound(39)
	createObj(16)
	createObj(26)
	createObj(27)
	sortObjects()
	for i=1,10 do
		changeBackgroundPalette{func=4, color=4, intensity=3}
		sleep(1/4)
	end
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(2/15)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(25, true)
	objSetVisible(26, true)
	objSetVisible(27, true)
	playSound(39)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 11, 17)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 2, 2)
			objSetPos(objIndex, 11, 17)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 3)
			objSetPos(objIndex, 11, 17)
		until false
	end}
	sleep(10/4)
	dialog("[TERRA]: Duane.\nKatarin needs your help…\nso does your new baby.[CLEAR]Listen children, your “Mama” has to go away for a while.\nI'll return when I feel your future's guaranteed!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
		sleep(2/15)
	end}
	sleep(1/2)
	dialog("“Mama…\nI'm not gonna cry!”\n“Me either!”[CLEAR][TERRA]: I'll be back.\nI promise!\nTill then…you behave!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	dialog("[TERRA]: Thank you…\nYou helped me to understand a part of myself.[CLEAR]Now I must go to war. We must all believe we have a future. We must fight for those who aren't even born yet!", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(2)
	fadeOut(2)
	waitForFade()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	eventFlagSet(1649, false)
	eventFlagSet(1655, true)
	eventFlagSet(1646, false)
	eventFlagSet(1654, true)
	eventFlagSet(1652, false)
	eventFlagSet(191, true)
	eventFlagSet(460, false)
	setMap{mapIndex=158, dir=2, pos={0x0b, 0x15}, noFadeIn=true, useStartEvent=true, async=true}
	createObj(0)
	charSetParty(0, 1)
	sortObjects()
	eventFlagSet(752, true)
	objSetFullHPMP(0)
	objIncHP(0, math.huge)
	objIncMP(0, math.huge)
	objStatusAnd(0, 0x0000)
	updateParty()
	fadeIn(4)
	waitForFade()
	setScreenLocked(false)
	setUserControl(true)
end

-- also map154_start
map.start=||do
	if eventFlagGet(460) then
	elseif eventFlagGet(191) then
		if eventFlagGet(460) then return end
		spcInterrupt(0xff8081)
		playSong(5)
	else
		spcInterrupt(0xff8081)
		playSong(52)
	end
end

return map
