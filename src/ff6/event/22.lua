local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map22_ ----------------
-- Narshe: Hills Maze (WoB)

local commonEvents = require 'ff6.event.common'
local _0c9ad5 = commonEvents!._0c9ad5
local GameOver = commonEvents!.GameOver
local RestoreParty = commonEvents!.RestoreParty
local _0acca4 = commonEvents!._0acca4
local RestorePartyHP = commonEvents!.RestorePartyHP
local _0acb25 = commonEvents!._0acb25
local Return = commonEvents!.Return

-- map22 only
-- remove solid from all party-mirror npcs
local _0cc35b=||do
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(21, false)
	objSetSolid(19, false)
	objSetSolid(22, false)
	objSetSolid(20, false)
	objSetSolid(23, false)
end

-- map22 only
-- set solid to all party-mirror npcs
local _0cc36a=||do
	objSetSolid(17, true)
	objSetSolid(18, true)
	objSetSolid(21, true)
	objSetSolid(19, true)
	objSetSolid(22, true)
	objSetSolid(20, true)
	objSetSolid(23, true)
end

-- map22 only
local _0cc379=||do
	-- 0xde = set flags for all characters in the current active party.
	setCharSwitchFlags(0xde)
	if eventFlagGet(416) then		-- if terra was in active party
		createObj(17)			-- create terra npc ... but its pos is (0, 63)...
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			-- should move npc 17 down 1 step ... to whoever you exchange with
			objMove(objIndex, 2, 1)
		end}
		objSetVisible(17, true)
		sortObjects()
	end
	if eventFlagGet(417) then		-- if locke was in the active party
		createObj(18)
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			-- should move npc 18 down 1 step ... to whoever you exchange with
			objMove(objIndex, 2, 1)
		end}
		objSetVisible(18, true)
		sortObjects()
	end
	if eventFlagGet(422) then		-- if celes was in the active party
		createObj(19)
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objMove(objIndex, 2, 1)
		end}
		objSetVisible(19, true)
		sortObjects()
	end
	if eventFlagGet(420) then		-- if edgar was in the active party
		createObj(21)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objMove(objIndex, 2, 1)
		end}
		objSetVisible(21, true)
		sortObjects()
	end
	if eventFlagGet(421) then		-- if sabin was in the active party
		createObj(22)
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objMove(objIndex, 2, 1)
		end}
		objSetVisible(22, true)
		sortObjects()
	end
	if eventFlagGet(418) then		-- if cyan was in the active party
		createObj(20)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objMove(objIndex, 2, 1)
		end}
		objSetVisible(20, true)
		sortObjects()
	end
	if eventFlagGet(427) then		-- if gau was in the active party
		createObj(23)
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objMove(objIndex, 2, 1)
		end}
		objSetVisible(23, true)
		sortObjects()
	end
end

