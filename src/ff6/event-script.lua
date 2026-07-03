----------------------------------------------------------------
-- THE GENERATED GAME SCRIPT                                  --
----------------------------------------------------------------
local env = setmetatable({}, {__index=require 'ff6.event-script-env'})
setfenv(1, env)

---------------- Generic ----------------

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

--_0ac766:
UpdateAndShowParty=||do
	updateParty()
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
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

--_0acb95:
PartyHideAllExceptLeaderAndGiveUserControl=||do
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	updateParty()
	setUserControl(true)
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
	objRemoveStatus(49, 0x4000)	-- "interceptor" flag
	objRemoveStatus(50, 0x4000)
	objRemoveStatus(51, 0x4000)
	objRemoveStatus(52, 0x4000)
end

--_0ce566:
GameOver=||do
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true}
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

--_0c9aeb:
SavePoint=map9_touch0:=map34_touch0:=map41_touch3:=map50_touch1:=map84_touch2:=map88_touch0:=map103_touch0:=map107_touch0:=map110_touch1:=map114_touch0:=map114_touch1:=map126_touch0:=map146_touch10:=map149_touch6:=map153_touch4:=map179_touch1:=map207_touch5:=map240_touch3:=map270_touch0:=map272_touch0:=map279_touch0:=map291_touch1:=map300_touch6:=map315_touch63:=map317_touch8:=map322_touch0:=map331_touch1:=map353_touch0:=map354_touch3:=map355_touch7:=map358_touch0:=map375_touch2:=map386_touch0:=map394_touch20:=map402_touch0:=map405_touch4:=map410_touch3:=map412_touch1:=||do
	if mapFlagGet(mapFlagIndex.somethingAboutSavePoints_437) then return end
	if mapFlagGet(mapFlagIndex.somethingAboutSavePoints_307) then
		playSound(209)
		flashScreenColor(128)
		mapFlagSet(mapFlagIndex.somethingAboutSavePoints_437, true)
		mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
		setUserControl(true)
		return
	end
--_0c9b01:
	playSound(209)
	flashScreenColor(128)
	sleep(1)
	mapFlagSet(mapFlagIndex.somethingAboutSavePoints_437, true)
	mapFlagSet(mapFlagIndex.somethingAboutSavePoints_307, true)
	mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
	dialog"An eerie glow surrounds you.\n[CLEAR]\nWant info about Save Points?\n [PROMPT] Yes\n [PROMPT] No"
	callForDialogResult(
		||do
			dialog"At Save Points you can use a “Sleeping Bag” or “Tent”, and also save a game.\n[CLEAR]\nIf you should perish, you'll automatically be able to play from your last save.\n[CLEAR]\nThough any GP, treasures, etc. you found will have to be found again, your Level and Exp. data will be retained.\n[CLEAR]\nYou can save a game anywhere on the world map."
			setUserControl(true)
			-- wait does this's "return" return from this lambda or return to SavePoint()
			-- i.e. is this call-for-dialog-result
			-- or is it goto-for-dialog-result?
		end,
		||do end
	)
	setUserControl(true)
end

--_0c36a6:
MagiciteGhost=map104_npc4:=map221_npc18:=||do
	dialog"Seems you have a piece of Magicite.\n[CLEAR]\nWant to learn more about Espers?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			dialog"To use an Esper it must be equipped. Choose “Skills” from the menu, then select “Espers.”\n[CLEAR]\nDuring battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.\n[CLEAR]\nRemember, an Esper can only be used once per battle.\n[CLEAR]\n\n[TAB 9]Learning Magic\n[CLEAR]\nLearn new spells by equipping Espers. Switch Espers to learn different sets of spells.\n[CLEAR]\nThe higher the “Learning Speed” the faster a spell is learned.\n[CLEAR]\nWhen equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next “level up.”[END]"
		end,
		||do end
	)
end

---------------- Start ----------------

--_0a5e33
GameStart=||do
	repeat
		cutscene'title'

		objSetName(0, 29)		-- set terra's name to ??????
		charResetStats(0, 0)				-- set terra's props to baseline[0]

		-- what would createObj even do here?
		-- set it to visible?
		-- set it to solid?
		-- bring it to the current map?
		createObj(0)

		charSetParty(0, 1)

		objSetSprite(0, 0)	-- sprite == 0 <-> terra
		objSetPal(0, 2)

		mapFlagSet(mapFlagIndex.charInit_terra, true)		-- "Terra initialized" ... etc for following bits and following characters
		mapFlagSet(mapFlagIndex.charAvail_terra, true)		-- "Terra available" ... etc

		objSetName(14, 32)
		charResetStats(14, 32)
		createObj(14)
		charSetParty(14, 1)
		objSetSprite(14, 14)
		objSetPal(14, 1)

		objSetName(15, 33)
		charResetStats(15, 33)
		createObj(15)
		charSetParty(15, 1)
		objSetSprite(15, 14)
		objSetPal(15, 1)

		partySetChars(0)	-- terra
		partySetActive(1)

		-- status 0x0008 <-> magitek so ...
		objSetStatus(0, 0x0008)
		objSetStatus(14, 0x0008)
		objSetStatus(15, 0x0008)

		mapFlagSet(mapFlagIndex.WoBFigaroCastleIsEast, true)
		mapFlagSet(mapFlagIndex.rareItem_pendant, true)

		setParentMap{mapIndex=0, dir=84, pos={33, 0}}

		if mapFlagGet(mapFlagIndex.atLeastOneSaveGame) then
			loadGame()
			if mapFlagGet(mapFlagIndex.atLeastOneSaveGame) then
				restoreGame()
				return
			end
			mapFlagSet(mapFlagIndex.gotoNarsheAfterMagitekMarch, true)
		end

--_0a5e8e
		Prologue()

		-- play the credits while showing the magitek walking in the snow
		cutscene"intro"

		if not mapFlagGet(mapFlagIndex.gotoNarsheAfterMagitekMarch) then break end
	until mapFlagGet(mapFlagIndex.atLeastOneSaveGame)

	if mapFlagGet(mapFlagIndex.gotoNarsheAfterMagitekMarch) then
		loadGame()
		if mapFlagGet(mapFlagIndex.atLeastOneSaveGame) then
			restoreGame()
			return
		end
	end

	StartNarsheIntro()
end

