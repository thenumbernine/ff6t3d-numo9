return |env|do setfenv(1, env)
---------------- Generic ----------------

--_0a5eb3
Return=||do end

--_a5eb4
-- not sure how this differs from a typical 'return'...
ReturnWorld=||do
	endScript()
end

-- called by map71_npc1 & map101_npc1
_0a8482=||do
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
_0ac5c1=||do
	mapFlagSet(292, false)
	mapFlagSet(293, false)
	mapFlagSet(294, false)

	setCharSwitchFlags(0xde)
	for flag=416,429 do
		if mapFlagGet(flag) then
			--_0ac680
			if not mapFlagGet(292) then
				-- bit0 0 -> 1
				mapFlagSet(292, true)
			else
				-- wait if 292 is set then shouldn't we clear it here?
				if not mapFlagGet(293) and not mapFlagGet(294) then
					mapFlagSet(294, true)
				elseif not mapFlagGet(293) and mapFlagGet(294) then
					mapFlagSet(293, true)
					mapFlagSet(294, false)
				elseif mapFlagGet(293) and not mapFlagGet(294) then
					mapFlagSet(294, true)
				end
			end
			-- it seems like the progression of 294:293:292 in binary is ...
			-- 000 -> 001 -> 101 -> 011 -> 111 -> ... done?
			-- maybe 292 is the non-empty flag
			-- and 293 is msb, 294 is lsb to one minus the count?
		end
	end

	mapFlagSet(419, false)
	mapFlagSet(418, false)
	mapFlagSet(417, false)
	mapFlagSet(416, false)

	if mapFlagGet(293) and mapFlagGet(294) then
		-- party count == 4
		mapFlagSet(419, true)
	elseif mapFlagGet(293) and not mapFlagGet(294) then
		-- party count == 3
		mapFlagSet(418, true)
	elseif not mapFlagGet(293) and mapFlagGet(294) then
		-- party count == 2
		mapFlagSet(417, true)
	else
		-- party count == 1
		mapFlagSet(416, true)
	end
end

-- also called by lots
_0ac770=||do
	charSwitch{
		{0, ||do partySetChars(0, 255, 255, 255) end},
		{1, ||do partySetChars(1, 255, 255, 255) end},
		{4, ||do partySetChars(4, 255, 255, 255) end},
		{6, ||do partySetChars(6, 255, 255, 255) end},
		{5, ||do partySetChars(5, 255, 255, 255) end},
		{2, ||do partySetChars(2, 255, 255, 255) end},
		{3, ||do partySetChars(3, 255, 255, 255) end},
		{7, ||do partySetChars(7, 255, 255, 255) end},
		{8, ||do partySetChars(8, 255, 255, 255) end},
		{9, ||do partySetChars(9, 255, 255, 255) end},
		{10, ||do partySetChars(10, 255, 255, 255) end},
		{11, ||do partySetChars(11, 255, 255, 255) end},
		{12, ||do partySetChars(12, 255, 255, 255) end},
		{13, ||do partySetChars(13, 255, 255, 255) end},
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
SetCharFlagForDir=||do
	for i=0,3 do
		mapFlagSet(mapFlagIndex.charSwitchFlags+i, mapFlagGet(mapFlagIndex.partyDir+i))
	end
end

-- set party to the character whose flag is set
-- I guess this is proof charSwitch is just one and not all
-- now is it sync or async?
--_0ac6ac:
SetPartyForCharFlag=||do
	setCharSwitchFlags(0xde)
	for i=0,13 do
		if mapFlagGet(mapFlagIndex.charSwitchFlags + i) then
			UpdateAndShowParty()
			partySetChars(i)
			return
		end
	end
end

--_0ac766:
UpdateAndShowParty=||do
	updateParty()
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
end

-- called by map58, map209, etc...
_0ac7fe=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

-- "this is a classroom for beginners" calls this ...
-- and celes "grandad you have to eat"
-- and edgar "get ready" "yes sir"
--_0aca8d:
MoveToFaceUpAtNPC=||do
	SetCharFlagForDir()
	charSwitch{
		-- if facing down
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		-- if facing right
		{1, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		-- if facing left
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
		end},
	}
end

_0acab3=||do
	SetCharFlagForDir()
	charSwitch{
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
		end},
		{1, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
		end},
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
		end},
	}
