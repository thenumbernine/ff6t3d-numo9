local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
---------------- Generic ----------------

--_0a5eb3
M.Return=||do end

--_a5eb4
-- not sure how this differs from a typical 'return'...
M.ReturnWorld=||do
	endScript()
end

-- called by map71_npc1 (cave to South Figaro) & map101_npc1 (Mt. Kolts)
M._0a8482=||do
	dialog"Scum!\nYou're Returners!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(6/15)
		objSetVehicle(objIndex, 2, true)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 2, 7)
	end}
	setUserControl(true)
end

--[[
(I think...)
count the # of members in your party
sets 419 if you have 4
sets 418 if you have 3
sets 417 if you have 2
sets 416 if you have 1

called by blackjack, map6, map55, etc...
--]]
--_0ac5c1
M.CountParty=||do
	eventFlagSet(292, false)
	eventFlagSet(293, false)
	eventFlagSet(294, false)

	setCharSwitchFlags(0xde)
	for flag=416,429 do
		if eventFlagGet(flag) then
			--_0ac680
			if not eventFlagGet(292) then
				-- bit0 0 -> 1
				eventFlagSet(292, true)
			else
				-- wait if 292 is set then shouldn't we clear it here?
				if not eventFlagGet(293) and not eventFlagGet(294) then
					eventFlagSet(294, true)
				elseif not eventFlagGet(293) and eventFlagGet(294) then
					eventFlagSet(293, true)
					eventFlagSet(294, false)
				elseif eventFlagGet(293) and not eventFlagGet(294) then
					eventFlagSet(294, true)
				end
			end
			-- it seems like the progression of 294:293:292 in binary is ...
			-- 000 -> 001 -> 101 -> 011 -> 111 -> ... done?
			-- maybe 292 is the non-empty flag
			-- and 293 is msb, 294 is lsb to one minus the count?
		end
	end

	eventFlagSet(419, false)
	eventFlagSet(418, false)
	eventFlagSet(417, false)
	eventFlagSet(416, false)

	if eventFlagGet(293) and eventFlagGet(294) then
		-- party count == 4
		eventFlagSet(419, true)
	elseif eventFlagGet(293) and not eventFlagGet(294) then
		-- party count == 3
		eventFlagSet(418, true)
	elseif not eventFlagGet(293) and eventFlagGet(294) then
		-- party count == 2
		eventFlagSet(417, true)
	else
		-- party count == 1
		eventFlagSet(416, true)
	end
end

-- also called by lots
-- (wonder why it is out of order...)
--_0ac770
M.SetPartyToLeader=||do
	charSwitch{
		{0, ||partySetChars(0)},
		{1, ||partySetChars(1)},
		{4, ||partySetChars(4)},
		{6, ||partySetChars(6)},
		{5, ||partySetChars(5)},
		{2, ||partySetChars(2)},
		{3, ||partySetChars(3)},
		{7, ||partySetChars(7)},
		{8, ||partySetChars(8)},
		{9, ||partySetChars(9)},
		{10, ||partySetChars(10)},
		{11, ||partySetChars(11)},
		{12, ||partySetChars(12)},
		{13, ||partySetChars(13)},
	}
end

--[[
sets the for-chracacter-flags 416-419
based on the party-direction flags 432-435

This means a subsequent charSwitch() indexes imply...
	0 = up
	1 = right
	2 = down
	3 = left
...instead of the typcial TERRA->UMARO
--]]
--_0aca64:
M.SetCharFlagForDir=||do
	for i=0,3 do
		eventFlagSet(eventFlagIndex.charSwitchFlags+i, eventFlagGet(eventFlagIndex.partyDir+i))
	end
end

-- only called by map218 and SetPartyForCharFlag (but it is called by lots)
--_0ac766:
M.UpdateAndShowParty=||do
	updateParty()
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
end

-- set party to the character whose flag is set
-- I guess this is proof charSwitch is just one and not all
--_0ac6ac:
M.SetPartyForCharFlag=||do
	setCharSwitchFlags(0xde)
	for i=0,13 do
		if eventFlagGet(eventFlagIndex.charSwitchFlags + i) then
			M.UpdateAndShowParty()
			partySetChars(i)
			return
		end
	end