-- "Long ago..."
--_0c985b
Prologue=||do
	mapFlagSet(mapFlagIndex.songOverride, true)
	playSong(0)
	setMap{mapIndex=23, dir=2, pos={0x12, 0x19}, noFadeIn=true}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	dialog(" Long ago, the War of the Magi\n     reduced the world to a\nscorched wasteland, and magic\n[TAB 5]simply ceased to exist. [SLEEP 255][KEYPRESS][END]1", {async=true,hideBG=true})
	objSetVisible(49, false)
	sortObjects()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	sleep(1/2)
	playSong(3)
	sleep(1/2)
	fadeIn(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	sleep(36/4)
	fadeOut(8)
	objWaitFor(48)
	mapFlagSet(mapFlagIndex.Narshe_GuardsAtFrontEntrance, true)	-- wait if there's only 768 map flags, and only 1024 npc flags ... is this a npc flag?
	setMap{mapIndex=20, dir=2, pos={0x26, 0x36}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)	-- does setMap auto visible the lead party member?
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("1000 years have passed… Iron,\ngunpowder, and steam engines\n  have been rediscovered, and\n[TAB 5]high technology reigns… [SLEEP 255][KEYPRESS][END] ", {async=true,hideBG=true})
	sleep(6/4)
	fadeIn(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=39, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=40, cb=|objIndex|do
		objMove(objIndex, 2, 8)
	end}
	sleep(49/4)
	fadeOut(8)
	objWaitFor(48)
	setMap{mapIndex=244, dir=2, pos={0x07, 0x1b}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("    But there are some who\n  would enslave the world by\nreviving the dread destructive\n    force known as “magic.” [SLEEP 255][KEYPRESS][END]", {async=true,hideBG=true})
	sleep(2)
	fadeIn(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
	end}
	sleep(27/4)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	sleep(48/4)
	fadeOut(8)
	objWaitFor(48)
	mapFlagSet(mapFlagIndex.Narshe_GuardsAtFrontEntrance, false)

	-- Narshe Cliff Intro:
	setMap{mapIndex=18, dir=0, pos={0x0b, 0x07}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	dialog("[TAB 8]Can it be that those\n  in power are on the verge of\n[TAB 7]repeating a senseless\n[TAB 8]and deadly mistake? [SLEEP 42][KEYPRESS][END]An ", {async=true,hideBG=true})
	sleep(2)
	fadeIn(2)
	sleep(20/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	waitForFade()
	sleep(40/4)
	fadeInSong{song=57, speed=32, altStart=true}
	sleep(16/4)
	createObj(0)
	createObj(14)
	createObj(15)
	sortObjects()
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 12, 21)
	end}
	partySetChars(14, 15, 0)	-- vicks, wedge, terra
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 21)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 11, 23)
	end}
	objSetVisible(0, true)
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objSetSolid(0, false)
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objSetVehicle(0, 2, true)
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	objScript{objIndex=15, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 5)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 6)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 8)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		sleep(16/15)
	end}
	for i=1,6 do
		playSound(153)
		sleep(1/4)
	end
	for i=1,4 do
		playSound(153)
		sleep(1/2)
	end
	playSound(153)
	sleep(3/4)
	playSound(153)
	objWaitFor(14)
	sleep(1)
	setScreenLocked(false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	playSound(153)
	sleep(3/4)
	playSound(153)
	objWaitFor(14)
	sleep(6/4)
	setScreenLocked(true)
	dialog"VICKS: There's the town…[KEYPRESS 24][KEYPRESS]\n[CLEAR]\nWEDGE: Hard to believe an Esper's been found intact there, 1000 years after the War of the Magi…[KEYPRESS 24][KEYPRESS][END]V"
	sleep(1)
	objScript{objIndex=15, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	playSound(153)
	sleep(1/4)
	playSound(153)
	objWaitFor(15)
	sleep(1)
	dialog"VICKS: Think it's still alive?\nWEDGE: Probably…\n…judging from the urgency of our orders. [KEYPRESS 24][KEYPRESS][END]"
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	playSound(153)
	sleep(1/2)
	playSound(153)
	sleep(1/2)
	playSound(153)
	objWaitFor(15)
	sleep(1/2)
	dialog"VICKS: And this woman, this…sorcerer. Why's she here?[KEYPRESS 24][KEYPRESS]\n[CLEAR]\nI heard she fried 50 of our Magitek Armored soldiers in under 3 minutes.[KEYPRESS 24][KEYPRESS][END]W"
	sleep(1)
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	playSound(153)
	objWaitFor(14)
	sleep(1/2)
	dialog"WEDGE: Not to worry. The Slave Crown on her head robs her of all conscious thought. She'll follow orders.[KEYPRESS 24][KEYPRESS][END]"
	sleep(1)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	for i=1,4 do
		playSound(153)
		sleep(1/4)
	end
	sleep(1/2)
	playSound(153)
	objWaitFor(14)
	sleep(1/2)
	dialog"WEDGE: We'll approach from the east.\nMove out![KEYPRESS 12][KEYPRESS][END]"
	sleep(1/2)
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=15, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		sleep(3/15)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	playSound(153)
	playSound(153)
	for i=1,14 do
		playSound(153)
		sleep(1/4)
	end
	spcInterrupt(0x802082)
	playSound(153)
	sleep(1/4)
	playSound(153)
	sleep(1/4)
	spcInterrupt(0x402082)
	playSound(153)
	sleep(1/4)
	playSound(153)
	sleep(1/4)
	spcInterrupt(0x101082)
	playSound(153)
	sleep(1/4)
	playSound(153)
	objWaitFor(0)
	objSetVisible(0, false)
	objSetVisible(14, false)
	objSetVisible(15, false)
	sortObjects()
	fadeOutSong{speed=160}
	fadeOut(2)
	waitForFade()
	sleep(2)
	setScreenLocked(false)
	spcInterrupt(0xff0082)
end

-- Narshe Intro, aka map #19...
-- TODO add init param stuff for npcs, touches, doors, bigdoors, treasures...

-- _0c9a4f
StartNarsheIntro=||do
	setMap{mapIndex=19, dir=0, pos={0x26, 0x3a}, noFadeIn=true}
	sleep(1/2)
	fadeInSong{song=57, speed=32, altStart=true}
	mapFlagSet(mapFlagIndex.songOverride, false)
	spcInterrupt(0xff0082)
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15)	-- terra, vicks, wedge
	objSetVisible(0, true)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 60)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 60)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(0, 2, true)
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	giveGP(3000)
	setScreenLocked(false)
	fadeIn(4)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 3)
		sleep(10/15)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	dialog"WEDGE: Let's put her on point.\nNo sense taking any risks.\nForward!"
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objSetSolid(14, true)
	objSetSolid(15, true)

	mapFlagSet(mapFlagIndex.disableSprintShoes, true)
end

-- TODO make a 'narshe' script section for all the narshe maps...
--_0cb1e7:
NarsheOpenSecretCave=||do
	setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}}
	setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}}
	refreshMapLayerChanges()
end

---------------- map18_ ----------------
-- Narshe Mountaintop

---------------- map19_ ----------------
-- Narshe South Exterior Intro

--_0c9b1d:
map19_touch0=||do
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0)	-- terra (what happened to vicks and wedge?)
						-- or maybe when script is done, we restore the party to the char party flags?
						-- then that means partySetChars shouldn't modify those flags?????!??L!JW?KLEJWLK
	objSetVisible(0, true)
	sortObjects()
	createObj(14)
	createObj(15)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 50)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 50)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"WEDGE: The Esper's gotta be in here.\nMove out!"
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(6/15)
		objMove(objIndex, 0, 1)
	end}
	objSetSolid(14, true)
	objSetSolid(15, true)
end

--_0c9b71:
map19_touch1=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards1) then return end
	createObj(16)
	createObj(17)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 32)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 32)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	dialog("GUARD: Imperial Magitek Armor?\nNot even Narshe's safe anymore!", {bottomOfScreen=true})
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 3)
	end}
	eventBattle{eventBattleOptionsIndex=1, background=63}
	PostBattle()
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards1, true)
	setUserControl(true)
end

--_0c9bb3:
map19_touch2=map19_touch3:=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards2) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	createObj(16)
	createObj(18)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 30)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 31)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, true)
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	dialog("GUARD: Machine-riding,\nself-important swine!\nTake this!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	playSound(151)
	sleep(1/4)
	playSound(151)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	eventBattle{eventBattleOptionsIndex=0, background=63}
	PostBattle()
	objSetVisible(18, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	mapFlagSet(mapFlagIndex.NarsheGuards2, true)
	setUserControl(true)
end

--_0c9c08:
map19_touch4=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards3) then return end
	createObj(16)	-- getObj(16) <-> npcs[0]
	createObj(17)
	createObj(18)
	createObj(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 20)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 20)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 7)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
	end}
	dialog"GUARD: Narshe's freedom depends on us!"
	sleep(1/2)
	playSound(151)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	eventBattle{eventBattleOptionsIndex=2, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	eventBattle{eventBattleOptionsIndex=1, background=63}
	PostBattle()
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards3, true)
	setUserControl(true)
end

--_0c9c94:
map19_touch5=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards4) then return end
	createObj(16)
	createObj(17)
	createObj(18)
	createObj(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 9)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 24)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 25)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"GUARD: We've got 'em trapped, now!"
	playSound(151)
	sleep(1/4)
	playSound(151)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	eventBattle{eventBattleOptionsIndex=3, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards4, true)
	setUserControl(true)
end

---------------- map20_ ----------------
-- Narshe South Exterior WoB