local _0cc645 = ||do
	eventFlagSet(753, true)	-- charAvail_locke
	eventFlagSet(754, true)	-- charAvail_cyan
	eventFlagSet(756, true)	-- charAvail_edgar
	eventFlagSet(757, true)	-- charAvail_sabin
	eventFlagSet(758, true)	-- charAvail_celes
	eventFlagSet(763, true)	-- charAvail_gau
	eventFlagSet(752, true)	-- charAvail_terra
	eventFlagSet(755, false)	-- charAvail_shadow
	eventFlagSet(759, false)	-- charAvail_strago
	eventFlagSet(760, false)	-- charAvail_relm
	eventFlagSet(761, false)	-- charAvail_setzer
	eventFlagSet(762, false)	-- charAvail_mog
	eventFlagSet(764, false)	-- charAvail_gogo
	eventFlagSet(765, false)	-- charAvail_umaro
	RestorePartyHP()
	openSelectPartyMenu(3, 0, true)
	partySetActive(1)
	_0acca4()
	eventFlagSet(1563, false)
	eventFlagSet(1576, true)
	setMap{mapIndex=22, dir=3, pos={0x14, 0x0a}, noFadeIn=true, async=true}
	createObj(0)
	createObj(1)
	createObj(6)
	createObj(4)
	createObj(5)
	createObj(2)
	createObj(11)
	sortObjects()
	partySetMap(1, 22)
	partySetMap(2, 22)
	partySetMap(3, 22)
	sortObjects()
	partySetActive(1)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 20, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(2)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(3)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(1)
	sortObjects()
	updateParty()
	objSetScript(0, ||do
		--_0cc8ab
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
		end}
		dialog("[TERRA]: Kefka…\nHe stuck that crown on me?", {async=true})
	end)
	objSetScript(1, ||do
		--_0cc8b3
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
		end}
		dialog("[LOCKE]: Bloody Empire!!\nWe are your worst enemy!", {async=true})
	end)
	objSetScript(4, ||do
		--_0cc8c3
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		dialog("[EDGAR]: Kefka…grr…\nWhat's he up to…?", {async=true})
	end)
	objSetScript(5, ||do
		--_0cc8cb
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 10, false)
		end}
		dialog("[SABIN]: Master Duncan's techniques mustn't fail me.", {async=true})
	end)
	objSetScript(2, ||do
		--_0cc8d3
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 10, false)
		end}
		dialog("[CYAN]: I will avenge the people of Doma!!", {async=true})
	end)
	objSetScript(11, ||do
		--_0cc8db
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 10, false)
		end}
		dialog("[GAU]: [GAU] hit hard!!!", {async=true})
	end)
	objSetScript(6, ||do
		--_0cc8bb
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		dialog("[CELES]: I'm free…\nThe Empire can't control me!", {async=true})
	end)
	fadeIn(4)
	waitForFade()
	fadeOutSong(128)
	dialog"BANON: They're coming!"
	playSong(26)
	eventFlagSet(460, true)	-- songOverride
	eventFlagSet(700, true)	-- continueMusicDuringBattle
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	setScreenLocked(true)
	sleep(2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
	end}
	sleep(1/2)
	createObj(16)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 39)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
	end}
	sleep(1/2)
	dialog"KEFKA: Oho!!\nIt's General [CELES], the traitor![CLEAR]How delightful! This'll be fun!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	playSound(205)
	for i=1,12 do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 30, false)
	end}
	end--for
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 26, false)
	end}
	createObj(25)
	createObj(26)
	createObj(27)
	createObj(28)
	createObj(29)
	createObj(30)
	createObj(31)
	createObj(32)
	createObj(33)
	createObj(34)
	createObj(35)
	createObj(36)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 39)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 40)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 41)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 42)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 43)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 44)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 45)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 46)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 47)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=34, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 48)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 49)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 50)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(25, true)
	objSetVisible(26, true)
	objSetVisible(27, true)
	objSetVisible(28, true)
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	objSetVisible(32, true)
	objSetVisible(33, true)
	objSetVisible(34, true)
	objSetVisible(35, true)
	objSetVisible(36, true)
	sortObjects()
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 6)
		sleep(4/15)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	dialog"KEFKA: Go!!\nGet those vile insects!"
	sleep(1)
	eventFlagSet(1554, true)
	eventFlagSet(306, true)	-- Narshe_KefkaBattle_Started
	eventFlagSet(1587, false)
	eventFlagSet(1565, true)	-- Narshe_KefkaBattle_Soldier1Alive
	eventFlagSet(1566, true)	-- Narshe_KefkaBattle_Soldier2Alive
	eventFlagSet(1567, true)	-- Narshe_KefkaBattle_Soldier3Alive
	eventFlagSet(1568, true)	-- Narshe_KefkaBattle_Soldier4Alive
	eventFlagSet(1569, true)	-- Narshe_KefkaBattle_Soldier5Alive
	eventFlagSet(1570, true)	-- Narshe_KefkaBattle_Soldier6Alive
	eventFlagSet(1571, true)	-- Narshe_KefkaBattle_Soldier7Alive
	eventFlagSet(1572, true)	-- Narshe_KefkaBattle_Soldier8Alive
	eventFlagSet(1573, true)	-- Narshe_KefkaBattle_Soldier9Alive
	eventFlagSet(1574, true)	-- Narshe_KefkaBattle_Soldier10Alive
	eventFlagSet(1575, true)	-- Narshe_KefkaBattle_Soldier11Alive
	eventFlagSet(1564, true)	-- Narshe_KefkaBattle_Soldier12Alive
	setMap{mapIndex=22, dir=3, pos={0x14, 0x0a}, noFadeIn=true, useStartEvent=true}
	setScreenLocked(false)
	partySetActive(1)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 20, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(2)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(3)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(1)
	sortObjects()
	updateParty()
	resetDefaultParty()
	eventFlagSet(462, true)	-- enablePartySwitching
	eventFlagSet(458, true)
	eventFlagSet(449, true)	-- disableSprintShoes
	objEnableCollisionEvent(25, true)
	objEnableCollisionEvent(26, true)
	objEnableCollisionEvent(27, true)
	objEnableCollisionEvent(28, true)
	objEnableCollisionEvent(29, true)
	objEnableCollisionEvent(30, true)
	objEnableCollisionEvent(31, true)
	objEnableCollisionEvent(32, true)
	objEnableCollisionEvent(33, true)
	objEnableCollisionEvent(34, true)
	objEnableCollisionEvent(35, true)
	objEnableCollisionEvent(36, true)
	fadeIn()
	waitForFade()
	setUserControl(true)
end

-- if you lose a battle
-- map22 only
local LostBattle=||do
	--_0cc8e7
	objIncHP(49, 1)
	objIncHP(50, 1)
	objIncHP(51, 1)
	objIncHP(52, 1)
	objStatusAnd(49, 0x0000)
	objStatusAnd(50, 0x0000)
	objStatusAnd(51, 0x0000)
	objStatusAnd(52, 0x0000)
	curPartySetPos(25, 5)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	restoreDefaultParty()
end