end

-- used by lots
_0acad9=||do
	SetCharFlagForDir()
	charSwitch{
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 1)
			end}
		end},
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 1)
			end}
		end},
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 1)
			end}
		end},
	}
end

-- common function? called from banquet and others
_0acb25=||do
	_0ac5c1()
	if not mapFlagGet(419) then return end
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
PartyHideAllExceptLeaderAndGiveUserControl=||do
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
 _0af579 (map6, map11, FloatingIslandCinematic=map3_touch1 ...)
 _0af59d
--]]
_0acb9f=||do
	_0acbaf()
	openSelectPartyMenu(1, 0, true)
	partySetActive(1)
	_0acca4()
	setUserControl(true)
end

_0acbaf=||do
	for i=0,15 do
		deleteObj(i)
	end

	setCharSwitchFlags(0xe1)

	-- 0-13 with 10 moved to last
	for _,i in ipairs{0,1,2,3,4,5,6,7,8,9,11,12,13,10} do
		if mapFlagGet(416+i) then
			createObj(i)
			objStatusAnd(i, 0x4008)
			objIncHP(i, math.huge)
		end
	end

	sortObjects()
end

-- delete all inactive party members
_0acca4=||do
	setCharSwitchFlags(0xe3)

	-- 0-13 with 10 moved to last
	for _,i in ipairs{0,1,2,3,4,5,6,7,8,9,11,12,13,10} do
		if not mapFlagGet(416+i) then
			deleteObj(i)
		end
	end

	sortObjects()
end

--_0acd31
InnNoDream=||do
	InnFadeOut()
	playSong(184)
	InnFadeIn()
end

--_0acd3c
InnNormal=||do
	InnFadeOut()
	setCharSwitchFlags(0xde)
	if mapFlagGet(419) and math.random() < .5 then
		InnDream1()
		objSetVisible(49, true)
		objSetVisible(50, true)
		objSetVisible(51, true)
		objSetVisible(52, true)
	end
	--_0acd57
	playSong(184)
	waitForSPC{port=3}
end

--_0acf67
InnFadeOut=||do
	fadeOutSong{speed=96}
	SetPartyForCharFlag()
	PartySetNotSolid()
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
	_0acfbd()
	mapFlagSet(460, true)
end

--_0acf96
InnFadeIn=||do
	mapFlagSet(460, false)
	_0acf98()
end

-- called from map76_npc3 & InnFadeIn
_0acf98=||do
	waitForSPC{port=3}
	fadeInPrevSong{speed=32}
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
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
end

-- "RestorePartyAndClearMagitek" ?
_0acfbd=||do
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
_0acfe6=||do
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
_0ad00f=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
end

-- called by map23, map30, map57, map30_npc1, map115_npc0, map278_npc0, _0b9aae, map156_touch12:=map156_touch13:=map156_touch14:=map156_touch15:=map156_touch16:=map156_touch17:=map156_touch18, etc...
_0ad015=||do
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3}
	end
end

--_0b2e2b:
PartySetSolid=||do
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
end

--_0b2e34:
PartySetNotSolid=||do
	objSetSolid(49, false)
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
end

--_0ce499:
RestoreParty=||do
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
_0b39ac=||do
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
end

--_0ce566:
GameOver=||do
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true, async=true}
	fadeOutSong{speed=160}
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
		mapFlagGet(mapFlagIndex.timer1)
		or mapFlagGet(mapFlagIndex.timer2)
		or mapFlagGet(mapFlagIndex.timer3)
		or mapFlagGet(mapFlagIndex.timer4)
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
	fadeOutSong{speed=128}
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
PostBattle=||do
	if not battleFlagGet(64) then
		GameOver()
	end
end

-- called by Chest_Monster, etc
_0b0e1c=||do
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
NotEnoughGP=||do
	dialog("……Not enough money.", {bottomOfScreen=true})
end

-- called by map117, map140, map141, map142, map155, map156, map167, map280, map351, etc...
_0b6a37=||do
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
_0b6a09=||do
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