--_0c33b8:
map20_npc26=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"This is a classroom for the beginner. Here we answer your questions about the world.\nThink of us as your advisors…"
	sleep(1/2)
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	playSound(44)
	-- open the door
	setMapLayer{layer=1, x=33, y=54, w=1, h=2, data={4, 20}, refresh=true}
	sleep(1/2)
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(42, false)
	mapFlagSet(mapFlagIndex.Narshe_GuyOutsideTutorialHouse, false)
	setUserControl(true)
end

--_0c70ab:
map20_touch9=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(22)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(22, true)
	sortObjects()
	objSetSolid(22, false)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	sleep(1/2)
	dialog"We've been waiting for you.\nThis way, please…"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 0, 4)
	end}
	fadeOut(8)
	waitForFade()
	mapFlagSet(mapFlagIndex.Narshe_EldersHouse_ArvisBanonElder, true)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouse_ArvisBanon, false)
	setMap{mapIndex=30, dir=0, pos={0x6e, 0x1a}, noFadeIn=true, useStartEvent=true}
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	setScreenLocked(true)
	SetPartyForCharFlag()
	setCharSwitchFlags(0xde)

	if mapFlagGet(mapFlagIndex.charSwitch_terra) then
		partySetChars(0)
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		if mapFlagGet(559) then return end
	else
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
	end

	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("BANON: Oh, you're here!\nThe people of Narshe have finally decided to battle the Empire.\n[CLEAR]\nHow did it go at Vector…?", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1)
	end
	sleep(1/2)
	dialog("ARVIS: I see… Your plan would combine Narshe's money with Figaro's machinery to storm the Empire…\n[CLEAR]\nnot enough manpower, though…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	dialog("BANON: We have to open the sealed gate…", {bottomOfScreen=true})
	sleep(1/2)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		createObj(0)
		sortObjects()
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetPos(objIndex, 110, 26)
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objSetVisible(0, true)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 8)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=38, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("[TERRA]!?", {bottomOfScreen=true})
		if not mapFlagGet(559) then goto _0c71c9 end
	end

	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}

::_0c71c9::
	sleep(6/4)
	dialog("[TERRA]: To the Esper World…?", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("ARVIS: We'll never beat the Empire without them.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog("BANON: When the gate has been opened, the Espers can attack from the east.\n[CLEAR]\nWe'll storm in at the same time, from the north.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
	end

	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("No way around it.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("BANON: We MUST get the Espers to understand.\n[CLEAR]\nWe have to establish a bond of trust between humans and Espers. Only one person can do this…", {bottomOfScreen=true})
	fadeOutSong{speed=128}
	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end

	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(6/4)
	playSong(5)
	sleep(2)
	dialog("[TERRA]…", {bottomOfScreen=true})
	sleep(14/4)
	dialog("Half human, half Esper…\nMy existence is proof\nthat such a bond CAN exist…", {hideBG=true})
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	dialog("[TERRA]: I'll do it.\nI'm the only one who can!", {bottomOfScreen=true})
	sleep(6/4)
	fadeOut(2)
	waitForFade()
	mapFlagSet(mapFlagIndex.Narshe_EldersHouse_ArvisBanonElder, true)
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objSetVisible(0, false)
		deleteObj(0)
		sortObjects()
	end

	PartySetNotSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	PartySetSolid()
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
	mapFlagSet(118, true)
	mapFlagSet(1118, false)
	mapFlagSet(1119, false)
	mapFlagSet(1120, false)
	mapFlagSet(1121, false)
	mapFlagSet(1122, false)
	mapFlagSet(1123, false)
	mapFlagSet(1124, false)
	mapFlagSet(1125, false)
	mapFlagSet(1126, false)
	mapFlagSet(1127, false)
	setScreenLocked(false)
	setUserControl(true)
end

--_0c7083:
map20_touch8=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map20_touch9() end
end

--_0c7097:
map20_touch10=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map20_touch9() end
end

--_0ca279:
map20_touch3=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if mapFlagGet(301) then return end
	createObj(29)
	createObj(30)
	createObj(31)
	createObj(32)
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	objSetVisible(32, true)
	sortObjects()
	dialog"She's up there!"
	objScript{objIndex=32, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objSetSolid(29, false)
	objScript{objIndex=32, cb=|objIndex|do
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 6)
	end}
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(32, false)
	sortObjects()
	objSetSolid(29, true)
	mapFlagSet(301, true)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouseInside_LockedBackDoor, false)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouse_LockedFrontDoor, false)
end

--_0cb054:
map20_touch0=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	map20_touch1()
end

--_0cb06a:
map20_touch2=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map20_touch1()
end

--_0cb07b:
map20_touch1=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
	end}
	createObj(22)
	sortObjects()
	objSetSolid(22, false)
	PartySetNotSolid()
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 32)
	end}
	objSetVisible(22, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	dialog"Eh?……\nWho [SLEEP 1]might [SLEEP 1]you [SLEEP 1]be?[END][LOCKE]: "
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)

	if not mapFlagGet(mapFlagIndex.intro_edgar) then
		SetPartyForCharFlag()
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 2)
			sleep(6/15)
		end}
		dialog"[LOCKE]: This is the pits.\nWe'd better hightail it southward, to Figaro."
		sleep(1/2)
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 2)
			sleep(6/15)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
	end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetVisible(22, false)
	sortObjects()
	objSetSolid(22, true)
	PartySetSolid()
	setUserControl(true)
end


--_0cb133:
map20_touch4=||do
	if mapFlagGet(mapFlagIndex.localControl)
	or not mapFlagGet(mapFlagIndex.anyButtonPressed)
	or not mapFlagGet(mapFlagIndex.partyDirUp)
	or not mapFlagGet(mapFlagIndex.Narshe_SecretEntrance)
	then
--_0cb154:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or mapFlagGet(mapFlagIndex.localControl)
		or not mapFlagGet(mapFlagIndex.anyButtonPressed)
		or not mapFlagGet(mapFlagIndex.partyDirUp)
		then return end

		objScript{objIndex=4, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		partySetChars(4, 0, 14)
		objSetVisible(0, true)
		objSetVisible(4, true)
		objSetVisible(14, true)
		sortObjects()
		objSetSolid(0, false)
		objSetSolid(14, false)
		objScript{objIndex=4, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			changeLayerPriority(2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		dialog"[TERRA]: When [LOCKE] first helped me, he fiddled with somethihg right around here."
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		dialog"[EDGAR]: Knowing him there's probably some secret switch in this rock wall…"
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objAction(objIndex, 27, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objAction(objIndex, 27, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		NarsheOpenSecretCave()
		shakeScreen(243)
		playSound(187)
		sleep(1/2)
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			changeLayerPriority(0)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		objSetSolid(0, true)
		objSetSolid(14, true)
		mapFlagSet(mapFlagIndex.localControl, true)
		mapFlagSet(mapFlagIndex.Narshe_SecretEntrance, true)
		mapFlagSet(mapFlagIndex.Narshe_ArvisHouseOutside_LockedBackDoor, false)

	elseif mapFlagGet(118)
	or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle)
	then
--_0cb148:
		NarsheOpenSecretCave()
		shakeScreen(243)
		playSound(187)
		sleep(1/2)
		mapFlagSet(mapFlagIndex.localControl, true)
	end
end

--_0cb205:
map20_touch5=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then
--_0cb35c:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
		or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
		then return end

		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		_0cb37f()

	else
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		map20_touch6()
	end
end


--_0cb21d:
map20_touch7=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then
		--_0cb370:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
		or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
		then return end

		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		_0cb37f()
	else
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		map20_touch6()
	end
end

_0cb37f=||do
	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
	then return end

	createObj(29)
	createObj(30)
	createObj(31)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	sortObjects()
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 3)
	end}
	dialog"Get out of here!\nIf you don't…"
	sleep(1/2)
	setScreenLocked(true)
	playSound(230)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 5)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	objSetSolid(29, true)
	objSetSolid(30, true)
	objSetSolid(31, true)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	sortObjects()
	setScreenLocked(false)
	setUserControl(true)
end

--_0cb230:
map20_touch6=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then return _0cb37f() end

	createObj(29)
	createObj(30)
	createObj(31)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	sortObjects()
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("Hey, lady…didn't you just bust in here wearing Magitek armor?", {bottomOfScreen=true})
	updateParty()
	objSetVisible(49, false)
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(14, true)
	sortObjects()
	setScreenLocked(true)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objSetSolid(14, false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog("BANON: Wait a sec!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("Get out of here!\nIf you don't…", {bottomOfScreen=true})
	sleep(1/2)
	playSound(230)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 6)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog("[EDGAR]: Hold on.\nI'm King [EDGAR] of Figaro…\nGUARD: Liar!!!", {bottomOfScreen=true})
	sleep(1/2)
	playSound(230)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 5)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"BANON: Aye yai yai…\n[EDGAR]: That kind of attitude is deadly!\nHe won't even listen!\n[CLEAR]\n[TERRA]: It's all my fault…"
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/2)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	sortObjects()
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
			sleep(1/15)
		end}
	end
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	partySetChars(4)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
	objSetSolid(29, true)
	objSetSolid(30, true)
	objSetSolid(31, true)
	objSetSolid(0, true)
	objSetSolid(4, true)
	objSetSolid(14, true)
	mapFlagSet(mapFlagIndex.Narshe_BanonGuard, true)