local RevealAll3PartiesAndSetToFirst = require 'ff6.event.narshe'!.RevealAll3PartiesAndSetToFirst

-- called from map22 only
local EnemyReachedBanon=||do
	--_0ccbaa
	fadeOutSong(128)
	sleep(1/2)
	fadeOut()
	waitForFade()
	curPartySetPos(21, 7)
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
	dialog"BANON: Couldn't hold out!?\nI have a bad feeling about this…"
	sleep(1/2)
	fadeOut(8)
	waitForFade()
	RevealAll3PartiesAndSetToFirst()
	GameOver()
end

-- map22 only
-- setup soldier npc 9 movement
local SetNPC9Path=||do
	--_0ccc3e
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 10 movement
local SetNPC10Path=||do
	--_0ccc9d
	objScript{objIndex=26, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objMove(objIndex, 0, 3)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 5)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 2)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 11 movement
local SetNPC11Path=||do
	--_0ccd07
	objScript{objIndex=27, cb=|objIndex|do
		sleep(12/15)
		objMove(objIndex, 1, 3)
		sleep(8/15)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 4)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 3)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 12 movement
local SetNPC12Path=||do
	--_0ccd72
	objScript{objIndex=28, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 1, 2)
		sleep(8/15)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 4)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 3)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 13 movement
local SetNPC13Path=||do
	--_0ccde0
	objScript{objIndex=29, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 4)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 3)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 5)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 14 movement
local SetNPC14Path=||do
	--_0cce49
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 4)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 3)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 0, 3)
		sleep(8/15)
		objMove(objIndex, 1, 3)
		sleep(8/15)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objMove(objIndex, 3, 3)
		sleep(8/15)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objMove(objIndex, 1, 3)
		sleep(8/15)
		objMove(objIndex, 0, 3)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 3, 6)
		sleep(8/15)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 3)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 15 movement
local SetNPC15Path=||do
	--_0ccec5
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		repeat
			objMove(objIndex, 1, 4)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objMove(objIndex, 3, 4)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
end

-- map22 only
-- setup soldier npc 16 movement
local SetNPC16Path=||do
	--_0cced5
	objScript{objIndex=32, cb=|objIndex|do
		sleep(240/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 5)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 4)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 5)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 17 movement
local SetNPC17Path=||do
	--_0ccf36
	objScript{objIndex=33, cb=|objIndex|do
		sleep(240/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 5)
		sleep(12/15)
		objMove(objIndex, 3, 3)
		sleep(12/15)
		objMove(objIndex, 0, 2)
		sleep(12/15)
		objMove(objIndex, 3, 2)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 18 movement
local SetNPC18Path=||do
	--_0ccf94
	objScript{objIndex=34, cb=|objIndex|do
		sleep(240/15)
		objMove(objIndex, 1, 2)
		sleep(12/15)
		objMove(objIndex, 0, 3)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 4)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 3)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 19 movement
local SetNPC19Path=||do
	--_0ccfff
	objScript{objIndex=35, cb=|objIndex|do
		sleep(240/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 2)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 4)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 3)
		EnemyReachedBanon()
	end}
end

-- map22 only
-- setup soldier npc 20 movement
local SetNPC20Path=||do
	--_0cd070
	objScript{objIndex=36, cb=|objIndex|do
		sleep(240/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 4)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 3)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 0, 3)
		sleep(12/15)
		objMove(objIndex, 1, 3)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 2)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		sleep(12/15)
		objMove(objIndex, 2, 1)
		sleep(12/15)
		objMove(objIndex, 2, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 2)
		sleep(12/15)
		objMove(objIndex, 1, 3)
		sleep(12/15)
		objMove(objIndex, 2, 2)
		sleep(12/15)
		objMove(objIndex, 3, 3)
		sleep(12/15)
		objMove(objIndex, 0, 2)
		sleep(12/15)
		objMove(objIndex, 1, 3)
		sleep(12/15)
		objMove(objIndex, 0, 3)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 0, 1)
		sleep(12/15)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		EnemyReachedBanon()
	end}
end

local NarsheKefkaBattleRevealNPCsForParty = require 'ff6.event.narshe'!.NarsheKefkaBattleRevealNPCsForParty

