local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map407_ ----------------
-- Ancient Castle: Exterior

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.start=||do
	for i=1,4 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
end

map.touch[2]=||do
	if eventFlagGet(735) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	if not eventFlagGet(559) then return map.touch[1]() end
end

map.touch[0]=||do
	if eventFlagGet(735) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	return map.touch[1]()
end

map.touch[1]=||do
	if eventFlagGet(735) then return end
	SetPartyForCharFlag()
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		sleep(8/15)
	end}
	sleep(1/2)
	dialog"What the…?"
	setScreenLocked(true)
	sleep(1/2)
	fadeOutSong(240)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	sleep(1/2)
	for i=1,2 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		sleep(12/60)
	end
	changeBackgroundPalette{func=1, color=6, intensity=3}
	changeBackgroundPalette{func=4, color=1, intensity=3}
	sleep(12/60)
	for i=1,8 do
		changeBackgroundPalette{func=4, color=1, intensity=3}
		sleep(12/60)
	end
	sleep(6/4)
	createObj(16)
	createObj(17)
	createObj(18)
	createObj(19)
	createObj(20)
	createObj(21)
	createObj(22)
	createObj(23)
	createObj(24)
	sortObjects()
	sleep(1)
	fadeInSong(72, 0, true)
	shakeScreen(246)
	sleep(2)
	setMapLayer{layer=1, x=14, y=10, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	sleep(1/2)
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	flashScreenColor(32)
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objSetVisible(19, true)
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	objSetVisible(23, true)
	playSound(26)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		sleep(4/15)
		objSetPos(objIndex, 7, 9)
	end}
	sleep(12/60)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		sleep(4/15)
		objSetPos(objIndex, 7, 10)
	end}
	sleep(15/60)
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		sleep(4/15)
		objSetPos(objIndex, 7, 11)
	end}
	sleep(1/60)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		sleep(4/15)
		objSetPos(objIndex, 6, 9)
	end}
	sleep(8/60)
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		sleep(4/15)
		objSetPos(objIndex, 6, 11)
	end}
	sleep(8/60)
	flashScreenColor(32)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objAction(objIndex, 40, false)
	end}
	sleep(1/4)
	for i=1,3 do
		playSound(26)
		objScript{objIndex=19, cb=|objIndex|do
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			sleep(4/15)
			objSetPos(objIndex, 7, 9)
		end}
		sleep(12/60)
		objScript{objIndex=20, cb=|objIndex|do
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			sleep(4/15)
			objSetPos(objIndex, 7, 10)
		end}
		sleep(15/60)
		objScript{objIndex=21, cb=|objIndex|do
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			sleep(4/15)
			objSetPos(objIndex, 7, 11)
		end}
		sleep(1/60)
		objScript{objIndex=22, cb=|objIndex|do
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			sleep(4/15)
			objSetPos(objIndex, 6, 9)
		end}
		sleep(8/60)
		objScript{objIndex=23, cb=|objIndex|do
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			sleep(4/15)
			objSetPos(objIndex, 6, 11)
		end}
		flashScreenColor(32)
		sleep(1/2)
	end
	objSetVisible(24, true)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
	end}
	sleep(4/60)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(8/60)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(8/60)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(8/60)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	dialog("It's an Esper attack!\nLet's show him some of OUR Esper magic!", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	fadeOutSong(128)
	fadeOut(4)
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
	end}
	shakeScreen(244)
	changeBackgroundPalette{func=7, color=7, intensity=3}
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	playSong(0)
	fadeIn(8)
	waitForFade()
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"A 1000 years in the past, a battle was waged here."
	sleep(1)
	fadeOut(8)
	waitForFade()
	eventFlagSet(1691, true)
	setMap{mapIndex=406, dir=0, pos={0x34, 0x2b}, noFadeIn=true, useStartEvent=true, async=true}
	fadeInSong(72, 0, true)
	objSetVisible(49, false)
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	for i=1,1 do
		changeBackgroundPalette{func=1, color=6, intensity=3}
		changeBackgroundPalette{func=4, color=1, intensity=3}
	end
	for i=1,8 do
		changeBackgroundPalette{func=4, color=1, intensity=3}
	end
	shakeScreen(245)
	fadeIn(4)
	waitForFade()
	sleep(1)
	dialog("“Only Odin is here!”\n“Are your wounds healed?”", {hideBG=true})
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(1)
	dialog("We're fresh outta options.\nWe'll have to leave this battle in Odin's hands…", {hideBG=true})
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	fadeOutSong(128)
	fadeOut(4)
	waitForFade()
	changeBackgroundPalette{func=7, color=7, intensity=3}
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	setMap{mapIndex=407, dir=0, pos={0x10, 0x20}, noFadeIn=true, useStartEvent=true, async=true}
	playSong(0)
	objSetVisible(49, true)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	shakeScreen(244)
	sleep(1)
	fadeIn(8)
	waitForFade()
	sleep(1)
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	dialog"A city, ruined during the War of the Magi…"
	fadeOut(4)
	waitForFade()
	eventFlagSet(1691, true)
	setMap{mapIndex=406, dir=0, pos={0x22, 0x0e}, noFadeIn=true, useStartEvent=true, async=true}
	fadeInSong(72, 0, true)
	objSetVisible(49, false)
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	for i=1,1 do
		changeBackgroundPalette{func=1, color=6, intensity=3}
		changeBackgroundPalette{func=4, color=1, intensity=3}
	end
	for i=1,8 do
		changeBackgroundPalette{func=4, color=1, intensity=3}
	end
	shakeScreen(245)
	changeMapPalette(14, 21)
	fadeIn(4)
	waitForFade()
	sleep(2)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	objSetSolid(28, false)
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objSetSolid(32, false)
	dialog("[TAB 11]Atom Edge! [KEYPRESS 4][KEYPRESS][END]4", {async=true,hideBG=true})
	sleep(3/4)
	playSound(127)
	sleep(1)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 6)
	end}
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
	end}
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 0)
		sleep(2/15)
	end}
	sleep(1/2)
	playSound(103)
	for i=1,31 do
		changeSpritePalette{func=1, color=7, intensity=3, 197, 197}
	end
	sleep(1/2)
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3, 197, 197}
	end
	sleep(1)
	objSetVisible(20, false)
	objSetVisible(21, false)
	playSound(45)
	sleep(5/60)
	objSetVisible(22, false)
	objSetVisible(23, false)
	playSound(45)
	sleep(5/60)
	objSetVisible(24, false)
	objSetVisible(25, false)
	playSound(45)
	sleep(5/60)
	objSetVisible(26, false)
	objSetVisible(27, false)
	playSound(45)
	sleep(5/60)
	objSetVisible(28, false)
	objSetVisible(29, false)
	playSound(45)
	sleep(5/60)
	objSetVisible(30, false)
	objSetVisible(31, false)
	playSound(45)
	sleep(6/4)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
	end}
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 1)
		objMoveDiag(objIndex, 10)
		sleep(8/15)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 14, true)
	end}
	sleep(5/60)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 2)
	end}
	playSound(101)
	flashScreenColor(32)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(6/4)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 14, true)
	end}
	sleep(5/60)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	sleep(1)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 2)
	end}
	playSound(101)
	flashScreenColor(32)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
	end}
	dialog("[TAB 11]Atom Edge! [KEYPRESS 4][KEYPRESS][END]4", {async=true,hideBG=true})
	sleep(3/4)
	playSound(127)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	playSound(13)
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	sleep(1)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,6 do
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		sleep(5/60)
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		sleep(5/60)
	end
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	sleep(8/60)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	sleep(1/2)
	playSound(101)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 2)
	end}
	flashScreenColor(32)
	sleep(1/2)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 3)
	end}
	sleep(1)
	playSound(9)
	tintColors(7, 224, 225)
	sleep(1/4)
	playSound(9)
	tintColors(7, 226, 227)
	sleep(1/4)
	playSound(9)
	tintColors(7, 228, 229)
	sleep(1/4)
	playSound(9)
	tintColors(7, 230, 231)
	sleep(1/4)
	playSound(9)
	tintColors(7, 232, 233)
	sleep(1/4)
	playSound(9)
	tintColors(7, 234, 235)
	sleep(1/4)
	playSound(9)
	tintColors(7, 236, 237)
	sleep(1/4)
	playSound(9)
	tintColors(7, 238, 239)
	sleep(1)
	dialog("ODIN: Don't do it…\nYou can't turn me into Magicite.", {hideBG=true,bottomOfScreen=true})
	sleep(1)
	fadeOutSong(128)
	fadeOut(4)
	waitForFade()
	eventFlagSet(1691, false)
	setMap{mapIndex=407, dir=0, pos={0x10, 0x1e}, noFadeIn=true, useStartEvent=true, async=true}
	shakeScreen(244)
	objSetVisible(49, true)
	setScreenLocked(false)
	sleep(1)
	fadeIn(4)
	waitForFade()
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"There's an ancient legend…[CLEAR]It tells of a battle between\nOdin and a powerful sorcerer\nthat took place in a great\nhall of the castle…"
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(16/15)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	eventFlagSet(735, true)
	eventFlagSet(1696, true)
	eventFlagSet(1697, true)
	setUserControl(true)
end

return map