end

map20_start=||do
	if mapFlagGet(mapFlagIndex.localControl) then
		setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}, refresh=true}
		setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}, refresh=true}
	end

	if mapFlagGet(438) then return end

	objScript{objIndex=16, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(32/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=17, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(32/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 3, 3)
			sleep(32/15)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 4)
			objMove(objIndex, 1, 4)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 2)
			sleep(4/15)
		end
	end}
	objScript{objIndex=18, cb=|objIndex|do
		while true do
			sleep(48/15)
			objSetDir(objIndex, 1)
			sleep(48/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 2)
			sleep(16/15)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objSetDir(objIndex, 1)
			sleep(16/15)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objSetDir(objIndex, 1)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		end
	end}
	objScript{objIndex=19, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(48/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 2, 1)
			sleep(32/15)
			objAction(objIndex, 44, false)
			sleep(48/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 0, 1)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=20, cb=|objIndex|do
		while true do
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 1)
			sleep(64/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 5)
			sleep(48/15)
		end
	end}
	objScript{objIndex=21, cb=|objIndex|do
		while true do
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
			objSetDir(objIndex, 0)
			sleep(16/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 2)
			sleep(47/15)
		end
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		while true do
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 6)
			objSetDir(objIndex, 0)
			sleep(8/15)
			objSetDir(objIndex, 1)
			sleep(8/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objAction(objIndex, 44, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 44, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objMove(objIndex, 3, 6)
			objMove(objIndex, 2, 1)
			sleep(8/15)
		end
	end}
	objScript{objIndex=38, cb=|objIndex|do
		while true do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 7)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
			sleep(32/15)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 7)
			objMove(objIndex, 1, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		while true do
			sleep(16/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 5)
			objMove(objIndex, 2, 4)
			sleep(16/15)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 2)
		end
	end}
end

--_0cd1ef:
map20_npc0=map20_npc6:=||do
	dialog"I saw some Moogles walkin' with a sasquatch."
end

--_0cd1f3:
map20_npc1=||do
	dialog"Geothermal devices keep this town warm!"
end

--_0cd1f7:
map20_npc2=||do
	dialog"Moogles live deep within the mines!"
end

--_0cd1fb:
map20_npc3=||do
	dialog"We follow our Elder's advice!"
end

--_0cd1ff:
map20_npc4=||do
	dialog"So…magic really DOES exist!?"
end

--_0cd203:
map20_npc5=||do
	dialog"Magic?!\nPshaw! What nonsense!"
end

--_0cd207:
map20_npc18=||do
	if mapFlagGet(118) then
--_0cd211:
		dialog"Looks like war's a'comin'!"
	else
		dialog"Narshe is a neutral city.\nWe want no war here.\nBut that #@%!* Empire won't\nlisten…"
	end
end

--_0cd215:
map20_npc19=||do
	if mapFlagGet(118) then
		dialog"There's a sasquatch that lives inside the mine…or so I heard."
	else
		dialog"Figaro Castle can burrow under the desert, and take you to Kohlingen!"
	end
end

--_0cd223:
map20_npc20=||do
	if mapFlagGet(118) then
		dialog"Lone Wolf, the infamous thief, has been sighted here.\nAre my treasures safe?"
	else
		dialog"The house to the far right contains the treasures I've collected! Take them, before the Empire does!"
		dialog"Only one of them is locked. Now what do ya suppose is inside…?!"
	end
end

--_0cd231:
map20_npc21=||do
	if mapFlagGet(118) then
		dialog"Weapon and Armor shops are selling some new stuff for the coming war."
	else
		dialog"A glowing form soared off toward Figaro Castle.\nIt seemed almost…human."
	end
end

--_0cd23f:
map20_npc22=||do
	if mapFlagGet(118) then
		dialog"Can we harness the Esper's power? I think not…!"
	else
		dialog"Curse the day we dug up that Esper! That's what brought the Empire here!"
	end
end

--_0cd331:
map20_touch11=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	if not mapFlagGet(559) then map20_touch12() end
end

--_0cd34a:
map20_touch13=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	map20_touch12()
end

--_0cd35c:
map20_touch12=map20_touch14:=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	updateParty()
	SetPartyForCharFlag()
	partySetChars(255, 3)
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[SHADOW]: I've worn out my welcome…"
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 7)
	end}
	objSetVisible(3, false)
	sortObjects()
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	charSetParty(3, 0)
	deleteObj(3)
	sortObjects()
	mapFlagSet(mapFlagIndex.charAvailFlag_shadow, false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	RestoreParty()
	setScreenLocked(false)
end

--_0cd424:
map20_touch15=||do
	if not mapFlagGet(569) or mapFlagGet(570) then return end
	objSetSolid(41, false)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog("G'heh!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
	end}
	setUserControl(true)
	sleep(1)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
	end}
	objSetVisible(41, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.WoB_Narshe_LoneWolf, false)
	mapFlagSet(570, true)
	objSetSolid(41, true)
end

--_0cd456:
map20_touch16=map20_touch17:=map20_touch18:=||do
	if not mapFlagGet(570) or mapFlagGet(571) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(41)
	objSetSolid(41, false)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 13)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(41, true)
	sortObjects()
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(41, false)
	objSetSolid(41, true)
	mapFlagSet(571, true)
	sortObjects()
	setUserControl(true)
end

---------------- map23_ ----------------
-- Intro Cutscene Narshe North Cliff

-- used in a few places...
_0ad00f=||do
	for i=1,31 do
		changeBackgroundPalette{func=2, color=7, intensity=3}
	end
end

--_0cd4a8:
map23_touch0=||do
	if not mapFlagGet(572) or mapFlagGet(573) then return end
	createObj(26)
	objSetVisible(26, true)
	sortObjects()
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
	end}
	objSetVisible(26, false)
	sortObjects()
	mapFlagSet(573, true)
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_LoneWolfMog, true)
	createObj(28)
	createObj(27)
	objSetVisible(28, true)
	objSetVisible(27, true)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
	end}
	mapFlagSet(1603, false)
	setUserControl(true)
end

--_0cd4dd:
map23_touch1=||do
	if not mapFlagGet(573) or mapFlagGet(575) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map23_touch2() end
end

--_0cd4f1:
map23_touch3=||do
	if not mapFlagGet(573) or mapFlagGet(575) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map23_touch2()
end