-- kefka
map.npc[0]=||do
	eventFlagSet(700, false)	-- continueMusicDuringBattle
	eventBattle{eventBattleOptionsIndex=57, background=63}
	if not battleFlagGet(64) then
		LostBattle()
		eventFlagSet(700, true)	-- continueMusicDuringBattle
		return
	end
	--_0cbcb1
	fadeOutSong(8)
	fadeIn()
	waitForFade()
	dialog"KEFKA: Aack!!\nI won't forget this!"
	for i=1,6 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	playSound(45)
	objSetVisible(16, false)
	sleep(1/2)
	playSound(45)
	objSetVisible(25, false)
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
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(6/4)
	playSong(0)
	dialog"[EDGAR]: Where's the Esper?\n[LOCKE]: Is it okay?"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	fadeOut(4)
	waitForFade()
	createObj(0)
	sortObjects()
	partySetActive(1)
	sortObjects()
	_0acb25()
	charSetParty(0, 1)
	charSetParty(1, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	charSetParty(6, 0)
	sortObjects()
	updateParty()
	RestoreParty()
	eventFlagSet(462, false)	-- enablePartySwitching
	eventFlagSet(458, false)
	eventFlagSet(449, false)	-- disableSprintShoes
	setMap{mapIndex=23, dir=0, pos={0x19, 0x19}, noFadeIn=true, async=true}
	objSetVisible(49, true)
	setScreenLocked(true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 16)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 13)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 15)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 15)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 11, 14)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 12, 13)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 6, 14)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objSetVisible(0, true)
	objSetVisible(1, true)
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(11, true)
	objSetVisible(6, true)
	fadeInSong(57, 32, true)
	fadeIn(2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	sleep(2)
	dialog"[EDGAR]: That was a close call![CLEAR][CYAN]: Can it still be alive?\n[SABIN]: Impossible…right?!"
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
		sleep(6/15)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[LOCKE]: [TERRA]!!\nWhat is it!?"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(6/4)
	playSound(103)
	_0c9ad5()
	sleep(1/2)
	playSound(245)
	flashScreenColor(224)
	objScript{objIndex=1, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 4)
		sleep(1/15)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 2)
	end}
	objWaitFor(1)
	playSound(103)
	_0c9ad5()
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=2, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	fadeOutSong(64)
	dialog"[TERRA]: Nooo!!"
	sleep(1)
	playSong(0)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	shakeScreen(242)
	playSound(245)
	flashScreenColor(224)
	objScript{objIndex=5, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 23, false)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 25, false)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 3, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 3, 4)
		sleep(1/15)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
	end}
	shakeScreen(242)
	playSound(25)
	flashScreenColor(224)
	sleep(6/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	playSound(103)
	_0c9ad5()
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	playSound(103)
	_0c9ad5()
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	playSound(103)
	_0c9ad5()
	sleep(1)
	dialog"[SABIN]: [TERRA] 'n the Esper…\n[EDGAR]: There's…some kinda reaction!"
	setScreenLocked(false)
	playSong(33)
	eventFlagSet(460, true)	-- songOverride
	sleep(1)
	playSound(103)
	_0c9ad5()
	sleep(1)
	eventBattle{eventBattleOptionsIndex=78, background=63, noSound=true, noBlur=true}
	eventFlagSet(460, false)	-- songOverride
	fadeOutSong(160)
	sleep(1/2)
	objSetVisible(0, false)
	sortObjects()
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	changeMapPalette(14, 8)
	fadeIn()
	waitForFade()
	for i=1,10 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
	end
	playSong(0)
	objSetSolid(17, false)
	playSound(185)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 7)
	end}
	objWaitFor(17)
	sleep(6/4)
	objSetSolid(17, true)
	changeMapPalette(14, 6)
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
	sleep(12/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 2)
	end}
	objSetVisible(18, false)
	sortObjects()
	sleep(2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 4, 17)
	end}
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(4/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
	end}
	fadeOut()
	waitForFade()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	sleep(2)
	eventFlagSet(70, true)			-- Narshe_afterKefkaBattle
	eventFlagSet(313, true)			-- Narshe_afterKefkaBattle2

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Summoner'

	eventFlagSet(1554, false)
	eventFlagSet(1565, false)		-- Narshe_KefkaBattle_Soldier1Alive
	eventFlagSet(1566, false)		-- Narshe_KefkaBattle_Soldier2Alive
	eventFlagSet(1567, false)		-- Narshe_KefkaBattle_Soldier3Alive
	eventFlagSet(1568, false)		-- Narshe_KefkaBattle_Soldier4Alive
	eventFlagSet(1569, false)		-- Narshe_KefkaBattle_Soldier5Alive
	eventFlagSet(1570, false)		-- Narshe_KefkaBattle_Soldier6Alive
	eventFlagSet(1571, false)		-- Narshe_KefkaBattle_Soldier7Alive
	eventFlagSet(1572, false)		-- Narshe_KefkaBattle_Soldier8Alive
	eventFlagSet(1573, false)		-- Narshe_KefkaBattle_Soldier9Alive
	eventFlagSet(1574, false)		-- Narshe_KefkaBattle_Soldier10Alive
	eventFlagSet(1575, false)		-- Narshe_KefkaBattle_Soldier11Alive
	eventFlagSet(1564, false)		-- Narshe_KefkaBattle_Soldier12Alive
	eventFlagSet(1576, false)
	eventFlagSet(1542, false)
	eventFlagSet(1672, false)
	eventFlagSet(460, true)	-- songOverride
	playSong(57)
	setMap{mapIndex=0, dir=0, pos={0x54, 0x22}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleSetGfx"morphed_terra"
		vehicleMove(41, 88)
		vehicleMove(12, 48)
		vehicleMove(76, 32)
		vehicleMove(44, 16)
		vehicleMove(36, 16)
		vehicleMove(52, 16)
		vehicleMove(84, 16)
		vehicleMove(73, 36)
		vehicleMove(64, 160)
		vehicleMove(36, 48)
		vehicleMove(52, 64)
		vehicleMove(84, 48)
		vehicleMove(73, 96)
		vehicleMove(64, 128)
		fadeOut()
		sleep(6/60)
	end}
	setMap{mapIndex=30, zUpper=true, dir=3, pos={0x3d, 0x1d}, noFadeIn=true, useStartEvent=true}
	fadeOutSong(8)
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(700, false)	-- continueMusicDuringBattle
	setScreenLocked(false)
	createObj(0)
	createObj(1)
	createObj(4)
	createObj(5)
	createObj(2)
	createObj(11)
	createObj(6)
	charSetParty(1, 1)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(1, 255, 255, 255)
	objSetVisible(1, true)
	sortObjects()
	charSetParty(4, 0)
	charSetParty(6, 0)
	charSetParty(0, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	sortObjects()
	deleteObj(0)
	objSetVisible(0, false)
	sortObjects()
	objUnequipAll(0)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 31)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 37)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 63, 36)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 63, 37)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 61, 36)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(11, true)
	objSetVisible(6, true)
	sortObjects()
	RestoreParty()
	sleep(10/4)
	fadeInSong(5, 32, true)
	fadeIn(2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
	end}
	waitForFade()
	sleep(1/2)
	dialog"[LOCKE]: Unhh…\n[CELES]: You're awake?"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: …\nWhere's [TERRA]?!"
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1)
	dialog"[CELES]: She changed into a…something, and…took off.\nShe looked like."
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[CELES]: She looked like.\nan Esper…"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	playSound(44)
	setMapLayer{layer=1, x=66, y=33, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[EDGAR]: [LOCKE]!\nYou okay?"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Something happened to [TERRA]… There seems to be some connection between Espers and her…[CLEAR]Anyway, we need to find her.\nWitnesses saw her screaming across the sky to the west."
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objSetSolid(6, false)
	objSetSolid(4, false)
	objScript{objIndex=6, cb=|objIndex|do
		sleep(2/15)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[LOCKE]: Let's go!\nI promised her I'd…"
	sleep(1/2)
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	objSetSolid(6, true)
	objSetSolid(4, true)
	sleep(1/2)
	dialog"[CELES]: [LOCKE]…[CLEAR][EDGAR]: Think, people!\nThe Empire still wants that Esper.[CLEAR][SABIN]: Banon needs our help, too…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	dialog"[CYAN]: A former Imperial soldier…[CLEAR]But we've no choice.\nWe must help her!"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/4)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog"[EDGAR]: Let's split up.\nThose who aren't searching for [TERRA] will stay and guard Narshe.[CLEAR]Figaro Castle can shuttle us to the western province.\nThen we'll make for Kohlingen or Jidoor."
	eventFlagSet(753, true)	-- charAvail_locke
	eventFlagSet(754, true)	-- charAvail_cyan
	eventFlagSet(756, true)	-- charAvail_edgar
	eventFlagSet(757, true)	-- charAvail_sabin
	eventFlagSet(758, true)	-- charAvail_celes
	eventFlagSet(763, true)	-- charAvail_gau
	eventFlagSet(752, false)	-- charAvail_terra
	eventFlagSet(755, false)	-- charAvail_shadow
	eventFlagSet(759, false)	-- charAvail_strago
	eventFlagSet(760, false)	-- charAvail_relm
	eventFlagSet(761, false)	-- charAvail_setzer
	eventFlagSet(762, false)	-- charAvail_mog
	eventFlagSet(764, false)	-- charAvail_gogo
	eventFlagSet(765, false)	-- charAvail_umaro
	fadeOut()
	waitForFade()
	objSetVisible(1, false)
	objSetVisible(6, false)
	objSetVisible(2, false)
	objSetVisible(4, false)
	objSetVisible(5, false)
	objSetVisible(11, false)
	sortObjects()
	NarsheKefkaBattleRevealNPCsForParty()
	eventFlagSet(1538, true)
	createObj(27)
	createObj(28)
	createObj(16)
	objSetVisible(27, true)
	objSetVisible(28, true)
	objSetVisible(16, true)
	sortObjects()
	eventFlagSet(267, true)	-- WoBFigaroCastleIsEast
	eventFlagSet(797, false)
	eventFlagSet(72, true)	-- FigaroCastle_gotEdgar
	eventFlagSet(460, false)	-- songOverride
	setParentMap{mapIndex=0, dir=0, pos={84, 33}}
	setUserControl(true)
end

-- locke
map.npc[2]=||do
	_0cc35b()	-- remove solid from all party-mirror npcs
	_0cc379()
	objSetVisible(49, false)
	sortObjects()
	createObj(1)
	charSetParty(1, 1)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(1, 255, 255, 255)
	objSetVisible(1, true)
	sortObjects()
	charSetParty(4, 0)
	charSetParty(6, 0)
	charSetParty(0, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	sortObjects()
	objSetVisible(18, false)
	sortObjects()
	_0cc36a()	-- set solid to all party-mirror npcs
	setUserControl(true)
end

-- edgar
map.npc[5]=||do
	_0cc35b()	-- remove solid from all party-mirror npcs
	_0cc379()
	objSetVisible(49, false)
	sortObjects()
	createObj(4)
	charSetParty(4, 1)
	sortObjects()
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(4, 255, 255, 255)
	objSetVisible(4, true)
	sortObjects()
	charSetParty(0, 0)
	charSetParty(6, 0)
	charSetParty(1, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	sortObjects()
	objSetVisible(21, false)
	sortObjects()
	_0cc36a()	-- set solid to all party-mirror npcs
	setUserControl(true)
end

-- sabin
map.npc[6]=||do
	_0cc35b()	-- remove solid from all party-mirror npcs
	_0cc379()
	objSetVisible(49, false)
	sortObjects()
	createObj(5)
	charSetParty(5, 1)
	sortObjects()
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(5, 255, 255, 255)
	objSetVisible(5, true)
	sortObjects()
	charSetParty(0, 0)
	charSetParty(6, 0)
	charSetParty(1, 0)
	charSetParty(4, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	sortObjects()
	objSetVisible(22, false)
	sortObjects()
	_0cc36a()	-- set solid to all party-mirror npcs
	setUserControl(true)
end

-- cyan
map.npc[4]=||do
	_0cc35b()	-- remove solid from all party-mirror npcs
	_0cc379()
	objSetVisible(49, false)
	sortObjects()
	createObj(2)
	charSetParty(2, 1)
	sortObjects()
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(2, 255, 255, 255)
	objSetVisible(2, true)
	sortObjects()
	charSetParty(0, 0)
	charSetParty(6, 0)
	charSetParty(1, 0)
	charSetParty(5, 0)
	charSetParty(4, 0)
	charSetParty(11, 0)
	sortObjects()
	objSetVisible(20, false)
	sortObjects()
	_0cc36a()	-- set solid to all party-mirror npcs
	setUserControl(true)
end

-- celes
map.npc[3]=||do
	_0cc35b()	-- remove solid from all party-mirror npcs
	_0cc379()
	objSetVisible(49, false)
	sortObjects()
	createObj(6)
	charSetParty(6, 1)
	sortObjects()
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(6, 255, 255, 255)
	objSetVisible(6, true)
	sortObjects()
	charSetParty(0, 0)
	charSetParty(4, 0)
	charSetParty(1, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	sortObjects()
	objSetVisible(19, false)
	sortObjects()
	_0cc36a()	-- set solid to all party-mirror npcs
	setUserControl(true)
end

-- gau
map.npc[7]=||do
	_0cc35b()	-- remove solid from all party-mirror npcs
	_0cc379()
	objSetVisible(49, false)
	sortObjects()
	createObj(11)
	charSetParty(11, 1)
	sortObjects()
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(11, 255, 255, 255)
	objSetVisible(11, true)
	sortObjects()
	charSetParty(0, 0)
	charSetParty(6, 0)
	charSetParty(1, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(4, 0)
	sortObjects()
	objSetVisible(23, false)
	sortObjects()
	_0cc36a()	-- set solid to all party-mirror npcs
	setUserControl(true)
end

-- terra
map.npc[1]=||do
	_0cc35b()	-- remove solid from all party-mirror npcs
	_0cc379()
	objSetVisible(49, false)
	sortObjects()
	createObj(0)
	charSetParty(0, 1)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(0, 255, 255, 255)
	objSetVisible(0, true)
	sortObjects()
	charSetParty(4, 0)
	charSetParty(6, 0)
	charSetParty(1, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	sortObjects()
	objSetVisible(17, false)
	sortObjects()
	_0cc36a()	-- set solid to all party-mirror npcs
	setUserControl(true)
end
map.touch[0]=||do
	if eventFlagGet(306) then return end	-- Narshe_KefkaBattle_Started
	if eventFlagGet(437) then return end	-- clearWhenPartySteps
	playSound(209)
	flashScreenColor(128)
	objSetVisible(49, false)
	sortObjects()
	createObj(18)
	createObj(19)
	createObj(20)
	createObj(21)
	createObj(22)
	createObj(23)
	objSetVisible(18, true)
	objSetVisible(19, true)
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(17, false)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 18, 11)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 19, 11)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 20, 11)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 21, 11)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 22, 11)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 11)
		objSetDir(objIndex, 2)
	end}
	createObj(0)
	charSetParty(0, 1)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	partySetChars(0, 255, 255, 255)
	objSetVisible(0, true)
	sortObjects()
	charSetParty(4, 0)
	charSetParty(6, 0)
	charSetParty(1, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	sortObjects()
	eventFlagSet(437, true)	-- clearWhenPartySteps
	eventFlagSet(447, true)	-- partyIsOnASavePoint
	setUserControl(true)
end

-- banon #1
map.npc[8]=||do
	dialog"BANON: Prepared?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true}
			objSetVisible(49, false)
			sortObjects()
			createObj(16)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetPos(objIndex, 16, 7)
				objSetSpeed(objIndex, 2)
			end}
			objSetVisible(16, true)
			sortObjects()
			fadeIn()
			waitForFade()
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 8)
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 32, false)
				sleep(3/15)
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			dialog"Save the Esper from Kefka!\nNeed some info?\n[PROMPT] Yes\n[PROMPT] No"
			return callForDialogResult(
				||do
					dialog"You'll fight in 3 groups.\nUse the Y Button to switch between them.[CLEAR]Defeat Kefka before his men reach Banon. Otherwise, you lose!"
					return _0cc645()
				end,
				assert(_0cc645)
			)
		end,
		assert(Return)
	)
	-- but callForDialogResult should be gotoForDialogResult...
	--setUserControl(true)