end

-- called by map58, map209, etc...
--_0ac7fe
M._0ac7fe=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

--_0aca8d
M.MoveToFaceUpAtNPC=||do
	M.SetCharFlagForDir()
	charSwitch{
		{2, ||do	-- facing down
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		{1, ||do	-- facing right
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		{3, ||do	-- facing left
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
		end},
	}
end

--_0acab3
M.MoveToFaceDownAtNPC=||do
	M.SetCharFlagForDir()
	charSwitch{
		{0, ||do	-- facing up
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
		end},
		{1, ||do	-- facing right
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
		end},
		{3, ||do	-- facing left
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
		end},
	}
end

--_0acad9
M.MoveToFaceRightAtNPC=||do
	M.SetCharFlagForDir()
	charSwitch{
		{2, ||do	-- facing down
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 1)
			end}
		end},
		{0, ||do	-- facing up
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 1)
			end}
		end},
		{3, ||do	-- facing up
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 1)
			end}
		end},
	}
end

-- called from map226 (Zozo Ramuh's Room), map219 (Esper World), map317 (Cyan's Dream: 3 Stooges)
--_0acaff
M.MoveToFaceLeftAtNPC=||do
	M.SetCharFlagForDir()
	charSwitch{
		{2, ||do	-- facing down
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 3)
			end}
		end},
		{0, ||do	-- facing up
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
		end},
		{1, ||do	-- facing right
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
		end},
	}
end

-- charSwitch stops at the first callback
-- wait what is the order that charSwitch checks? in arg order...
-- so this will remove the first entity it comes across (but not all?)
-- RemoveLeader ?  RemoveFirstPartyMemberWeFind?
--_0acb25
M._0acb25=||do
	M.CountParty()
	if not eventFlagGet(419) then return end
	setCharSwitchFlags(0xde)
	charSwitch{
		{0, ||charSetParty(0, 0)},
		{1, ||charSetParty(1, 0)},
		{4, ||charSetParty(4, 0)},
		{6, ||charSetParty(6, 0)},
		{5, ||charSetParty(5, 0)},
		{2, ||charSetParty(2, 0)},
		{3, ||charSetParty(3, 0)},
		{7, ||charSetParty(7, 0)},
		{8, ||charSetParty(8, 0)},
		{9, ||charSetParty(9, 0)},
		{10, ||charSetParty(10, 0)},
		{11, ||charSetParty(11, 0)},
		{12, ||charSetParty(12, 0)},
		{13, ||charSetParty(13, 0)},
	}
end

--_0acb95:
M.PartyHideAllExceptLeaderAndGiveUserControl=||do
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	updateParty()
	setUserControl(true)
end

--[[
pick 1 party, reset stats, then delete all inactive party members
called from:
 _0cc1b5 (map22, map30)
 AirshipLiftOffPromptFloatingContinent (map6, map11, FloatingIslandCinematic=map3_touch1 ...)
 ChangePartyPrompt
--]]
M._0acb9f=||do
	M.RestorePartyHP()
	openSelectPartyMenu(1, 0, true)
	partySetActive(1)
	M._0acca4()
	setUserControl(true)
end

--_0acbaf
M.RestorePartyHP=||do
	for i=0,15 do
		deleteObj(i)
	end

	setCharSwitchFlags(0xe1)

	-- 0-13 with 10 moved to last
	for _,i in ipairs{0,1,2,3,4,5,6,7,8,9,11,12,13,10} do
		if eventFlagGet(416+i) then
			createObj(i)
			objStatusAnd(i, 0x4008)
			objIncHP(i, math.huge)
		end
	end

	sortObjects()
end

-- delete all inactive party members
M._0acca4=||do
	setCharSwitchFlags(0xe3)

	-- 0-13 with 10 moved to last
	for _,i in ipairs{0,1,2,3,4,5,6,7,8,9,11,12,13,10} do
		if not eventFlagGet(416+i) then
			deleteObj(i)
		end
	end

	sortObjects()
end

--_0acd31
M.InnNoDream=||do
	M.InnFadeOut()
	playSong(184)
	M.InnFadeIn()