--_0cd4fe:
map23_touch2=||do
	if not mapFlagGet(573) or mapFlagGet(575) then return end
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"Halt!\nDon't move or this one's dust…!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
	end}
	setUserControl(true)
	mapFlagSet(574, true)
	startTimer{duration=240, flags=2, cb=||do
		if not mapFlagGet(574) or mapFlagGet(575) then return end
		setUserControl(false)
		stopTimer(0)
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		for i=1,4 do
			objScript{objIndex=28, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
			end}
			objScript{objIndex=28, block=true, cb=|objIndex|do
				objAction(objIndex, 35, true)
			end}
		end
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("Kupo!!", {bottomOfScreen=true})
		objScript{objIndex=28, cb=|objIndex|do
			while true do
				objAction(objIndex, 26, false)
				sleep(1/15)
				objAction(objIndex, 13, true)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
				objAction(objIndex, 14, false)
				sleep(1/15)
			end
		end}
		dialog("G'heh!\nGot a wild one, here…!\nUwaaa!", {bottomOfScreen=true})
		sleep(6/4)
		objSetSolid(27, false)
		objSetSolid(28, false)
		objScript{objIndex=27, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetDir(objIndex, 3)
			objSetSpeed(objIndex, 4)
			objJump(objIndex)
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 0)
			objDisableAnimation(objIndex)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objAction(objIndex, 31, false)
			objSetSpeed(objIndex, 4)
			objJump(objIndex)
			objMove(objIndex, 3, 4)
			objAction(objIndex, 9, false)
			objDisableAnimation(objIndex)
		end}
		playSound(187)
		shakeScreen(243)
		sleep(1)
		dialog("\n[TAB 5]Grrrr…\n[TAB 5]You'll never get this\n[TAB 5]“Gold Hairpin”![END]Ku", {hideBG=true,bottomOfScreen=true})
		mapFlagSet(mapFlagIndex.Narshe_Cliffs_BlockedBridge, true)
		createObj(29)
		objSetVisible(29, true)
		sortObjects()
		mapFlagSet(575, true)
		objSetSolid(27, true)
		objSetSolid(28, true)
		setUserControl(true)
	end}
end

--_0cd523:
map23_touch4=map23_touch5:=map23_touch6:=||do
	if mapFlagGet(575) then return end
	stopTimer(0)
	setUserControl(true)
end

--_0cd594:
map23_npc11=||do
	if not mapFlagGet(575) then return end
	dialog"Took the treasure from Lone Wolf, the pickpocket!\n[CLEAR]\n\n[TAB 6]Got “Gold Hairpin”![END]"
	sleep(1/2)
	giveItem(205)
	dialog("\n\n\nKupo…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	playSound(186)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 8)
	end}
	objSetVisible(28, false)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	dialog"WOLF: Hmmm…if this is how it's gonna be then…take this!"
	objSetSolid(27, false)
	playSound(186)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	objSetVisible(27, false)
	sortObjects()
	objSetVisible(29, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_LoneWolfMog, false)
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_BlockedBridge, false)
	objSetSolid(27, true)
	setUserControl(true)
end

--_0cd5df:
map23_npc12=||do
	if not mapFlagGet(575) then return end
	charResetStats(10, 10)
	createObj(10)
	objSetSprite(10, 10)
	objSetPal(10, 5)
	mapFlagSet(762, true)
	mapFlagSet(746, true)
	sortObjects()
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		sleep(6/15)
	end}
	mapFlagSet(mapFlagIndex.songOverride, true)
	playSong(49)
	dialog"Thankupo!"
	sleep(1/2)
	for i=1,6 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"Can you talk?!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,12 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	objSetVisible(49, false)
	objSetVisible(27, false)
	objSetVisible(16, false)
	sortObjects()
	_0ad00f()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	dialog("Human-loving, fast-talking,\nstreet-smart, SLAM-dancing…\nMoogle…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
	end}
	setScreenLocked(false)
	charSetName(10, 10)
	charNameChange(10)
	createObj(16)
	createObj(27)
	objSetVisible(49, true)
	objSetVisible(27, true)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	fadeIn()
	waitForFade()
	_0ad015()
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"That old psycho, Ramuh, came to me in a dream and told me to be expectin' you!\n[CLEAR]\nAnd now… [PAUSE] I'm… [PAUSE]\ngonna join your party!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(6/4)
	dialog"WOLF: Hmmm…if this is how it's gonna be then…take this!"
	objSetSolid(27, false)
	playSound(186)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	objSetVisible(27, false)
	sortObjects()
	objSetSolid(27, true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 4)
	end}
	sleep(2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"I'll wait in the airship, kupo!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(1)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 2)
	end}
	objSetVisible(28, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.songOverride, false)
	mapFlagSet(671, true)
	objSetVisible(29, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_LoneWolfMog, false)
	mapFlagSet(mapFlagIndex.Narshe_Cliffs_BlockedBridge, false)
	setUserControl(true)
end

---------------- map30_ ----------------
-- Narshe Indoors

-- narshe maps start...
map24_start=map25_start:=map26_start:=map27_start:=map28_start:=map29_start:=map30_start:=||do
	if mapFlagGet(460) then return end
	if mapFlagGet(164) then
--_0c3969:
		playSong(79)
	else
		playSong(23)
	end
end

-- called from map30_npc25, map291_touch0, etc etc
_0c9ae0=||do
	for i=1,20 do
		changeBackgroundPalette{func=0, color=4, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=1, color=4, intensity=3}
	end
end

-- called by map115_npc0, map278_npc0, _0b9aae, map156_touch12=map156_touch13:=map156_touch14:=map156_touch15:=map156_touch16:=map156_touch17:=map156_touch18, etc...
_0ad015=||do
	for i=1,31 do
		changeBackgroundPalette{func=3, color=7, intensity=3}
	end
end

map30_npc25=||do
	if mapFlagGet(184) then
		dialog"“Cursed Shld”…\nIf we could break its curse.\nImagine its defensive power!"
	else
		dialog"Cough…\nTake…this…"
		sleep(1/2)
		playSound(103)
		_0c9ae0()
		dialog"“Cursed Shld”…\nIf we could break its curse.\nImagine its defensive power!"
		mapFlagSet(184, true)
		giveItem(102)
	end
end

map30_touch2=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x12, 0x18}, useStartEvent=true}
end
map30_touch3=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x31, 0x0e}, useStartEvent=true}
end
map30_touch4=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x35, 0x08}, useStartEvent=true}
end
map30_touch5=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x34, 0x27}, useStartEvent=true}
end
map30_touch6=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x20, 0x12}, useStartEvent=true}
end

map30_npc22=||do
	dialog"NARSHE'S ELDER: Our battle lies before us. We must make ourselves ready."
end
map30_npc23=||do
	dialog"BANON: Get the Espers to understand, and we can bring this war to a screeching halt.\n[CLEAR]\n[TERRA]…\nI know you can do this…"
end
map30_npc24=||do
	dialog"ARVIS: The sealed gate stands at the eastern edge of the Empire.\n[CLEAR]\nThere's a base there, but somehow we'll have to slip through…"
end

map30_npc1=map30_npc5:=map30_npc6:=map30_npc7:=map30_npc8:=map30_npc9:=map30_npc10:=||do
	SetCharFlagForDir()
	charSwitch{
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				objSetDir(objIndex, 1)
			end}
		end},
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 3)
				objSetDir(objIndex, 1)
			end}
		end},
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objSetDir(objIndex, 1)
			end}
		end},
	}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	if mapFlagGet(1) then