_0b6a22=||do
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
_0b6a55=||do
	tintColors{fixed=3, first=4, last=119}
	tintColors{fixed=3, first=240, last=255}
end

-- called by map142, map276, map375
_0b6a9f=||do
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
	_0b6a09()
end

-- called by lots
_0b6ac3=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
		sleep(6/15)
		objSetDir(objIndex, 0)
	end}
	playSound(150)
end

-- called by lots
_0b6acd=||do
	shakeScreen(251)
	sleep(1/4)
	playSound(187)
end

-- recovery spring...
-- used by map70_touch2, map73_touch0, map133_touch0, map133_touch5
_0ba3ec=||do
	playSound(233)
	flashScreenColor(224)
	sleep(1/2)
	_0acfbd()
	dialog"Recovery spring"
end

--_0c9aeb:
SavePoint=||do
	if mapFlagGet(mapFlagIndex.clearWhenPartySteps) then
		return
	elseif mapFlagGet(mapFlagIndex.somethingAboutSavePoints_307) then
		playSound(209)
		flashScreenColor(128)
		mapFlagSet(mapFlagIndex.clearWhenPartySteps, true)
		mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
		setUserControl(true)
	else
		--_0c9b01:
		playSound(209)
		flashScreenColor(128)
		sleep(1)
		mapFlagSet(mapFlagIndex.clearWhenPartySteps, true)
		mapFlagSet(mapFlagIndex.somethingAboutSavePoints_307, true)
		mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
		dialog"An eerie glow surrounds you.[CLEAR]Want info about Save Points?\n [PROMPT] Yes\n [PROMPT] No"
		return callForDialogResult(
			||do
				dialog"At Save Points you can use a “Sleeping Bag” or “Tent”, and also save a game.[CLEAR]If you should perish, you'll automatically be able to play from your last save.[CLEAR]Though any GP, treasures, etc. you found will have to be found again, your Level and Exp. data will be retained.[CLEAR]You can save a game anywhere on the world map."
				setUserControl(true)
			end,
			assert(Return)
		)
	end
end

--_0c36a6:
MagiciteGhost=||do
	dialog"Seems you have a piece of Magicite.[CLEAR]Want to learn more about Espers?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			dialog"To use an Esper it must be equipped. Choose “Skills” from the menu, then select “Espers.”[CLEAR]During battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.[CLEAR]Remember, an Esper can only be used once per battle.[CLEAR]\n[TAB 9]Learning Magic[CLEAR]Learn new spells by equipping Espers. Switch Espers to learn different sets of spells.[CLEAR]The higher the “Learning Speed” the faster a spell is learned.[CLEAR]When equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next “level up.”[END]"
		end,
		assert(Return)
	)
end

_0c6928=||do
	if mapFlagGet(638) or mapFlagGet(648) then return end
	mapFlagSet(638, true)
	mapFlagSet(1620, true)
end

_0cd2e4=||do
	dialog"Wanna know how to ride a chocobo?"
	sleep(1/2)
	dialog"Press the A Button, or up on the Control Pad, to go forward.\nSteer with the Control Pad.[CLEAR]Press the B Button to dismount. Careful! Once you get off, the bird'll return to its pen!"
	mapFlagSet(308, true)
end

-- final battle only? or common?
_0ac8e1=||do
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
_0a5dcc=||do
	setMapLayer{layer=1, x=6, y=0, w=3, h=7, data={188, 0, 0, 188, 0, 0, 188, 0, 0, 188, 0, 0, 188, 0, 0, 93, 172, 0, 240, 7, 171}, refresh=true}
end
_0a5de7=||do
	setMapLayer{layer=1, x=7, y=6, w=4, h=5, data={188, 0, 0, 0, 188, 0, 0, 0, 93, 172, 0, 0, 240, 93, 79, 0, 240, 240, 93, 0}, refresh=true}
end
_0a5e01=||do
	setMapLayer{layer=1, x=9, y=10, w=7, h=4, data={78, 0, 0, 0, 0, 0, 0, 93, 172, 0, 0, 0, 0, 0, 240, 93, 171, 171, 171, 79, 0, 240, 240, 240, 240, 240, 62, 171}, refresh=true}
end