end

local InnDream1 = require 'ff6.event.shadows-dreams'!.InnDream1

--_0acd3c
M.InnNormal=||do
	M.InnFadeOut()
	setCharSwitchFlags(0xde)
	if eventFlagGet(419) and math.random() < .5 then
		InnDream1()
		objSetVisible(49, true)
		objSetVisible(50, true)
		objSetVisible(51, true)
		objSetVisible(52, true)
	end
	--_0acd57
	playSong(184)
	waitForSPC(3)
end

--_0acf67
M.InnFadeOut=||do
	fadeOutSong(96)
	M.SetPartyForCharFlag()
	M.PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	sleep(1)
	M._0acfbd()
	eventFlagSet(460, true)
end

--_0acf96
M.InnFadeIn=||do
	eventFlagSet(460, false)
	M._0acf98()
end

-- called from map76_npc3 & InnFadeIn
M._0acf98=||do
	waitForSPC(3)
	fadeInPrevSong(32)
	fadeIn(8)
	sleep(2)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 7)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 4)
	end}
	sleep(1)
	M.PartySetSolid()
	M.PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
end

-- "RestorePartyAndClearMagitek" ?
M._0acfbd=||do
	objStatusAnd(49, 0x4008)
	objStatusAnd(50, 0x4008)
	objStatusAnd(51, 0x4008)
	objStatusAnd(52, 0x4008)
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objIncMP(49, math.huge)
	objIncMP(50, math.huge)
	objIncMP(51, math.huge)
	objIncMP(52, math.huge)
end

-- "RevivePartyWith1HPAndClearMagitek" ?
M._0acfe6=||do
	objStatusAnd(49, 0x4008)
	objStatusAnd(50, 0x4008)
	objStatusAnd(51, 0x4008)
	objStatusAnd(52, 0x4008)
	objIncHP(49, 1)
	objIncHP(50, 1)
	objIncHP(51, 1)
	objIncHP(52, 1)
	objIncMP(49, 1)
	objIncMP(50, 1)
	objIncMP(51, 1)
	objIncMP(52, 1)
end

-- fade background before introducing character and adding them to the party
-- called by map23, map57, map115, map209, etc
M._0ad00f=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
end

-- called by map23, map30, map57, map30_npc1, map115_npc0, map278_npc0, _0b9aae, map156_touch12:=map156_touch13:=map156_touch14:=map156_touch15:=map156_touch16:=map156_touch17:=map156_touch18, etc...
M._0ad015=||do
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3}
	end
end

--_0b2e2b:
M.PartySetSolid=||do
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
end

--_0b2e34:
M.PartySetNotSolid=||do
	objSetSolid(49, false)
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
end

--_0ce499:
M.RestoreParty=||do
	-- why not use objSetFullHPMP?
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objIncMP(49, math.huge)
	objIncMP(50, math.huge)
	objIncMP(51, math.huge)
	objIncMP(52, math.huge)
	objStatusAnd(49, 0x4000)	-- save only the "interceptor" flag
	objStatusAnd(50, 0x4000)
	objStatusAnd(51, 0x4000)
	objStatusAnd(52, 0x4000)
end

-- set party invisible
-- map8, map341
M._0b39ac=||do
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
end

