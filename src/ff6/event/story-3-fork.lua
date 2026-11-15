local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- 3-way story fork scripts

local commonEvents = require 'ff6.event.common'
local RestoreParty = commonEvents!.RestoreParty

-- "choose a scenario, kupo!"
-- called by map30_touch0, map70_touch0, map114_touch3, map187_npc0
--_0aad4c
M.ChooseAScenarioKupo=||do
	waitForFade()
	eventFlagSet(460, false)
	fadeOutSong(208)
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
	setMap{mapIndex=9, zUpper=true, dir=2, pos={0x08, 0x06}, noFadeIn=true, async=true}

	-- I'm guessing these are flags for scenerios 1,2,3 being finished...
	if not eventFlagGet(33)
	or not eventFlagGet(30)
	or not eventFlagGet(68)
	then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetPos(objIndex, 8, 3)
			objSetDir(objIndex, 2)
		end}
		objSetVisible(49, true)
		fadeIn()
		waitForFade()
		if not eventFlagGet(33) or eventFlagGet(30) or eventFlagGet(68) then
			dialog"[EDGAR] and [TERRA] race toward Narshe while protecting Banon…[CLEAR]…but what about [SABIN], who was swallowed by the raging waters…?\nAnd…[CLEAR]…how is [LOCKE] faring, after having penetrated the Empire's defenses in South Figaro…[CLEAR]Is all going according to plan…?"
		end
		sleep(1/2)
		dialog"\n   Choose a scenario…kupo!"
		return
	end

	-- from here on out where the 3 stories join:

--_0aadb9:
	objSetVisible(49, false)
	objSetVisible(21, false)
	fadeIn()
	sleep(16/4)
	dialog("\nThe three have reached Narshe,\nand a decisive battle is about to\ntake place…", {hideBG=true})
	sleep(2)

	-- narshe elder talks
	-- "ELDER: I understand all of it… Except…\nHow can WE be encouraging bloodshed?[CLEAR]ARVIS: I never said…that!\nELDER: Something like it."
	--_0cb4da
	setMap{mapIndex=30, dir=2, pos={0x6c, 0x11}, noFadeIn=true}
	spcInterrupt(0xff0180)
	playSong(23)
	eventFlagSet(460, true)
	eventFlagSet(700, true)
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
	dialog"ELDER: I understand all of it… Except…\nHow can WE be encouraging bloodshed?[CLEAR]ARVIS: I never said…that!\nELDER: Something like it."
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
	dialog"BANON: Emperor Gestahl's racing to acquire Magitek power. He's set his sights on the Esper that was found here![CLEAR]The increased use of magitek power'll surely lead to global destruction…"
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
	dialog"The mythical battle that set mankind back a thousand years…\nCan this really be happening?[CLEAR]ELDER: People will never learn…"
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
	dialog"BANON: Elder![CLEAR]ELDER: But…that was only because Doma was collaborating with the Returners!\nIf we make that mistake."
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
	dialog"BANON: [LOCKE].\nWhere'd you hear that?[CLEAR][LOCKE]: [CELES], here, was one of the Empire's generals…"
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
	dialog"[LOCKE]: WAIT!\n[CELES] has joined the Returners! She's fighting with us, now![CLEAR][CYAN]: But…!\n[LOCKE]: I promised I'd protect her. I WILL NOT back out on my word."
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
	fadeOutSong(64)
	fadeOut(4)
	waitForFade()
	sleep(6/4)
	eventFlagSet(1553, true)
	setMap{mapIndex=56, dir=0, pos={0x10, 0x27}, noFadeIn=true, async=true}
	fadeInSong(28, 64)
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
	dialog"SOLDIER: Lord Kefka!\nThere're civilians here.!\nKEFKA: Exterminate everyone![CLEAR]SOLDIER: But Narshe is neutral…\nKEFKA: Idiot!!"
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
	setMap{mapIndex=30, dir=2, pos={0x6c, 0x11}, noFadeIn=true, async=true}
	eventFlagSet(1553, false)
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
	dialog"[CELES]: So, you were born with the power of magic!?\nIsn't it a lovely gift…[CLEAR][TERRA]: You…can use magic, too?\n[CLEAR][CELES]: When I was a baby I was artificially infused with magic, and raised as a Magitek Knight.[CLEAR][TERRA]: Have you…loved anyone?\n[CELES]: ???\nWhat's that supposed to mean?!"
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
	fadeOutSong(128)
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
	setMap{mapIndex=22, dir=2, pos={0x14, 0x09}, noFadeIn=true, async=true}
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
	eventFlagSet(69, true)
	fadeInSong(57, 112, true)
	fadeIn(4)
	waitForFade()
	RestoreParty()
	eventFlagSet(449, true)
	objSetSolid(6, true)
	objSetSolid(4, true)
	objSetSolid(0, true)
	objSetSolid(5, true)
	objSetSolid(2, true)
	objSetSolid(11, true)
	objSetSolid(1, true)
	setUserControl(true)
end

-- called by:
-- map75 (south figaro)
-- map9 (3-way story split)
--_0aebc1
M.Start3StoryLocke=||do
	if eventFlagGet(780) then
		objScript{objIndex=33, cb=|objIndex|do
			repeat
				objMove(objIndex, 2, 6)
				objSetDir(objIndex, 3)
				sleep(6/15)
				objSetDir(objIndex, 1)
				sleep(64/15)
				objMove(objIndex, 0, 6)
				objSetDir(objIndex, 1)
				sleep(6/15)
				objSetDir(objIndex, 3)
				sleep(64/15)
			until false
		end}
		objScript{objIndex=36, cb=|objIndex|do
			repeat
				sleep(32/15)
				repeat
					objAction(objIndex, 27, false)
					sleep(3/15)
					objAction(objIndex, 28, false)
					sleep(3/15)
				until math.random() < .5
				objMove(objIndex, 0, 1)
				repeat
					objSetDir(objIndex, 1)
					sleep(3/15)
					objAction(objIndex, 34, true)
					sleep(3/15)
				until math.random() < .5
				sleep(16/15)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 0)
			until false
		end}
	end
	if eventFlagGet(257) then
		objScript{objIndex=25, cb=|objIndex|do
			objSetPos(objIndex, 21, 44)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 6)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 5)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 5)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 4)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 1)
			objSetVisible(objIndex, false)
		end}
		eventFlagSet(257, false)
	end
	if not eventFlagGet(258) then return end
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 38, 44)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(258, false)
end

return M
