local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map51_ ----------------
-- Narshe West Caves Defend-Terra Locke+Moogles Battle

local commonEvents = require 'ff6.event.common'
local GameOver = commonEvents!.GameOver

local narsheEvents = require 'ff6.event.narshe'
local NarsheOpenSecretCave = narsheEvents!.NarsheOpenSecretCave
local RevealAll3PartiesAndSetToFirst = narsheEvents!.RevealAll3PartiesAndSetToFirst

local LostBattle=||do
	--_0caaba
	objIncHP(49, 1)
	objIncHP(50, 1)
	objIncHP(51, 1)
	objIncHP(52, 1)
	objStatusAnd(49, 0x0000)
	objStatusAnd(50, 0x0000)
	objStatusAnd(51, 0x0000)
	objStatusAnd(52, 0x0000)
	curPartySetPos(14, 11)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	restoreDefaultParty()
end

local EnemyReachedTerra=||do
	--_0ccb82
	fadeOutSong(128)
	sleep(1/2)
	fadeOut()
	waitForFade()
	curPartySetPos(15, 12)
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(462, false)	-- enablePartySwitching
	eventFlagSet(458, false)
	eventFlagSet(449, false)	-- disableSprintShoes
	restoreDefaultParty()
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(6/4)
	dialog"[LOCKE]: Couldn't hold out…?!\nUh oh…"
	sleep(1/2)
	fadeOut(8)
	waitForFade()
	RevealAll3PartiesAndSetToFirst()
	GameOver()
end

-- consolidated function
local EnemyBattle=|objIndex, npcFlagIndex|do
	eventBattle{eventBattleOptionsIndex=5, background=63, onTouch=true}

	if not battleFlagGet(64) then	-- wonBattle
	return LostBattle() end

	fadeIn()
	waitForFade()
	playSound(45)
	objSetVisible(objIndex, false)
	sortObjects()
	eventFlagSet(npcFlagIndex, false)
	restoreDefaultParty()
end

map.npc[9]=||do
	updateParty()
end

map.npc[3]=||EnemyBattle(19, 1546)	-- NarsheCaves_3Way_EvilNPC1
map.npc[4]=||EnemyBattle(20, 1547)	-- NarsheCaves_3Way_EvilNPC2
map.npc[5]=||EnemyBattle(21, 1548)	-- NarsheCaves_3Way_EvilNPC3
map.npc[6]=||EnemyBattle(22, 1549)	-- NarsheCaves_3Way_EvilNPC4
map.npc[7]=||EnemyBattle(23, 1550)	-- NarsheCaves_3Way_EvilNPC5
map.npc[8]=||EnemyBattle(24, 1551)	-- NarsheCaves_3Way_EvilNPC6

map.start=||do
	if not eventFlagGet(303) then return end	-- NarsheCaves_3Way_DoBattle
	if eventFlagGet(438) then return end		-- mapObjNeedsLoad
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 3)
		EnemyReachedTerra()
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(32/15)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 3)
		EnemyReachedTerra()
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(64/15)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 3)
		EnemyReachedTerra()
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(128/15)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 3)
		EnemyReachedTerra()
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(192/15)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 3)
		EnemyReachedTerra()
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(240/15)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objMove(objIndex, 0, 3)
		EnemyReachedTerra()
	end}
end

-- must be the last boss,
-- when you defeat him your single-party configuration is restored
map.npc[2]=||do
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(700, false)	-- continueMusicDuringBattle
	eventBattle{eventBattleOptionsIndex=6, background=63}
	if not battleFlagGet(64) then	-- wonBattle
		playSong(13)
		eventFlagSet(460, true)	-- songOverride
		eventFlagSet(700, true)	-- continueMusicDuringBattle
		return LostBattle()
	end