--_0ce566:
M.GameOver=||do
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true, async=true}
	fadeOutSong(160)
	objSetVehicle(49, 0, false)
	objSetVehicle(50, 0, false)
	objSetVehicle(51, 0, false)
	objSetVehicle(52, 0, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objSetVisible(49, true)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	clearOverlay()
	shakeScreen(244)
	if not (
		eventFlagGet(eventFlagIndex.timer1)
		or eventFlagGet(eventFlagIndex.timer2)
		or eventFlagGet(eventFlagIndex.timer3)
		or eventFlagGet(eventFlagIndex.timer4)
	) then
		stopTimer(0)
		stopTimer(1)
		stopTimer(2)
		stopTimer(3)
	end

	fadeIn(4)
	waitForFade()
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	playSong(62)
	sleep(1)
	dialog("[KEYPRESS 96][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	fadeOutSong(128)
	fadeOut(4)
	waitForFade()
	sleep(6/4)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	setScreenLocked(false)
	reloadSavedGame()
end

--_0a5ea9:
M.PostBattle=||do
	if not battleFlagGet(64) then
		M.GameOver()
	end
end

-- called by Chest_Monster, etc
M._0b0e1c=||do
	objScript{objIndex=50, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
end

--_0b69ff
M.NotEnoughGP=||do
	dialog("……Not enough money.", {bottomOfScreen=true})
end

-- called by map117, map140, map141, map142, map155, map156, map167, map280, map351, etc...
M._0b6a37=||do
	objScript{objIndex=50, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

-- used by map123 and a few others, might belong in imperial-camp / doma
M._0b6a09=||do
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
end

M._0b6a22=||do
	objSetVisible(16, true)
	sleep(1/4)
	objSetVisible(16, false)
	sleep(1/4)
	objSetVisible(16, true)
	sleep(1/4)
	objSetVisible(16, false)
	sleep(1/4)
end

-- called by map126, map149, map153, map322, map319
M._0b6a55=||do
	tintColors(3, 4, 119)
	tintColors(3, 240, 255)
end

-- called by map153_start, map319_start, map320_start, 125, 126, 143, 146
M._0b6a4c=||do
	tintColors(3, 4, 119)
	tintColors(3, 224, 255)
end

-- called by map142, map276, map375
M._0b6a9f=||do
	fadeIn(4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 31, false)
		objMove(objIndex, 2, 8)
	end}
	shakeScreen(251)
	playSound(199)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 9, false)
		objJump(objIndex)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	sleep(1)
	shakeScreen(56)
	waitForFade()
	objWaitFor(49)
	sleep(3/4)
	setScreenLocked(false)
	M._0b6a09()
end

-- called by lots
M._0b6ac3=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
		sleep(6/15)
		objSetDir(objIndex, 0)
	end}
	playSound(150)
end

-- called by lots
M._0b6acd=||do
	shakeScreen(251)
	sleep(1/4)
	playSound(187)
end

-- recovery spring...
-- used by map70_touch2, map73_touch0, map133_touch0, map133_touch5
M._0ba3ec=||do
	playSound(233)
	flashScreenColor(224)
	sleep(1/2)
	M._0acfbd()
	dialog"Recovery spring"
end

--_0c9aeb:
M.SavePoint=||do
	if eventFlagGet(eventFlagIndex.clearWhenPartySteps) then
		return
	elseif eventFlagGet(eventFlagIndex.somethingAboutSavePoints_307) then
		playSound(209)
		flashScreenColor(128)
		eventFlagSet(eventFlagIndex.clearWhenPartySteps, true)
		eventFlagSet(eventFlagIndex.partyIsOnASavePoint, true)
		setUserControl(true)
	else
		--_0c9b01:
		playSound(209)
		flashScreenColor(128)
		sleep(1)
		eventFlagSet(eventFlagIndex.clearWhenPartySteps, true)
		eventFlagSet(eventFlagIndex.somethingAboutSavePoints_307, true)
		eventFlagSet(eventFlagIndex.partyIsOnASavePoint, true)
		dialog"An eerie glow surrounds you.[CLEAR]Want info about Save Points?\n [PROMPT] Yes\n [PROMPT] No"
		return callForDialogResult(
			||do
				dialog"At Save Points you can use a “Sleeping Bag” or “Tent”, and also save a game.[CLEAR]If you should perish, you'll automatically be able to play from your last save.[CLEAR]Though any GP, treasures, etc. you found will have to be found again, your Level and Exp. data will be retained.[CLEAR]You can save a game anywhere on the world map."
				setUserControl(true)
			end,
			assert(M.Return)
		)
	end
end

--_0c36a6:
M.MagiciteGhost=||do
	dialog"Seems you have a piece of Magicite.[CLEAR]Want to learn more about Espers?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			dialog"To use an Esper it must be equipped. Choose “Skills” from the menu, then select “Espers.”[CLEAR]During battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.[CLEAR]Remember, an Esper can only be used once per battle.[CLEAR]\n[TAB 9]Learning Magic[CLEAR]Learn new spells by equipping Espers. Switch Espers to learn different sets of spells.[CLEAR]The higher the “Learning Speed” the faster a spell is learned.[CLEAR]When equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next “level up.”[END]"
		end,
		assert(M.Return)
	)