end

-- banon #2
map.npc[21]=||do
	dialog("BANON: We're history if they reach me!\nGood luck!", {async=true})
end

-- npc 9-20 are soldiers

--[[
consolidated function
objIndex 25-36
SetNPCPath 9-20
eventFlagIndex 318-328 (excluding one...)
pos = {x, y} = init pos
npcFlagIndex 1565-1575, 1564, 	(really this is indexed relative to eventFlag, but it's in the npcFlag set, more reason I should separate the two)
--]]
--[[
local EnemyBattle=|args|do
	local objIndex = args!.objIndex
	eventBattle{eventBattleOptionsIndex=22, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	-- if we haven't defeated this soldier yet?
	elseif not eventFlagGet(args.eventFlagIndex) then	-- 318-328
		-- show dead soldier animation
		objScript{objIndex=objIndex, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		-- fade-in from battle & pause
		fadeIn()
		waitForFade()
		sleep(1/2)
		-- reset position?
		objScript{objIndex=objIndex, block=true, cb=|objIndex|do
			objSetPos(objIndex, table.unpack(args.pos))	-- reset position to npc start pos
			objSetDir(objIndex, 0)		-- reset dir to npc start dir
		end}
		-- re-run the soldier movement
		args.setpath()
		-- but flag this soldier as defeated
		eventFlagSet(args.eventFlagIndex, true)		-- 318-328
		restoreDefaultParty()
	else
		objScript{objIndex=objIndex, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(objIndex, false)
		sortObjects()
		eventFlagSet(args!.npcFlagIndex, false)	-- 1565-1575, 1564
		restoreDefaultParty()
	end
end
--]]

map.npc[9]=||do
	eventBattle{eventBattleOptionsIndex=22, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	-- if we haven't defeated this soldier yet?
	elseif not eventFlagGet(318) then	-- Narshe_KefkaBattle_Soldier1
		--_0cc919
		-- show dead soldier animation
		objScript{objIndex=25, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		-- fade-in from battle & pause
		fadeIn()
		waitForFade()
		sleep(1/2)
		-- reset position?
		objScript{objIndex=25, block=true, cb=|objIndex|do
			objSetPos(objIndex, 18, 33)	-- reset position to npc start pos
			objSetDir(objIndex, 0)		-- reset dir to npc start dir
		end}
		-- re-run the soldier movement??
		SetNPC9Path()
		-- but flag this soldier as defeated?
		eventFlagSet(318, true)	-- Narshe_KefkaBattle_Soldier1
		restoreDefaultParty()
	else
		--_0cc935
		objScript{objIndex=25, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(25, false)
		sortObjects()
		eventFlagSet(1565, false)
		restoreDefaultParty()
	end
end

map.npc[10]=||do
	eventBattle{eventBattleOptionsIndex=22, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	elseif not eventFlagGet(319) then
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetPos(objIndex, 19, 33)
			objSetDir(objIndex, 0)
		end}
		SetNPC10Path()
		eventFlagSet(319, true)
		restoreDefaultParty()
	else
		--_0cc96c
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(26, false)
		sortObjects()
		eventFlagSet(1566, false)
		restoreDefaultParty()
	end
end

map.npc[11]=||do
	eventBattle{eventBattleOptionsIndex=22, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0cc987
	elseif not eventFlagGet(320) then
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objSetPos(objIndex, 20, 33)
			objSetDir(objIndex, 0)
		end}
		SetNPC11Path()
		eventFlagSet(320, true)
		restoreDefaultParty()
	else
		--_0cc9a3
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(27, false)
		sortObjects()
		eventFlagSet(1567, false)
		restoreDefaultParty()
	end
end

map.npc[12]=||do
	eventBattle{eventBattleOptionsIndex=22, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	elseif not eventFlagGet(321) then
		--_0cc9be
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetPos(objIndex, 21, 33)
			objSetDir(objIndex, 0)
		end}
		SetNPC12Path()
		eventFlagSet(321, true)
		restoreDefaultParty()
	else
		--_0cc9da
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(28, false)
		sortObjects()
		eventFlagSet(1568, false)
		restoreDefaultParty()
	end
end

map.npc[13]=||do
	eventBattle{eventBattleOptionsIndex=22, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0cc9f5
	elseif not eventFlagGet(322) then
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objSetPos(objIndex, 22, 33)
			objSetDir(objIndex, 0)
		end}
		SetNPC13Path()
		eventFlagSet(322, true)
		restoreDefaultParty()
	else
		--_0cca11
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(29, false)
		sortObjects()
		eventFlagSet(1569, false)
		restoreDefaultParty()
	end
end

map.npc[14]=||do
	eventBattle{eventBattleOptionsIndex=22, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0cca2c
	elseif not eventFlagGet(323) then
		objScript{objIndex=30, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=30, block=true, cb=|objIndex|do
			objSetPos(objIndex, 23, 33)
			objSetDir(objIndex, 0)
		end}
		SetNPC14Path()
		eventFlagSet(323, true)
		restoreDefaultParty()
	else
		--_0cca48
		objScript{objIndex=30, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(30, false)
		sortObjects()
		eventFlagSet(1570, false)
		restoreDefaultParty()
	end
end

map.npc[15]=||do
	eventBattle{eventBattleOptionsIndex=24, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	else
		--_0cca63
		fadeIn()
		waitForFade()
		sleep(1/2)
		playSound(45)
		objSetVisible(31, false)
		sortObjects()
		eventFlagSet(1571, false)
		restoreDefaultParty()
	end
end

map.npc[16]=||do
	eventBattle{eventBattleOptionsIndex=23, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0cca7c
	elseif not eventFlagGet(324) then
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objSetPos(objIndex, 19, 34)
			objSetDir(objIndex, 0)
		end}
		SetNPC16Path()
		eventFlagSet(324, true)
		restoreDefaultParty()
	else
		--_0cca98
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(32, false)
		sortObjects()
		eventFlagSet(1572, false)
		restoreDefaultParty()
	end
end

map.npc[17]=||do
	eventBattle{eventBattleOptionsIndex=23, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0ccab3
	elseif not eventFlagGet(325) then
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetPos(objIndex, 20, 34)
			objSetDir(objIndex, 0)
		end}
		SetNPC17Path()
		eventFlagSet(325, true)
		restoreDefaultParty()
	else
		--_0ccacf
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(33, false)
		sortObjects()
		eventFlagSet(1573, false)
		restoreDefaultParty()
	end
end

map.npc[18]=||do
	eventBattle{eventBattleOptionsIndex=23, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0ccaea
	elseif not eventFlagGet(326) then
		objScript{objIndex=34, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=34, block=true, cb=|objIndex|do
			objSetPos(objIndex, 21, 34)
			objSetDir(objIndex, 0)
		end}
		SetNPC18Path()
		eventFlagSet(326, true)
		restoreDefaultParty()
	else
		--_0ccb06
		objScript{objIndex=34, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(34, false)
		sortObjects()
		eventFlagSet(1574, false)
		restoreDefaultParty()
	end
end

map.npc[19]=||do
	eventBattle{eventBattleOptionsIndex=23, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0ccb21
	elseif not eventFlagGet(327) then
		objScript{objIndex=35, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=35, block=true, cb=|objIndex|do
			objSetPos(objIndex, 22, 34)
			objSetDir(objIndex, 0)
		end}
		SetNPC19Path()
		eventFlagSet(327, true)
		restoreDefaultParty()
	else
		--_0ccb3d
		objScript{objIndex=35, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(35, false)
		sortObjects()
		eventFlagSet(1575, false)
		restoreDefaultParty()
	end
end

map.npc[20]=||do
	eventBattle{eventBattleOptionsIndex=23, background=63, onTouch=true}
	if not battleFlagGet(64) then
		LostBattle()
	--_0ccb58
	elseif not eventFlagGet(328) then
		objScript{objIndex=36, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objScript{objIndex=36, block=true, cb=|objIndex|do
			objSetPos(objIndex, 23, 34)
			objSetDir(objIndex, 0)
		end}
		SetNPC20Path()
		eventFlagSet(328, true)
		restoreDefaultParty()
	else
		--_0ccb74
		objScript{objIndex=36, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		waitForFade()
		sleep(1/2)
		objSetVisible(36, false)
		sortObjects()
		eventFlagSet(1564, false)
		restoreDefaultParty()
	end
end

map.start=||do
	if not eventFlagGet(306) then return end	-- Narshe_KefkaBattle_Started
	if eventFlagGet(313) then return end		-- Narshe_afterKefkaBattle2
	if eventFlagGet(438) then return end
	-- setup movement for soldier npcs 9-20
	SetNPC9Path()
	SetNPC10Path()
	SetNPC11Path()
	SetNPC12Path()
	SetNPC13Path()
	SetNPC14Path()
	SetNPC15Path()
	SetNPC16Path()
	SetNPC17Path()
	SetNPC18Path()
	SetNPC19Path()
	SetNPC20Path()
end

return map