--_0cadbf:
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	objSetVisible(25, false)
	objSetVisible(26, false)
	sortObjects()
	fadeIn()
	waitForFade()
	eventFlagSet(1585, false)	-- NarsheCaves_3Way_FinalBoss
	eventFlagSet(1546, false)	-- NarsheCaves_3Way_EvilNPC1
	eventFlagSet(1547, false)	-- NarsheCaves_3Way_EvilNPC2
	eventFlagSet(1548, false)	-- NarsheCaves_3Way_EvilNPC3
	eventFlagSet(1549, false)	-- NarsheCaves_3Way_EvilNPC4
	eventFlagSet(1550, false)	-- NarsheCaves_3Way_EvilNPC5
	eventFlagSet(1551, false)	-- NarsheCaves_3Way_EvilNPC6
	eventFlagSet(1552, false)
	setScreenLocked(true)
	fadeOut(2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 6)
	end}
	waitForFade()
	setMap{mapIndex=51, dir=2, pos={0x0e, 0x0b}, noFadeIn=true, async=true}
	partySetActive(2)
	sortObjects()
	objSetVisible(49, false)
	sortObjects()
	partySetActive(3)
	sortObjects()
	objSetVisible(49, false)
	sortObjects()
	partySetActive(1)
	sortObjects()
	createObj(1)
	createObj(0)
	charSetParty(2, 0)
	charSetParty(3, 0)
	charSetParty(4, 0)
	charSetParty(0, 1)
	charSetParty(10, 0)
	charSetParty(5, 0)
	charSetParty(6, 0)
	charSetParty(7, 0)
	charSetParty(8, 0)
	charSetParty(9, 0)
	charSetParty(11, 0)
	charSetParty(12, 0)
	sortObjects()
	deleteObj(10)
	deleteObj(2)
	deleteObj(3)
	deleteObj(4)
	deleteObj(5)
	deleteObj(6)
	deleteObj(7)
	deleteObj(8)
	deleteObj(9)
	deleteObj(11)
	deleteObj(12)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(1, 255, 255, 255)
	setScreenLocked(true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 13, 12)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 1)
	end}
	objSetVisible(1, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 12)
	end}
	objSetVisible(0, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	fadeIn(8)
	waitForFade()
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"[LOCKE]: Thanks, Moogles!\nWe're in your debt!"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objSetSolid(1, false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	setScreenLocked(true)
	objSetSolid(0, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objSetVisible(0, false)
	sortObjects()
	setScreenLocked(false)
	objSetSolid(1, true)
	objSetSolid(0, true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	fadeOut()
	waitForFade()
	eventFlagSet(462, false)	-- enablePartySwitching
	eventFlagSet(458, false)
	eventFlagSet(449, false)	-- disableSprintShoes
	setMap{mapIndex=41, dir=3, pos={0x15, 0x09}, noFadeIn=true, async=true}
	objSetVisible(0, false)
	sortObjects()
	createObj(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(1, 255, 255, 255)
	setScreenLocked(false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(1, true)
	sortObjects()
	fadeIn()
	waitForFade()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 5)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	createObj(0)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 6, 31)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 1)
	end}
	objSetVisible(0, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
	end}
	sleep(1)
	dialog"[LOCKE]: I think this switch'll…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	sleep(1/2)
	playSound(150)
	setMap{mapIndex=20, dir=2, pos={0x0f, 0x37}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1)
	NarsheOpenSecretCave()
	playSound(187)
	shakeScreen(243)
	sleep(1)
	setMap{mapIndex=41, dir=2, pos={0x05, 0x1d}, noFadeIn=true}
	setScreenLocked(true)
	createObj(1)
	createObj(0)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 31)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 5, 29)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(0, true)
	objSetVisible(1, true)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(6/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
	end}
	dialog"[LOCKE]: Eh?\nYou back with us now?!"
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[TERRA]: You…saved me?\n[LOCKE]: Save your thanks for the Moogles!"
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	dialog"[TERRA]: Uhh…I can't remember anything…past or present…"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: You have amnesia?!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	dialog"[TERRA]: A man said my memory would come back…[CLEAR][LOCKE]: Give it time. You're safe with me! I give you my word!\n[TERRA]: ???[CLEAR][LOCKE]: I won't leave you until your memory returns!![CLEAR]By the way, this secret entrance might be useful some day.\nDon't forget about it!"
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objSetSolid(1, false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		changeLayerPriority(0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objSetVisible(0, false)
	sortObjects()
	partySetChars(1, 0, 255, 255)
	setScreenLocked(false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	fadeOut()
	objSetVisible(1, false)
	sortObjects()
	setMap{mapIndex=20, dir=2, pos={0x0f, 0x38}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	objSetVisible(49, false)
	sortObjects()
	NarsheOpenSecretCave()
	fadeIn(8)
	waitForFade()
	sleep(1/2)
	objSetVisible(49, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={228, 177, 178, 245, 228, 225, 209, 194, 210}}
	setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 240, 240, 219, 219, 219, 219, 251, 240}}
	refreshMapLayerChanges()
	playSound(187)
	shakeScreen(243)
	sleep(1)
	eventFlagSet(303, true)	-- NarsheCaves_3Way_DoBattle
	objIncHP(0, math.huge)
	objIncHP(1, math.huge)
	objIncHP(10, math.huge)
	objStatusAnd(0, 0x0000)
	objStatusAnd(1, 0x0000)
	objStatusAnd(10, 0x0000)
	objSetSolid(1, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 7)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	setUserControl(true)
	eventFlagSet(460, true)	-- songOverride
end

return map
