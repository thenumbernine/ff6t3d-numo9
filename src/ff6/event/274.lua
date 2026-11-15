local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map274_ ----------------
-- Magitek Research Facility: Esper Room

local commonEvents = require 'ff6.event.common'
local RestoreParty = commonEvents!.RestoreParty
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local map264_npc6 = require 'ff6.event.264'.npc![6]
map.npc[6] = map264_npc6
map.npc[7] = map264_npc6
map.npc[8] = map264_npc6
map.npc[9] = map264_npc6
map.npc[10] = map264_npc6
map.npc[11] = map264_npc6

map.start=||do
	changeMapPalette(14, 12)
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	if not eventFlagGet(104) then
		setMapLayer{layer=1, x=20, y=14, w=1, h=1, data={2}, refresh=true}
	end
	if eventFlagGet(438) then return end
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			sleep(2/15)
			objMove(objIndex, 2, 1)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			sleep(3/15)
			objMove(objIndex, 2, 1)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			sleep(1/15)
			objMove(objIndex, 2, 1)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			sleep(1/15)
			objMove(objIndex, 2, 1)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			sleep(2/15)
			objMove(objIndex, 2, 1)
			sleep(6/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			sleep(6/15)
			objMove(objIndex, 2, 1)
			sleep(2/15)
		until false
	end}
end

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) or eventFlagGet(104) then return end
	playSound(150)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	dialog"ESPER: You want to help me…\nBut… [PAUSE]I haven't long to live.\nJust as Ifrit did before me,\nI'll give to you my power…"
	sleep(6/4)
	flashScreenColor(128)
	playSound(80)
	createObj(22)
	createObj(23)
	createObj(24)
	createObj(25)
	createObj(26)
	createObj(27)
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	objSetVisible(25, true)
	objSetVisible(26, true)
	objSetVisible(27, true)
	deleteObj(16)
	deleteObj(17)
	deleteObj(18)
	deleteObj(19)
	deleteObj(20)
	deleteObj(21)
	sortObjects()
	sleep(1)
	dialog"CID: What are you doing there?"
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 3)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	objSetVisible(34, false)
	deleteObj(34)
	sortObjects()
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(6/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(6/15)
		end}
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"CID: W…what's this!?"
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
		sleep(16/15)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		sleep(6/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	sleep(6/4)
	dialog"CID: So…Esper magical power can only truly be transferred when one of them passes away…"
	sleep(1)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	setMapLayer{layer=3, x=3, y=5, w=3, h=17, data={13, 14, 15, 24, 25, 0, 2, 3, 4, 5, 6, 7, 8, 9, 10, 0, 0, 0, 23, 0, 1, 13, 14, 15, 16, 17, 18, 19, 20, 21, 5, 6, 7, 8, 9, 10, 0, 0, 0, 23, 0, 1, 13, 14, 15, 24, 25, 0, 2, 3, 4}}
	setMapLayer{layer=3, x=14, y=5, w=3, h=17, data={2, 3, 4, 147, 148, 149, 144, 145, 18, 5, 6, 7, 8, 9, 10, 0, 0, 0, 23, 0, 1, 2, 3, 4, 130, 131, 132, 152, 153, 154, 5, 6, 7, 8, 9, 10, 0, 0, 0, 23, 0, 1, 13, 14, 15, 16, 17, 18, 19, 20, 21}}
	refreshMapLayerChanges()
	playSound(21)
	flashScreenColor(128)
	sleep(1)
	flashScreenColor(128)
	playSound(201)
	sleep(1)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	flashScreenColor(128)
	playSound(141)
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	objSetVisible(25, false)
	objSetVisible(26, false)
	objSetVisible(27, false)
	deleteObj(22)
	deleteObj(23)
	deleteObj(24)
	deleteObj(25)
	deleteObj(26)
	deleteObj(27)
	sortObjects()
	sleep(1/2)
	dialog"\n[TAB 5]Received Magicite![END]"
	giveEsper(60)
	giveEsper(74)
	giveEsper(77)
	giveEsper(61)
	giveEsper(73)
	giveEsper(59)
	setScreenLocked(false)
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	updateParty()
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(1, 6, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
		sleep(6/15)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[CELES]: Professor Cid.\nCID: General [CELES]!\nAnd who might these dubious characters be? Your troops?"
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(1)
	dialog"[CELES]: No…\nYou see, …[CLEAR]CID: Can it be true that you came here as a spy, seeking to cause an uprising?!"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[LOCKE]: !?\n[CELES]…?"
	sleep(6/4)
	playSound(205)
	sleep(1)
	playSound(205)
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	createObj(29)
	objSetVisible(29, true)
	sortObjects()
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
	end}
	sleep(1/2)
	dialog"KEFKA: So that's it!\nMagicite…\nCid, you miserable blockhead! Now…"
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	sleep(1/2)
	dialog"KEFKA: General [CELES]!! [PAUSE]\nThe game's over.\nBring me those Magicite shards!"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[LOCKE]: [CELES]!\nYou…deceived me?!\n[CELES]: Of course not!\nHave a little faith!"
	if eventFlagGet(418) then
		sleep(1)
		dialog"[CYAN]: See!\nI knew she couldn't be trusted!"
	end
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	playSound(205)
	for i=1,12 do
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(1/2)
	dialog"KEFKA: G'hee, hee, hee!\nShe has tricked you all!\n[CELES], that's so…YOU!"
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(1/2)
	dialog"[CELES]: [LOCKE]…\nPlease believe me.[CLEAR][LOCKE]: I… [PAUSE]… [PAUSE]…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	sleep(1/2)
	dialog"KEFKA: NOW!!"
	createObj(30)
	createObj(31)
	objSetVisible(30, true)
	objSetVisible(31, true)
	sortObjects()
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"KEFKA: Exterminate all of them!"
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	playSound(43)
	flashScreenColor(32)
	sleep(6/4)
	objScript{objIndex=28, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 6)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 23, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 3)
	end}
	playSound(114)
	flashScreenColor(32)
	shakeScreen(243)
	PartySetNotSolid()
	objSetSolid(30, false)
	objSetSolid(31, false)
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 0, 3)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	for i=1,2 do
		flashScreenColor(32)
		shakeScreen(243)
		playSound(25)
		sleep(1/4)
	end
	for i=1,31 do
		changeBackgroundPalette{func=4, color=2, intensity=3}
		changeSpritePalette{func=4, color=2, intensity=3}
	end
	sleep(1)
	setScreenLocked(true)
	fadeOutSong(128)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 5)
	end}
	sleep(2)
	dialog("[CELES]: [LOCKE]… [PAUSE]\nLet me protect you for once. [PAUSE]\nMaybe now… [PAUSE]\nNow you'll believe me.", {bottomOfScreen=true})
	objWaitFor(48)
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	playSound(2)
	for i=1,31 do
		changeBackgroundPalette{func=6, color=3, intensity=3}
		changeSpritePalette{func=6, color=3, intensity=3}
	end
	for i=1,31 do
		changeBackgroundPalette{func=4, color=4, intensity=3}
		changeSpritePalette{func=4, color=4, intensity=3}
	end
	sleep(1)
	dialog"KEFKA: [CELES]!\nW…what are you doing?\nStop it!!!"
	sleep(6/4)
	flashScreenColor(128)
	playSound(81)
	pixelateScreen(1)
	sleep(6/4)
	objSetSolid(29, false)
	objScript{objIndex=6, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(6, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(29, false)
	deleteObj(6)
	deleteObj(30)
	deleteObj(31)
	deleteObj(29)
	sortObjects()
	deleteObj(6)
	charSetParty(6, 0)
	sortObjects()
	partySetChars(1, 255, 255, 255)
	eventFlagSet(758, false)
	objUnequipAll(6)
	RestoreParty()
	for i=1,31 do
		changeBackgroundPalette{func=6, color=4, intensity=3}
		changeSpritePalette{func=6, color=4, intensity=3}
	end
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 5)
	end}
	sleep(1)
	objScript{objIndex=50, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(6/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	dialog"[LOCKE]: [CELES]…"
	sleep(6/4)
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 6)
	end}
	dialog"CID: Ooh, ooh…\nWhat happened?"
	sleep(2)
	playSound(165)
	shakeScreen(250)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 6)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog"CID: This is a disaster!\nYour fighting has caused the capsules to rupture! Their contents are spilling out!"
	objSetSolid(28, false)
	sleep(1/2)
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"CID: Quick! Over here!"
	PartySetSolid()
	setScreenLocked(false)
	createObj(32)
	objSetVisible(32, true)
	sortObjects()
	eventFlagSet(1611, true)
	eventFlagSet(104, true)
	setMapLayer{layer=1, x=20, y=14, w=1, h=1, data={1}, refresh=true}
	createObj(34)
	objSetVisible(34, true)
	sortObjects()
	eventFlagSet(460, true)
	setUserControl(true)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