--_0ca274:
		dialog"OLD MAN: Make your way out through the mines! I'll keep these brutes occupied!"
		return
	end
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objSetSolid(17, false)
	dialog"GIRL: Where am I…?"
	sleep(1/2)
	pixelateScreen(15)
	sleep(1/2)
	dialog"OLD MAN: Whoa!\nAnd I only just removed the crown!\n\n[CLEAR]\nGIRL: …head…hurts…"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	for i=1,3 do
		pixelateScreen(15)
		sleep(1/2)
	end
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	createObj(20)
	objSetVisible(20, true)
	sortObjects()
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	dialog"OLD MAN: Easy! This is a Slave Crown. The others had complete control over you while you were wearing it."
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(8/15)
	end}
	dialog"GIRL: I can't remember a thing…\nOLD MAN: Don't worry.\nIt'll all come back to you…in time, that is.\n[CLEAR]\n………"
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(8/15)
	end}
	for i=1,3 do
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
			sleep(1/15)
		end}
	end
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(4/15)
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	objSetVisible(17, false)
	objSetVisible(20, false)
	sortObjects()
	_0ad00f()
	dialog("A mysterious young woman, controlled by the Empire, and born with the gift of magic……", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	charSetName(0, 0)
	charNameChange(0)
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 29)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(17, true)
	sortObjects()
	fadeIn()
	waitForFade()
	_0ad015()
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1/2)
	dialog"My name.\n…is…[TERRA]…\n[CLEAR]\nOLD MAN: Impressive!\nI've never heard of anyone recovering this fast…!"
	sleep(1)
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=19, zUpper=true, dir=3, pos={0x32, 0x0f}, noFadeIn=true}
	objSetVisible(0, false)
	fadeIn(8)
	waitForFade()
	sleep(6/4)
	createObj(18)
	createObj(19)
	createObj(16)
	createObj(17)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 22)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 23)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 7)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(4/15)
	end}
	sleep(1)
	playSound(151)
	sleep(1/4)
	playSound(151)
	sleep(1)
	playSound(151)
	sleep(1/4)
	playSound(151)
	sleep(1/4)
	playSound(151)
	objWaitFor(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 22)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 23)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objSetSolid(16, false)
	objSetSolid(17, false)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 7)
		sleep(4/15)
	end}
	playSound(230)
	sleep(1/4)
	playSound(230)
	sleep(1/4)
	playSound(230)
	dialog"SOLDIER: Open up!\nGive us back the girl and the Empire's Magitek Armor!!"
	objSetSolid(16, true)
	objSetSolid(17, true)
	setMap{mapIndex=30, zUpper=true, dir=3, pos={0x3f, 0x1d}, noFadeIn=true}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 29)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(17, true)
	sortObjects()
	fadeIn()
	waitForFade()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	playSound(44)
	setMapLayer{layer=1, x=66, y=33, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 6)
	end}
	playSound(230)
	sleep(1/4)
	playSound(230)
	sleep(1/4)
	playSound(230)
	dialog"SOLDIER: Open this door!\nWe want that girl!\nShe's an officer of the Empire!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 6)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	dialog"[TERRA]: Empire…?\nMagitek Armor…?"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
	end}
	dialog"OLD MAN: Look,\nI have to get you out of here!\nI don't have time to explain!"
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		sleep(4/15)
	end}
	setScreenLocked(false)
	dialog"OLD MAN: Over here!"
	setUserControl(true)
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 7)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	mapFlagSet(1541, false)
	mapFlagSet(1542, false)
	mapFlagSet(1544, true)
	objSetVisible(18, false)
	sortObjects()
	mapFlagSet(1, true)
	objSetSolid(17, true)
	mapFlagSet(460, false)
end

map30_npc2=map30_npc3:=map30_npc4:=||do
	if mapFlagGet(1) then
--_0ca268:
		playSound(230)
		sleep(1/4)
		playSound(230)
		sleep(1/4)
		playSound(230)
		dialog"SOLDIER: Open this door!\nWe want that girl!\nShe's an officer of the Empire!"
	else
		dialog"Locked."
	end
end

