local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
---------------- Start ----------------

-- Narshe Intro, aka map #19...
-- _0c9a4f
local StartNarsheIntro=||do
	setMap{mapIndex=19, dir=0, pos={0x26, 0x3a}, noFadeIn=true, async=true}
	sleep(1/2)
	fadeInSong(57, 32, true)
	eventFlagSet(eventFlagIndex.songOverride, false)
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

	eventFlagSet(eventFlagIndex.disableSprintShoes, true)
end



-- "Long ago..."
--_0c985b
local Prologue=||do
	eventFlagSet(eventFlagIndex.songOverride, true)
	playSong(0)
	setMap{mapIndex=23, dir=2, pos={0x12, 0x19}, noFadeIn=true, async=true}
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
	eventFlagSet(eventFlagIndex.Narshe_GuardsAtFrontEntrance, true)	-- wait if there's only 768 map flags, and only 1024 npc flags ... is this a npc flag?
	setMap{mapIndex=20, dir=2, pos={0x26, 0x36}, noFadeIn=true, useStartEvent=true, async=true}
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
	setMap{mapIndex=244, dir=2, pos={0x07, 0x1b}, noFadeIn=true, async=true}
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
	-- notice that in the vanilla game, the fade-out coincides with the dialog close
	-- (such that you don't see the dialog close, it just fades out and fades in)
	-- so that means sleep(2) + fadeIn(2) + sleep(27/4) + sleep(48/4) + fadeOut(8) == dialog-sleep 255
	-- (unless dialog-sleep-255 is a special code for "close on fade-out" or something...)
	objWaitFor(48)
	eventFlagSet(eventFlagIndex.Narshe_GuardsAtFrontEntrance, false)

	-- Narshe Cliff Intro:
	setMap{mapIndex=18, dir=0, pos={0x0b, 0x07}, noFadeIn=true, async=true}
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
	fadeInSong(57, 32, true)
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
	dialog"VICKS: There's the town…[KEYPRESS 24][KEYPRESS][CLEAR]WEDGE: Hard to believe an Esper's been found intact there, 1000 years after the War of the Magi…[KEYPRESS 24][KEYPRESS][END]V"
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
	dialog"VICKS: And this woman, this…sorcerer. Why's she here?[KEYPRESS 24][KEYPRESS][CLEAR]I heard she fried 50 of our Magitek Armored soldiers in under 3 minutes.[KEYPRESS 24][KEYPRESS][END]W"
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
	fadeOutSong(160)
	fadeOut(2)
	waitForFade()
	sleep(2)
	setScreenLocked(false)
	spcInterrupt(0xff0082)
end

--_0a5e33
M.GameStart=||do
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

		eventFlagSet(eventFlagIndex.charInit_terra, true)		-- "Terra initialized" ... etc for following bits and following characters
		eventFlagSet(eventFlagIndex.charAvail_terra, true)		-- "Terra available" ... etc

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
		objStatusOr(0, 0x0008)
		objStatusOr(14, 0x0008)
		objStatusOr(15, 0x0008)

		eventFlagSet(eventFlagIndex.WoBFigaroCastleIsEast, true)
		eventFlagSet(eventFlagIndex.rareItem_pendant, true)

		setParentMap{mapIndex=0, dir=0, pos={84, 33}}

		if eventFlagGet(eventFlagIndex.atLeastOneSaveGame) then
			loadGame()
			if eventFlagGet(eventFlagIndex.atLeastOneSaveGame) then
				restoreGame()
				return
			end
			eventFlagSet(eventFlagIndex.gotoNarsheAfterMagitekMarch, true)
		end

--_0a5e8e
		Prologue()

		-- play the credits while showing the magitek walking in the snow
		cutscene"intro"

		if not eventFlagGet(eventFlagIndex.gotoNarsheAfterMagitekMarch) then break end
	until eventFlagGet(eventFlagIndex.atLeastOneSaveGame)

	if eventFlagGet(eventFlagIndex.gotoNarsheAfterMagitekMarch) then
		loadGame()
		if eventFlagGet(eventFlagIndex.atLeastOneSaveGame) then
			restoreGame()
			return
		end
	end

	StartNarsheIntro()
end

return M
