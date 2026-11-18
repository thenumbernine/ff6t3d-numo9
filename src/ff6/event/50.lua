local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map50_ ----------------
-- Narshe West Caves

local commonEvents = require 'ff6.event.common'
local RestoreParty = commonEvents!.RestoreParty
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local Return = commonEvents!.Return

-- declared below
local _0ca93d

map.touch[1] = commonEvents!.SavePoint

map.touch[0]=||do
	if eventFlagGet(302) then return end	-- NarsheCaves_GotHer
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	dialog("Got her!", {bottomOfScreen=true})
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	createObj(16)
	createObj(17)
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objSetSolid(16, false)
	objSetSolid(17, false)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
		sleep(1/15)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		sleep(1/15)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
	end}
	createObj(18)
	createObj(19)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		sleep(1/15)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		sleep(1/15)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		sleep(2/15)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	shakeScreen(242)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	setMapLayer{layer=1, x=55, y=5, w=3, h=3, data={148, 39, 39, 146, 1, 1, 150, 124, 51}}
	setMapLayer{layer=2, x=55, y=5, w=3, h=3, data={164, 222, 222, 146, 164, 178, 146, 146, 146}}
	refreshMapLayerChanges()
	shakeScreen(243)
	playSound(240)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objSetVisible(0, false)
	sortObjects()
	fadeOut(4)
	setScreenLocked(true)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
	end}
	waitForFade()
	setScreenLocked(false)
	objSetSolid(16, true)
	objSetSolid(17, true)
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	sortObjects()
	sleep(1/2)
	setMap{mapIndex=51, dir=2, pos={0x0e, 0x0b}, noFadeIn=true, async=true}
	setScreenLocked(true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetPos(objIndex, 14, 4)
	end}
	fadeIn(2)
	objSetVisible(0, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
		objMove(objIndex, 2, 7)
	end}
	waitForFade()
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objAction(objIndex, 9, false)
		changeLayerPriority(3)
	end}
	sleep(1)
	setScreenLocked(false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	pixelateScreen(15)
	sleep(1)
	pixelateScreen(15)
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(1/2)
	pixelateScreen(1)
	sleep(1)
	fadeOutSong(160)
	fadeOut(2)
	waitForFade()
	eventFlagSet(460, true)	-- songOverride
	playSong(0)
	setMap{mapIndex=250, dir=2, pos={0x70, 0x31}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	setScreenLocked(true)
	fadeInSong(27, 64)
	tintColors(3, 4, 119)
	tintColors(3, 128, 255)
	createObj(29)
	createObj(26)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetPos(objIndex, 112, 49)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objSetVisible(29, true)
	objSetVisible(26, true)
	sortObjects()
	fadeIn(4)
	waitForFade()
	dialog("KEFKA: My sweet little magic \nuser…! Uweee, he, he! With this Slave Crown I'll practically OWN you!!", {hideBG=true})
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	sleep(2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	flashScreenColor(32)
	sleep(1)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	sleep(12/4)
	fadeOut(4)
	waitForFade()
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true, async=true}
	objSetVisible(49, false)
	sortObjects()
	fadeIn()
	waitForFade()
	charSetName(15, 41)
	charResetStats(15, 41)
	createObj(15)
	objSetSprite(15, 21)
	objSetPal(15, 3)
	charSetParty(15, 1)
	sortObjects()
	objStatusOr(0, 0x0008)
	eventBattle{eventBattleOptionsIndex=115, background=63, noSound=true, noBlur=true}
	objStatusAnd(0, 0x0000)
	playSong(27)
	charSetParty(15, 0)
	sortObjects()
	deleteObj(15)
	sortObjects()
	fadeOut()
	waitForFade()
	eventFlagSet(1580, true)
	setMap{mapIndex=244, dir=2, pos={0x12, 0x07}, noFadeIn=true, async=true}
	objSetVisible(49, false)
	sortObjects()
	setScreenLocked(true)
	createObj(16)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 14)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(16, true)
	sortObjects()
	tintColors(3, 4, 119)
	tintColors(3, 128, 255)
	fadeIn(4)
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 42, false)
	end}
	sleep(1/2)
	dialog("GESTAHL: We stand on the brink of a major breakthrough! In the days to come, we'll witness a total revival of magic![CLEAR]GESTAHL: It is our destiny, and ours alone, to take this mystic force and claim what is rightfully ours!", {hideBG=true})
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(2/15)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 42, false)
	end}
	sleep(1/2)
	dialog("GESTAHL: With our new-found power, nothing can stand in our way![CLEAR]Hurrah!!!\nLong live Emperor Gestahl!!!", {async=true,hideBG=true})
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objAction(objIndex, 25, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objAction(objIndex, 25, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objAction(objIndex, 25, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=29, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=30, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=31, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=32, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=33, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=34, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=35, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	waitForDialogWindow()
	sleep(16/4)
	fadeOutSong(160)
	fadeOut(2)
	waitForFade()
	setScreenLocked(false)
	eventFlagSet(1580, false)
	setMap{mapIndex=51, dir=2, pos={0x0e, 0x0c}, noFadeIn=true, async=true}
	objSetVisible(0, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objAction(objIndex, 40, false)
	end}
	fadeIn(2)
	waitForFade()
	sleep(16/4)
	fadeOut(4)
	waitForFade()
	playSong(0)
	sleep(2)
	setMap{mapIndex=30, dir=2, pos={0x40, 0x21}, noFadeIn=true, async=true}
	charResetStats(1, 1)
	createObj(1)
	objSetSprite(1, 1)
	objSetPal(1, 1)
	sortObjects()
	eventFlagSet(737, true)	-- charInit_locke
	eventFlagSet(753, true)	-- charAvail_locke

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Thief'

	charSetParty(1, 1)
	charSetParty(0, 0)
	charSetParty(14, 0)
	charSetParty(15, 0)
	deleteObj(0)
	sortObjects()
	objSetVehicle(1, 0, false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objSetVisible(0, false)
	sortObjects()
	RestoreParty()
	setScreenLocked(true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 67, 25)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 61, 36)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(17, true)
	objSetVisible(18, false)
	sortObjects()
	fadeIn(4)
	waitForFade()
	sleep(6/4)
	playSound(44)
	setMapLayer{layer=1, x=67, y=26, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	playSound(44)	-- door open I think
	setMapLayer{layer=1, x=66, y=33, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	dialog"OLD MAN: Took you long enough!\nHow goes the robbing and plundering trade?"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/2)
	eventFlagSet(460, true)	-- songOverride
	eventFlagSet(700, true)	-- continueMusicDuringBattle
	playSong(13)
	objSetVisible(17, false)
	sortObjects()
	_0ad00f()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	dialog("Treasure hunter and trail-worn traveler, searching the world over for relics of the past…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	charSetName(1, 1)
	charNameChange(1)
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 62, 36)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objSetVisible(17, true)
	objSetVisible(18, false)
	sortObjects()
	fadeIn()
	waitForFade()
	_0ad015()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sortObjects()
	sleep(1/2)
	dialog"[LOCKE]: I PREFER the term treasure hunting![CLEAR]OLD MAN: Ha!\nSemantic nonsense!\n[LOCKE]: There's a HUGE difference!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
	end}
	for i=1,4 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
			sleep(1/15)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 37, false)
			sleep(1/15)
		end}
	end
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	dialog"[LOCKE]: Anyway, were you the one who sent for me?[CLEAR]OLD MAN: Yeah.\nThere's a girl I'd like you to meet."
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: ……!?\nThis better not have anything to do with that Magitek-riding, imperial…witch!!!"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 45, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"OLD MAN: Imperial troops are pursuing her even as we speak.[CLEAR]This town is no match for the Empire.[CLEAR]Our independence can only be assured if we join forces with the Returners, an underground resistance movement.[CLEAR]That girl wasn't responsible for her actions. We must get her to understand our dilemma!"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[LOCKE]: All right…\nI think we'd better help her…"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"OLD MAN: Agreed.\nMake your way first to Figaro, and talk to the king."
	setScreenLocked(false)
	fadeOut(4)
	waitForFade()
	sleep(6/4)
	setMap{mapIndex=51, dir=2, pos={0x0e, 0x0b}, noFadeIn=true, async=true}
	createObj(0)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 12)
	end}
	objSetVisible(0, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	setScreenLocked(true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 13, 2)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 2)
		changeLayerPriority(2)
	end}
	fadeIn(2)
	waitForFade()
	sleep(2)
	playSound(186)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 8)
		objEnableAnimation(objIndex)
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		changeLayerPriority(0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(6/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,3 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	createObj(18)
	createObj(19)
	createObj(20)
	createObj(21)
	createObj(22)
	createObj(23)
	createObj(24)
	sortObjects()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 20, 34)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(18, true)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 5)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	dialog("GUARD: Now we gotcha!", {bottomOfScreen=true})
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 20, 33)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 33)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 33)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 33)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetPos(objIndex, 24, 33)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetPos(objIndex, 25, 33)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(19, true)
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	sortObjects()
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 7)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 7)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 7)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 7)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 7)
		objMove(objIndex, 3, 5)
		objSetDir(objIndex, 0)
		sleep(4/15)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 6)
	end}
	setScreenLocked(false)
	sleep(1/2)
	dialog"[LOCKE]: Wonderful…\nThere's a whole bunch of 'em…"
	sleep(6/4)
	dialog("\n[TAB 15]Kupo…[END]", {hideBG=true})
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	createObj(16)
	createObj(17)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 7)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 7)
	end}
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 34, true)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 25, false)
	end}
	sleep(1/2)
	dialog("[LOCKE]: Moogles…!\nAre you saying you want to help me?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("Kupo!!!", {async=true,bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(1/2)
	objSetSolid(16, true)
	objSetSolid(17, true)
	waitForDialogWindow()
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true}
	objSetVisible(49, false)
	objSetVisible(0, false)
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
	dialog"MOOGLE: Use us to save [TERRA] from the guards![CLEAR]Need more information?\n[PROMPT] Yes\n[PROMPT] No"

	return callForDialogResult(
		||do
			dialog"You'll fight using 3 different groups. Press the Y Button to switch between them.[CLEAR]Your job is to defeat the commander of the guards before his men reach [TERRA]. Save her, or else."
			fadeOut()
			waitForFade()
			_0ca93d()
		end,
		assert(_0ca93d)
	)