-- called from
-- map207_start, map208_start, map209_start
-- _0b2b06, _0b2cb3
-- I think lots?
_0b2caa=||do
	stopTimer(0)
	stopTimer(1)
	stopTimer(2)
	stopTimer(3)
end

-- called by ...
_0b2dfa=||do
	mapFlagSet(496, false)
	mapFlagSet(497, false)
	mapFlagSet(498, false)
	mapFlagSet(499, false)
	mapFlagSet(500, false)
	mapFlagSet(501, false)
	mapFlagSet(502, false)
	mapFlagSet(503, false)
	mapFlagSet(504, false)
	mapFlagSet(505, false)
	mapFlagSet(506, false)
	mapFlagSet(507, false)
	mapFlagSet(508, false)
	mapFlagSet(509, false)
	mapFlagSet(510, false)
	mapFlagSet(511, false)
end

-- called from map226 (Zozo Ramuh's Room), map219 (Esper World), map317 (Cyan's Dream: 3 Stooges)
_0acaff=||do
	SetCharFlagForDir()
	charSwitch{
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 3)
			end}
		end},
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
		end},
		{1, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
		end},
	}
end

-- called from map238 etc etc
_0ac807=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
end
_0ac810=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
end
_0ad033=||do
	flashScreenColor(224)
	sleep(1/4)
end

-- 218, opera, etc
_0a9d14=||do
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
_0c9ae0=||do
	for i=1,20 do
		changeBackgroundPalette{func=1, color=4, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=3, color=4, intensity=3}
	end
end

-- 8 dragons
-- 34, 170, 232, 335, 354, 315, 408, 368
_0c1f9f=||do
	eventVars[6] = eventVarCmp(eventVars[6], 8)
	if mapFlagGet(416) then
		dialog("[TAB 7]7 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fb1
	eventVars[6] = eventVarCmp(eventVars[6], 7)
	if mapFlagGet(416) then
		dialog("[TAB 7]6 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fc3
	eventVars[6] = eventVarCmp(eventVars[6], 6)
	if mapFlagGet(416) then
		dialog("[TAB 7]5 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fd5
	eventVars[6] = eventVarCmp(eventVars[6], 5)
	if mapFlagGet(416) then
		dialog("[TAB 7]4 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1fe7
	eventVars[6] = eventVarCmp(eventVars[6], 4)
	if mapFlagGet(416) then
		dialog("[TAB 7]3 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c1ff9
	eventVars[6] = eventVarCmp(eventVars[6], 3)
	if mapFlagGet(416) then
		dialog("[TAB 7]2 dragons left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c200b
	eventVars[6] = eventVarCmp(eventVars[6], 2)
	if mapFlagGet(416) then
		dialog("[TAB 7]1 dragon left.[END]", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		return
	end
	--_0c201d
	eventVars[6] = eventVarCmp(eventVars[6], 1)
	if mapFlagGet(416) then
		dialog("  Defeated all 8 dragons…[CLEAR]    Dragon Seal broken!!", {hideBG=true,bottomOfScreen=true})
		eventVars[6] -= 1
		sleep(1)
		playSound(134)
		shakeScreen(246)
		for i=1,3 do
			_0c9ae0()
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
_0ac8f6=||do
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

-- lots, change party member
_0af61a=||do
	charSetParty(0, 0)
	charSetParty(1, 0)
	charSetParty(2, 0)
	charSetParty(3, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(6, 0)
	charSetParty(7, 0)
	charSetParty(8, 0)
	charSetParty(9, 0)
	charSetParty(10, 0)
	charSetParty(11, 0)
	charSetParty(12, 0)
	charSetParty(13, 0)
	charSetParty(14, 0)
	charSetParty(15, 0)
end

-- used by map250 (vector) and map397 (solitary island)
_0ac7f1=||do
	mapFlagSet(771, true)
	mapFlagSet(889, true)
	mapFlagSet(780, false)
	mapFlagSet(792, false)
	mapFlagSet(793, false)
	mapFlagSet(795, false)
end

-- called by WarpAnimation, map301_npc4
_0a0159=||do
	mapFlagSet(692, false)
	mapFlagSet(694, false)
end

end	-- setfenv