map30_touch0=||do
	if mapFlagGet(164) then return end
	if not mapFlagGet(25) or mapFlagGet(33) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 55, 31)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	SetPartyForCharFlag()
	setScreenLocked(true)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objSetSolid(14, false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	dialog"ARVIS: Banon! King [EDGAR]!\n…and [TERRA]!!!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	dialog"BANON: Arvis!\nWhat's happening here in Narshe?\n[CLEAR]\nARVIS: The town's neutral.\nI've tried to get the people to side with the Returners, but…\n[CLEAR]\nAnyway, why on earth have you come here?"
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[EDGAR]: First, how are your people doing?\n[CLEAR]\nARVIS: They all went…slightly berserk when the Esper was discovered."
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"BANON: We believe this young woman is our only hope of reaching out to that Esper.\n[CLEAR]\nARVIS: My people are dying to know what the Esper looks like.\n[CLEAR]\nMaybe [TERRA] can help restore some order to our town…?"
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(6/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"[EDGAR]: That Esper is either going to save us…or dig us an early grave…"
	sleep(1)
	objSetSolid(0, true)
	objSetSolid(4, true)
	objSetSolid(14, true)
	fadeOut(4)
	waitForFade()
	mapFlagSet(33, true)
	mapFlagSet(1577, false)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	setScreenLocked(false)
	mapFlagSet(811, false)
	mapFlagSet(812, false)
	mapFlagSet(813, false)
	_0aad4c()
end

-- "choose a scenerio, kupo!"
-- called by map30_touch0, map70_touch0, map114_touch3, map187_npc0
_0aad4c=||do
	waitForFade()
	mapFlagSet(460, false)
	fadeOutSong{speed=208}
	charSetName(13, 28)
	charResetStats(13, 28)
	createObj(13)
	objSetSprite(13, 10)
	objSetPal(13, 5)
	objSetVisible(13, true)
	charSetParty(0, 0)
	charSetParty(13, 1)
	charSetParty(14, 0)
	charSetParty(4, 0)
	charSetParty(1, 0)
	charSetParty(6, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	deleteObj(0)
	deleteObj(14)
	deleteObj(4)
	deleteObj(1)
	deleteObj(6)
	deleteObj(5)
	deleteObj(2)
	deleteObj(11)
	setMap{mapIndex=9, zUpper=true, dir=2, pos={0x08, 0x06}, noFadeIn=true}
	if mapFlagGet(33) and mapFlagGet(30) and mapFlagGet(68) then
--_0aadb9:
		objSetVisible(49, false)
		objSetVisible(21, false)
		fadeIn()
		sleep(16/4)
		dialog("\nThe three have reached Narshe,\nand a decisive battle is about to\ntake place…", {hideBG=true})
		sleep(2)
		_0cb4da()
		return
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 3)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(49, true)
	fadeIn()
	waitForFade()
	if not mapFlagGet(33) or mapFlagGet(30) or mapFlagGet(68) then
		dialog"[EDGAR] and [TERRA] race toward Narshe while protecting Banon…\n[CLEAR]\n…but what about [SABIN], who was swallowed by the raging waters…?\nAnd…\n[CLEAR]\n…how is [LOCKE] faring, after having penetrated the Empire's defenses in South Figaro…\n[CLEAR]\nIs all going according to plan…?"
	end
	sleep(1/2)
	dialog"\n   Choose a scenario…kupo!"
end

-- narshe elder talks
-- "ELDER: I understand all of it… Except…\nHow can WE be encouraging bloodshed?\n[CLEAR]\nARVIS: I never said…that!\nELDER: Something like it."
_0cb4da=||do
	setMap{mapIndex=30, dir=2, pos={0x6c, 0x11}, noFadeIn=true}
	spcInterrupt(0xff0180)
	playSong(23)
	mapFlagSet(460, true)
	mapFlagSet(700, true)
	deleteObj(13)
	createObj(0)
	createObj(4)
	createObj(14)
	createObj(5)
	createObj(2)
	createObj(11)
	createObj(1)
	createObj(6)
	sortObjects()
	charSetParty(0, 1)
	charSetParty(13, 0)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 255, 255, 255)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 20)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 107, 19)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(14, true)
	sortObjects()
	RestoreParty()
	createObj(17)
	createObj(21)
	createObj(22)
	createObj(23)
	createObj(24)
	createObj(25)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 109, 19)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(17, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	objSetVisible(25, true)
	fadeIn(4)
	waitForFade()
	sleep(2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"ELDER: I understand all of it… Except…\nHow can WE be encouraging bloodshed?\n[CLEAR]\nARVIS: I never said…that!\nELDER: Something like it."
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	sleep(1/2)
	dialog"BANON: Ha! He's right you know!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"ARVIS: Banon!\nBANON: Our blood will spill because of you."
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"BANON: Emperor Gestahl's racing to acquire Magitek power. He's set his sights on the Esper that was found here!\n[CLEAR]\nThe increased use of magitek power'll surely lead to global destruction…"
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(2)
	dialog"ELDER: The War of the Magi…"
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"The mythical battle that set mankind back a thousand years…\nCan this really be happening?\n[CLEAR]\nELDER: People will never learn…"
	sleep(2)
	playSound(44)
	sleep(1/2)
	dialog"[SABIN]: Brother!"
	sleep(1/2)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 110, 25)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 110, 26)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 110, 27)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(11, true)
	sortObjects()
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	dialog"[EDGAR]: [SABIN]!\nYou're all right!"
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Who's with you?"
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CYAN]: I'm [CYAN],\nretainer to the lord of Doma!"
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 30, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[GAU]: [GAU]…GAU!"
	sleep(1)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(3/4)
	dialog"[SABIN]: The people of Doma were wiped out by the Empire."
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(6/4)
	dialog"[CYAN]: Kefka poisoned…everyone."
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"ELDER: Barbaric!"
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog"BANON: Elder!\n[CLEAR]\nELDER: But…that was only because Doma was collaborating with the Returners!\nIf we make that mistake."
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(2)
	playSound(44)
	sleep(1/2)
	dialog"[LOCKE]: That's nonsense!!"
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
		sleep(2/15)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 110, 25)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 110, 26)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(1, true)
	objSetVisible(6, true)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		sleep(6/15)
	end}
	dialog"[TERRA]: [LOCKE]!\n[LOCKE]: The Empire's poised to attack Narshe right now!\n[EDGAR]: What?!"
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog"BANON: [LOCKE].\nWhere'd you hear that?\n[CLEAR]\n[LOCKE]: [CELES], here, was one of the Empire's generals…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog"[CYAN]: Grrr!\nI knew she seemed familiar.\nSir [GAU], out of my way!"
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 109, 20)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objSetPos(objIndex, 108, 19)
	end}
	playSound(219)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	for i=1,7 do
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
		sleep(8/15)
	end}
	dialog"[CYAN]: This's General [CELES]! She torched Maranda! She's an Imperial spy! Now, stand aside!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
		objAction(objIndex, 14, false)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: WAIT!\n[CELES] has joined the Returners! She's fighting with us, now!\n[CLEAR]\n[CYAN]: But…!\n[LOCKE]: I promised I'd protect her. I WILL NOT back out on my word."
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[EDGAR]: [LOCKE]…\nAre you still thinking about…\nthat?"
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[TERRA]: I was also an Imperial soldier.\n[CYAN]: WHAT!!"
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	dialog"[EDGAR]: The Empire's evil.\nBut not ALL of its citizens are!"
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 16, false)
	end}
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[SABIN]: Oh, this is…"
	sleep(11/4)
	createObj(26)
	objSetVisible(26, true)
	sortObjects()
	objScript{objIndex=4, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	dialog"Emergency!!\nThe Empire cometh!!"
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	fadeOutSong{speed=64}
	fadeOut(4)
	waitForFade()
	sleep(6/4)
	mapFlagSet(1553, true)
	setMap{mapIndex=56, dir=0, pos={0x10, 0x27}, noFadeIn=true}
	fadeInSong{song=28, speed=64}
	sleep(6/4)
	objSetVisible(49, false)
	objSetVisible(0, false)
	objSetVisible(4, false)
	objSetVisible(14, false)
	objSetVisible(5, false)
	objSetVisible(2, false)
	objSetVisible(11, false)
	objSetVisible(1, false)
	objSetVisible(6, false)
	objSetVehicle(17, 2, true)
	objSetVehicle(19, 2, true)
	objSetVehicle(21, 2, true)
	objSetVehicle(28, 2, true)
	fadeIn(4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	dialog"KEFKA: I don't care what you do here, JUST GET ME THAT ESPER!!"
	sleep(6/4)
	dialog"SOLDIER: Lord Kefka!\nThere're civilians here.!\nKEFKA: Exterminate everyone!\n[CLEAR]\nSOLDIER: But Narshe is neutral…\nKEFKA: Idiot!!"
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		repeat
			objAction(objIndex, 31, false)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 24, false)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
		until false
	end}
	dialog"KEFKA: Read my lips!!\nDispose of any who oppose us!\nMarch!"
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objEnableAnimation(objIndex)
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	sleep(2)
	fadeOut(2)
	waitForFade()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	setMap{mapIndex=30, dir=2, pos={0x6c, 0x11}, noFadeIn=true}
	mapFlagSet(1553, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 255, 255, 255)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 111, 16)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 20)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 18)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 109, 18)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 109, 17)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 110, 17)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 111, 18)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 111, 19)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	createObj(0)
	createObj(4)
	createObj(14)
	createObj(5)
	createObj(2)
	createObj(11)
	createObj(1)
	createObj(6)
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(14, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(11, true)
	objSetVisible(1, true)
	objSetVisible(6, true)
	sortObjects()
	createObj(17)
	createObj(21)
	createObj(22)
	createObj(23)
	createObj(24)
	createObj(25)
	createObj(26)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 17)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 107, 18)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 105, 17)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetPos(objIndex, 105, 18)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetPos(objIndex, 105, 19)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetPos(objIndex, 106, 17)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetPos(objIndex, 106, 19)
		objSetDir(objIndex, 1)
	end}
	objSetVisible(17, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	objSetVisible(25, true)
	objSetVisible(26, true)
	sortObjects()
	fadeIn(8)
	waitForFade()
	dialog"ELDER: We really have no choice.\nLet's make ready for war!"
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"BANON: They're after the Esper.\nELDER: We moved it into the hills."
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Then we're going up after it!"
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 45, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	setMap{mapIndex=19, dir=2, pos={0x17, 0x14}, noFadeIn=true}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	partySetChars(0, 255, 255, 255)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 21)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 22)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 23)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 24)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 19)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 18)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(11, true)
	objSetVisible(1, true)
	objSetVisible(6, true)
	sortObjects()
	objSetSolid(6, false)
	objSetSolid(4, false)
	objSetSolid(0, false)
	objSetSolid(5, false)
	objSetSolid(2, false)
	objSetSolid(11, false)
	objSetSolid(1, false)
	fadeIn(4)
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 2, 7)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 2, 5)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	sleep(6/4)
	dialog"[EDGAR]: [LOCKE] has a complicated past. I wouldn't go thinking he's fallen for you or something! [SLEEP 11][KEYPRESS][END]"
	dialog"[CELES]: I'm a soldier, not some love-starved twit!\n[EDGAR]: Cold as ice.… [SLEEP 11][KEYPRESS][END]"
	objWaitFor(1)
	setMap{mapIndex=21, dir=0, pos={0x15, 0x13}, noFadeIn=true}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	partySetChars(0, 255, 255, 255)
	setScreenLocked(true)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 26)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 27)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 28)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 29)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 30)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 31)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 32)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(11, true)
	objSetVisible(1, true)
	objSetVisible(6, true)
	sortObjects()
	fadeIn(4)
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 4)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[CELES]: So, you were born with the power of magic!?\nIsn't it a lovely gift…\n[CLEAR]\n[TERRA]: You…can use magic, too?\n\n[CLEAR]\n[CELES]: When I was a baby I was artificially infused with magic, and raised as a Magitek Knight.\n[CLEAR]\n[TERRA]: Have you…loved anyone?\n[CELES]: ???\nWhat's that supposed to mean?!"
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	setMap{mapIndex=21, dir=0, pos={0x22, 0x09}, noFadeIn=true}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	partySetChars(0, 255, 255, 255)
	setScreenLocked(true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 35, 6)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 7)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 9)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 10)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 33, 11)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 32, 11)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(11, true)
	objSetVisible(1, true)
	objSetVisible(6, true)
	sortObjects()
	fadeIn(4)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[CYAN]: Don't think for a moment I trust you!\n[CELES]: Fine. Use your own eyes, then decide."
	sleep(1/2)
	fadeOutSong{speed=128}
	fadeOut(4)
	objScript{objIndex=2, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
	end}
	waitForFade()
	objSetVisible(1, false)
	objSetVisible(4, false)
	objSetVisible(5, false)
	objSetVisible(2, false)
	objSetVisible(6, false)
	objSetVisible(11, false)
	objSetVisible(14, false)
	deleteObj(14)
	sortObjects()
	setMap{mapIndex=22, dir=2, pos={0x14, 0x09}, noFadeIn=true}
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
	setScreenLocked(false)
	charSetParty(1, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	charSetParty(6, 0)
	sortObjects()
	mapFlagSet(69, true)
	fadeInSong{song=57, speed=112, altStart=true}
	fadeIn(4)
	waitForFade()
	RestoreParty()
	mapFlagSet(449, true)
	objSetSolid(6, true)
	objSetSolid(4, true)
	objSetSolid(0, true)
	objSetSolid(5, true)
	objSetSolid(2, true)
	objSetSolid(11, true)
	objSetSolid(1, true)
	setUserControl(true)
end

---------------- map39_ ----------------
-- Narshe South Exterior Intro

map39_touch3=||do
	if mapFlagGet(305) then return end
	createObj(16)
	createObj(17)
	createObj(18)
	createObj(19)
	sortObjects()
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 30)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 29)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 28)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 27)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	dialog"GUARD: We must defend the mines!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	eventBattle{eventBattleOptionsIndex=4, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(305, true)
	setUserControl(true)