end

map.touch[1]=||do
	if not eventFlagGet(104) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		changeLayerPriority(3)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		changeLayerPriority(3)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=34, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		changeLayerPriority(3)
		objMove(objIndex, 2, 3)
	end}
	eventFlagSet(460, true)
	playSong(0)
	setMap{mapIndex=266, dir=1, pos={0x07, 0x00}, noFadeIn=true}
	spcInterrupt(0xa01082)
	playSound(165)
	shakeScreen(248)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
	end}
	changeMapPalette(14, 12)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMove(objIndex, 2, 1)
		until false
	end}
	fadeIn(8)
	waitForFade()
	sleep(2)
	dialog"CID: Kefka has used me…\nused the Empire.\nWhat have I done…?"
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
		repeat
			objMove(objIndex, 2, 1)
		until false
	end}
	sleep(1)
	dialog"CID: The life-energy of those Espers…"
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
		repeat
			objMove(objIndex, 2, 1)
		until false
	end}
	sleep(1)
	dialog"CID: You've helped me come to a decision. I'm going to talk to the Emperor and have this stupid war stopped!"
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
		until false
	end}
	sleep(2)
	eventFlagSet(460, false)
	setMap{mapIndex=272, dir=1, pos={0x08, 0x2e}, noFadeIn=true}
	playSong(0)
	spcInterrupt(0xff0182)
	spcInterrupt(0x0000f2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 46)
		objSetDir(objIndex, 3)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 46)
	end}
	changeMapPalette(15, 12)
	objSetSolid(49, false)
	objSetSolid(16, false)
	playSound(223)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	fadeIn()
	waitForFade()
	objWaitFor(17)
	spcInterrupt(0x0000f2)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 3)
	end}
	setUserControl(true)
end

return map