end

-- hide mobliz letter
M._0c6928=||do
	if eventFlagGet(638) or eventFlagGet(648) then return end
	eventFlagSet(638, true)	-- letter read? or maybe wait for another?
	eventFlagSet(1620, true)	-- hide Mobliz injured soldier's letter: map 162 npc 2
end

M._0cd2e4=||do
	dialog"Wanna know how to ride a chocobo?"
	sleep(1/2)
	dialog"Press the A Button, or up on the Control Pad, to go forward.\nSteer with the Control Pad.[CLEAR]Press the B Button to dismount. Careful! Once you get off, the bird'll return to its pen!"
	eventFlagSet(308, true)
end

-- final battle only? or common?
M._0ac8e1=||do
	objScript{objIndex=50, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

M._0a5dcc=||do
	setMapLayer{layer=1, x=6, y=0, w=3, h=7, data={188, 0, 0, 188, 0, 0, 188, 0, 0, 188, 0, 0, 188, 0, 0, 93, 172, 0, 240, 7, 171}, refresh=true}
end

M._0a5de7=||do
	setMapLayer{layer=1, x=7, y=6, w=4, h=5, data={188, 0, 0, 0, 188, 0, 0, 0, 93, 172, 0, 0, 240, 93, 79, 0, 240, 240, 93, 0}, refresh=true}
end

M._0a5e01=||do
	setMapLayer{layer=1, x=9, y=10, w=7, h=4, data={78, 0, 0, 0, 0, 0, 0, 93, 172, 0, 0, 0, 0, 0, 240, 93, 171, 171, 171, 79, 0, 240, 240, 240, 240, 240, 62, 171}, refresh=true}
end

-- called from
-- map207_start, map208_start, map209_start
-- _0b2b06, _0b2cb3
-- I think lots?
M._0b2caa=||do
	stopTimer(0)
	stopTimer(1)
	stopTimer(2)
	stopTimer(3)
end

-- "ClearLocalControl"
M._0b2dfa=||do
	for i=0,15 do
		eventFlagSet(eventFlagIndex.localControl+i, false)
	end
end

-- called from map238 etc etc
M._0ac807=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
end

M._0ac810=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
end

M._0ad033=||do
	flashScreenColor(224)
	sleep(1/4)
end

-- 218, opera, etc
M._0a9d14=||do
	createObj(19)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 82, 17)
		objAction(objIndex, 50, false)
	end}
	objSetVisible(19, true)
	sortObjects()
	sleep(3/4)
	for i=1,4 do
		playSound(0)
		for i=1,18 do
			changeSpritePalette{func=1, color=7, intensity=3, 32, 47}
		end
		for i=1,18 do
			changeSpritePalette{func=3, color=7, intensity=3, 32, 47}
		end
	end
	sleep(1)
end

-- called by 8 dragons, map30, _0c17b2, map291
M._0c9ae0=||do
	for i=1,20 do
		changeBackgroundPalette{func=1, color=4, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=3, color=4, intensity=3}
	end
end