end

map39_touch1=||do
	if mapFlagGet(299) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map39_touch0()
end

map39_touch2=||do
	if mapFlagGet(299) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	map39_touch0()
end

map39_touch0=||do
	if mapFlagGet(299) then return end
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVehicle(0, 2, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	createObj(14)
	createObj(15)
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 22)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 22)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"WEDGE: According to our source, the frozen Esper was found in a new mine shaft.\n…Maybe this one."
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objSetSolid(14, true)
	objSetSolid(15, true)
	mapFlagSet(299, true)
end

---------------- map41_ ----------------
-- Narshe Mines Intro

--_0c9e23:
map41_touch0=||do
	if mapFlagGet(300) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(14, 15, 0, 255)
	objSetVehicle(14, 2, true)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(14, true)
	createObj(15)
	objSetSolid(0, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 42, 9)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 42, 9)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(0, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(0, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"VICKS: I'll handle this.\nStand back!"
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
	end}
	setMapLayer{layer=1, x=41, y=5, w=3, h=4, data={17, 13, 17, 17, 146, 17, 146, 146, 146, 146, 146, 146}}
	setMapLayer{layer=2, x=41, y=5, w=3, h=3, data={28, 135, 12, 135, 135, 28, 146, 146, 146}}
	playSound(25)
	refreshMapLayerChanges()
	shakeScreen(243)
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVisible(14, false)
	objSetVisible(15, false)
	sortObjects()
	objSetSolid(0, true)
	objSetSolid(15, true)
	mapFlagSet(300, true)
end

--_0c9ef2:
map41_start=||do
	if not mapFlagGet(300) then
		setMapLayer{layer=1, x=41, y=5, w=3, h=4, data={29, 13, 13, 150, 146, 12, 91, 91, 91, 17, 17, 17}, refresh=true}
		setMapLayer{layer=2, x=41, y=5, w=3, h=4, data={95, 95, 95, 95, 95, 95, 146, 146, 146, 146, 146, 146}, refresh=true}
	end
	if mapFlagGet(1) then return end
	objSetVehicle(0, 2, true)
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
end

map41_touch1=||do
	if mapFlagGet(1) then return end
	setMap{mapIndex=39, dir=2, pos={0x1f, 0x16}}
end

map41_touch2=||do
	if mapFlagGet(309) then return end
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"GUARD: We won't hand over the Esper!!"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objSetVisible(16, false)
	sortObjects()
	dialog"GUARD: Whelk! Get them!"
	mapFlagSet(700, false)
	eventBattle{eventBattleOptionsIndex=64, background=63}
	PostBattle()
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	mapFlagSet(309, true)
end

---------------- map42_ ----------------
-- Narshe Tritoch Mines Intro

-- used by map42_touch0 when you find Tritoch
-- and by map22_npc0, map24_npc2, map331_npc0 etc
_0c9ad5=||do
	for i=1,20 do
		changeBackgroundPalette{func=0, color=1, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=1, color=1, intensity=3}
	end
end

map42_touch0=||do
	if mapFlagGet(1) then return end
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVehicle(0, 2, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	createObj(14)
	createObj(15)
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 87, 12)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 87, 12)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=0, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
	end}
	sleep(2)
	dialog("This is the frozen Esper…", {bottomOfScreen=true})
	sleep(1)
	playSound(103)
	_0c9ad5()
	sleep(1/2)
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(103)
	_0c9ad5()
	sleep(1/2)
	disableFixedColorMath()
	playSound(103)
	for i=1,28 do
		changeBackgroundPalette{func=0, color=1, intensity=3}
	end
	sleep(2)
	playSong(0)
	mapFlagSet(460, true)
	sleep(1/4)
	eventBattle{eventBattleOptionsIndex=77, background=63, noSound=true, noBlur=true}
	objSetSolid(14, true)
	objSetSolid(15, true)
	objRemoveStatus(14, 0x0000)
	objRemoveStatus(15, 0x0000)
	objRemoveStatus(0, 0x0000)
	objIncHP(0, math.huge)
	objIncMP(0, math.huge)
	giveItem(246)
	giveItem(246)
	mapFlagSet(449, false)
	objSetVehicle(0, 0, false)
	objSetVehicle(14, 0, false)
	objSetVehicle(15, 0, false)
	objSetVisible(14, false)
	objSetVisible(15, false)
	sortObjects()
	charSetParty(14, 0)
	charSetParty(15, 0)
	deleteObj(14)
	deleteObj(15)
	sortObjects()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	setScreenLocked(false)
	setMap{mapIndex=30, zUpper=true, dir=3, pos={0x3d, 0x1d}, noFadeIn=true}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 2)
	end}
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	sleep(2)
	fadeIn(1)
	waitForFade()
	fadeInSong{song=5, speed=0, altStart=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	playSound(44)
	setMapLayer{layer=1, x=66, y=33, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 2)
	end}
end

---------------- map244_ ----------------
-- Vector Ziggurat Roof

-- used in a few vector maps for talking to soldiers
--_0c88bf:
_0c88bf=||do
	for i=0,23 do
		local flag = i == 0 and 335 or 511 + i
		if not mapFlagGet(flag) then
			mapFlagSet(flag, true)
			vars[0] += 1
			-- TODO I don't really know if vars[0] holds the # of people talked to...
			dialog("         "..vars[0].." person[END]", {hideBG=true})
			return
		end
	end
end

--_0c86eb:
map244_npc20=||do
	dialog"Kefka's scum…\nIt serves him right!"
	if mapFlagGet(544) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(544, true)
end -- return

--_0c86ff:
map244_npc21=||do
	dialog"My whole family was lost in the war…"
	if mapFlagGet(545) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(545, true)
end -- return

--_0c8713:
map244_npc22=||do
	dialog"The war ended before we could use this machine…"
	if mapFlagGet(546) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(546, true)
end -- return

--_0c8727:
map244_npc23=||do
	dialog"Kefka's in jail!"
	if mapFlagGet(547) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(547, true)
end -- return

--_0c87a6:
map244_npc24=||do
	dialog"You're not wanted!"
	if mapFlagGet(549) then return end
	_0c88bf()
	mapFlagSet(549, true)
end -- return

--_0c92b1:
map244_npc25=||do
	dialog"MAJESTY: General Leo's waiting in Albrook. Please head for Crescent Island and look for the Espers…"
end -- return

return env