end

-- declared local above
_0ca93d=||do
	charSetName(10, 10)
	charResetStats(10, 10)
	createObj(10)
	objSetSprite(10, 10)
	objSetPal(10, 5)
	charSetName(2, 18)
	charResetStats(2, 18)
	createObj(2)
	objSetSprite(2, 10)
	objSetPal(2, 5)
	charSetName(3, 19)
	charResetStats(3, 19)
	createObj(3)
	objSetSprite(3, 10)
	objSetPal(3, 5)
	charSetName(4, 20)
	charResetStats(4, 20)
	createObj(4)
	objSetSprite(4, 10)
	objSetPal(4, 5)
	charSetName(5, 21)
	charResetStats(5, 21)
	createObj(5)
	objSetSprite(5, 10)
	objSetPal(5, 5)
	charSetName(6, 22)
	charResetStats(6, 22)
	createObj(6)
	objSetSprite(6, 10)
	objSetPal(6, 5)
	charSetName(7, 23)
	charResetStats(7, 23)
	createObj(7)
	objSetSprite(7, 10)
	objSetPal(7, 5)
	charSetName(8, 24)
	charResetStats(8, 24)
	createObj(8)
	objSetSprite(8, 10)
	objSetPal(8, 5)
	charSetName(9, 25)
	charResetStats(9, 25)
	createObj(9)
	objSetSprite(9, 10)
	objSetPal(9, 5)
	charSetName(11, 26)
	charResetStats(11, 26)
	createObj(11)
	objSetSprite(11, 10)
	objSetPal(11, 5)
	charSetName(12, 27)
	charResetStats(12, 27)
	createObj(12)
	objSetSprite(12, 10)
	objSetPal(12, 5)
	charSetParty(1, 1)
	charSetParty(14, 0)
	charSetParty(15, 0)
	charSetParty(0, 0)
	charSetParty(2, 1)
	charSetParty(3, 1)
	charSetParty(4, 1)
	charSetParty(10, 2)
	charSetParty(5, 2)
	charSetParty(6, 2)
	charSetParty(7, 2)
	charSetParty(8, 3)
	charSetParty(9, 3)
	charSetParty(11, 3)
	charSetParty(12, 3)
	sortObjects()
	eventFlagSet(1545, false)
	eventFlagSet(1585, true)	-- NarsheCaves_3Way_FinalBoss
	eventFlagSet(1546, true)	-- NarsheCaves_3Way_EvilNPC1
	eventFlagSet(1547, true)	-- NarsheCaves_3Way_EvilNPC2
	eventFlagSet(1548, true)	-- NarsheCaves_3Way_EvilNPC3
	eventFlagSet(1549, true)	-- NarsheCaves_3Way_EvilNPC4
	eventFlagSet(1550, true)	-- NarsheCaves_3Way_EvilNPC5
	eventFlagSet(1551, true)	-- NarsheCaves_3Way_EvilNPC6
	eventFlagSet(1552, true)
	eventFlagSet(303, true)	-- NarsheCaves_3Way_DoBattle
	setMap{mapIndex=51, dir=2, pos={0x0e, 0x0d}, noFadeIn=true, useStartEvent=true, async=true}
	partySetMap(1, 51)
	partySetMap(2, 51)
	partySetMap(3, 51)
	sortObjects()
	partySetActive(1)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 14)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(2)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 13, 13)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(3)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 13)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(49, true)
	updateParty()
	partySetActive(1)
	sortObjects()
	updateParty()
	objSetScript(1, Return)
	objSetScript(10, Return)
	objSetScript(2, Return)
	objSetScript(3, Return)
	objSetScript(4, Return)
	objSetScript(5, Return)
	objSetScript(6, Return)
	objSetScript(7, Return)
	objSetScript(8, Return)
	objSetScript(9, Return)
	objSetScript(11, Return)
	objSetScript(12, Return)
	resetDefaultParty()
	eventFlagSet(462, true)	-- enablePartySwitching
	eventFlagSet(458, true)
	eventFlagSet(449, true)	-- disableSprintShoes
	objEnableCollisionEvent(19, true)
	objEnableCollisionEvent(20, true)
	objEnableCollisionEvent(21, true)
	objEnableCollisionEvent(22, true)
	objEnableCollisionEvent(23, true)
	objEnableCollisionEvent(24, true)
	eventFlagSet(302, true)	-- NarsheCaves_GotHer
	eventFlagSet(3, true)		-- intro_locke
	fadeIn()
	waitForFade()
	setUserControl(true)
end

return map