-- 8 dragons
-- 34, 170, 232, 335, 354, 315, 408, 368
M._0c1f9f=||do
	eventVarCmp(eventVars[6], 8)
	if eventFlagGet(416) then
		dialog("[TAB 7]7 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fb1
	eventVarCmp(eventVars[6], 7)
	if eventFlagGet(416) then
		dialog("[TAB 7]6 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fc3
	eventVarCmp(eventVars[6], 6)
	if eventFlagGet(416) then
		dialog("[TAB 7]5 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fd5
	eventVarCmp(eventVars[6], 5)
	if eventFlagGet(416) then
		dialog("[TAB 7]4 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fe7
	eventVarCmp(eventVars[6], 4)
	if eventFlagGet(416) then
		dialog("[TAB 7]3 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1ff9
	eventVarCmp(eventVars[6], 3)
	if eventFlagGet(416) then
		dialog("[TAB 7]2 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c200b
	eventVarCmp(eventVars[6], 2)
	if eventFlagGet(416) then
		dialog("[TAB 7]1 dragon left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c201d
	eventVarCmp(eventVars[6], 1)
	if eventFlagGet(416) then
		dialog("  Defeated all 8 dragons…[CLEAR]    Dragon Seal broken!!", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		sleep(1)
		playSound(134)
		shakeScreen(246)
		for i=1,3 do
			M._0c9ae0()
			sleep(1/2)
		end
		sleep(1/2)
		shakeScreen(244)
		sleep(1/2)
		dialog("\n[TAB 5]Received the Magicite\n[TAB 14]“Crusader”!![END]D", {hideBG=true,bottomOfScreen=true})
		playSound(141)
		giveEsper(69)
		setUserControl(true)
	end
end

-- 235 (opera house), 399 (solitary island cliff)
M._0ac8f6=||do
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

-- "ClearAllParties"
M._0af61a=||do
	for i=0,15 do
		charSetParty(i, 0)
	end
end

-- used by map250 (vector) and map397 (solitary island)
M._0ac7f1=||do
	eventFlagSet(771, true)
	eventFlagSet(889, true)
	eventFlagSet(780, false)
	eventFlagSet(792, false)
	eventFlagSet(793, false)
	eventFlagSet(795, false)
end

-- called by WarpAnimation, map301_npc4
M._0a0159=||do
	eventFlagSet(692, false)
	eventFlagSet(694, false)
end

-- "fall through the floor"
-- used by maps 281 & 282 (umaro's cave), 315 (phoenix cave)
M._0cd994=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 1)
	end}
	objSetVisible(49, false)
	sortObjects()
	eventFlagSet(460, true)
	playSound(186)
	sleep(1/4)
end

-- called by 318, 313 (phoenix cave), 334 (kefka's tower exterior),
-- and _0c0ff6 and _0c1001: both by WarpAnimation.
M._0c2109=||do
	partySetActive(1)
	sortObjects()
	M._0acb25()
	createObj(9)
	sortObjects()
	charSetParty(9, 1)
	charSetParty(0, 0)
	charSetParty(1, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(6, 0)
	charSetParty(2, 0)
	charSetParty(3, 0)
	charSetParty(11, 0)
	charSetParty(7, 0)
	charSetParty(8, 0)
	charSetParty(10, 0)
	charSetParty(12, 0)
	charSetParty(13, 0)
	sortObjects()
	updateParty()
	M._0acca4()
	setMap{mapIndex=11, dir=2, pos={0x10, 0x08}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	M.RestoreParty()
	eventFlagSet(462, false)
	eventFlagSet(703, false)
	eventFlagSet(674, false)
	eventFlagSet(678, false)
	eventFlagSet(675, false)
	eventFlagSet(679, false)
	fadeIn()
	waitForFade()
	setScreenLocked(false)
end

-- called by WarpAnimation and _0c0f5e (called by map334)
M._0c0f7d=||do
	eventFlagSet(113, false)
	eventFlagSet(103, false)
	eventFlagSet(102, false)
	eventFlagSet(101, false)
	eventFlagSet(100, false)
	eventFlagSet(99, false)
	eventFlagSet(98, false)
	eventFlagSet(128, false)
	eventFlagSet(127, false)
	eventFlagSet(208, false)
	eventFlagSet(1701, true)
	eventFlagSet(1703, true)
	eventFlagSet(1706, false)
	eventFlagSet(1707, false)
	eventFlagSet(1702, true)
	eventFlagSet(708, false)
	eventFlagSet(709, false)
	eventFlagSet(710, false)
	eventFlagSet(711, false)
	eventFlagSet(712, false)
	eventFlagSet(713, false)
	eventFlagSet(714, false)
	eventFlagSet(715, false)
	eventFlagSet(716, false)
	eventFlagSet(717, false)
	eventFlagSet(718, false)
	eventFlagSet(719, false)
	eventFlagSet(702, false)
	eventFlagSet(462, false)
	if not eventFlagGet(116) then
		eventFlagSet(1711, true)
		eventFlagSet(1714, false)
		setScreenLocked(false)
	end
end

M.WarpAnimation=||do
	playSound(76)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	fadeOut()
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	waitForFade()
	eventFlagSet(460, false)
	eventFlagSet(461, false)
	eventFlagSet(700, false)
	if eventFlagGet(703) then
		--_0a0154
		--_0c1001
		M._0c2109()
		eventFlagSet(703, false)
		return
	end
	if eventFlagGet(702) then
		--_0a014f
		--_0c0ff6
		M._0c0f7d()
		M._0c2109()
		eventFlagSet(702, false)
		return
	end
	M._0a0159()
	setMap{mapIndex=511, zUpper=true, dir=2, pos={0x00, 0x00}, async=true}
	endScript()
end

M.Warp=||do
	if not eventFlagGet(295) then return M.WarpAnimation() end
end

-- used by map42_touch0 when you find Tritoch
-- and by map22_npc0, map24_npc2, map331_npc0 etc
-- even by map406_npc17, map406_npc18 (ancient castle)
M._0c9ad5=||do
	for i=1,20 do
		changeBackgroundPalette{func=1, color=1, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=3, color=1, intensity=3}
	end
end

M.Chest_Item=||do
	dialog"\n[TAB 5]Received “[ITEM]”![END]"
end
M.Chest_Spell=||do
	dialog"\n[TAB 5]Learned “[SPELL]”![END]"
end
M.Chest_GP=||do
	dialog"\n[TAB 5]Found [GP] GP![END]"
end
M.Chest_Empty=||do
	dialog"\n[TAB 13]Empty![END]"
end
M.Chest_Monster=||do
	dialog"\n[TAB 5]Monster-in-a-box! [KEYPRESS 4][KEYPRESS][END]U"
	M._0b0e1c()
	monsterInABoxBattle()
	M.PostBattle()
	updateParty()
	fadeIn()
end

-- run this from global when it does a map random battle?
-- that way it tests for fail and runs GameOver if it happens?
M.RandomBattle=||do
	objScript{objIndex=50, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	randomBattle()
	if not battleFlagGet(64) then
		M.GameOver()
	end
	updateParty()
end

-- not sure were to put this
-- (TentAnimationWorld = map3_touch0)
M.TentAnimation=||do
	fadeIn()
	fadeOutSong(48)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(6/15)
		objAction(objIndex, 39, false)
	end}
	playSong(184)
	M._0acfbd()
	waitForSPC(3)
	fadeInPrevSong(16)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	for i=1,3 do M._0ac7fe() end
end

M.Tent=||do
	M.TentAnimation()
end

M.WorldTent=||do	-- worldScript
	fadeOut()
	sleep(2/60)
	setMap{mapIndex=3, setParentMap=true, zUpper=true, dir=0, pos={0x08, 0x08}}
end

-- this versus WorldTent?
-- this one is assigned to map[3].touch[0]...
M.TentAnimationWorld = ||do
	eventFlagSet(450, false)
	playSong(184)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(6/15)
		objAction(objIndex, 39, false)
	end}
	M._0acfbd()
	waitForSPC(3)
	fadeInPrevSong(16)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	for i=1,3 do M._0ac7fe() end
	sleep(1/2)
	setMap{mapIndex=510, zUpper=true, dir=2, pos={0x00, 0x00}}
	endScript()
end

--_0b6abf
-- used by map147_npc2, map332_npc6, map332_npc8, map340_npc2, map340_npc19, map343_npc24, map344_npc9, map346_npc2, map349_npc4, map349_npc7, map349_npc22, map351_npc12, map353_npc5
M.DogBark=||do
	playSound(151)
	sleep(1/2)
end

--_0c707f
-- map150_npc4, map157_npc16, map158_npc0, map158_npc1, map165_npc3, map191_npc1, map284_npc3, map284_npc4:
M.DogBark2=||do
	playSound(151)
	sleep(1/4)
end

--_0c6761
-- map157_npc14, map284_npc17
M.BirdChirp=||do
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(1/4)
end

-- this is me overriding the initial charAvail_shadow to also unlock jobs
M.ShadowJoined=||do
	eventFlagSet(755, true)	-- charAvail_shadow

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Ninja'
	gameState.unlockJob'Archer'
end

return M
