return |env|do setfenv(1, env)
---------------- map55_ ----------------
-- Figaro Castle Outdoors

-- map55 only:
local _0a71ba=||do
	dialog"King [EDGAR]!\nWelcome back!"
	sleep(1/4)
end

-- map55_npc3 & map55_start:
local _0ad4be=||do
	setMapLayer{layer=3, x=20, y=17, w=1, h=6, data={1, 68, 4, 68, 1, 4}, refresh=true}
	setMapLayer{layer=3, x=21, y=22, w=1, h=1, data={67}, refresh=true}
	setMapLayer{layer=3, x=24, y=17, w=1, h=1, data={66}, refresh=true}
	setMapLayer{layer=3, x=26, y=21, w=1, h=2, data={1, 68}, refresh=true}
	setMapLayer{layer=3, x=30, y=21, w=1, h=2, data={65, 4}, refresh=true}
	setMapLayer{layer=3, x=34, y=21, w=3, h=2, data={0, 2, 0, 131, 5, 67}, refresh=true}
	setMapLayer{layer=3, x=32, y=23, w=2, h=3, data={0, 2, 2, 73, 5, 67}, refresh=true}
	setMapLayer{layer=3, x=22, y=26, w=3, h=4, data={9, 2, 0, 3, 5, 67, 0, 66, 0, 0, 69, 0}, refresh=true}
	setMapLayer{layer=3, x=27, y=30, w=1, h=1, data={2}, refresh=true}
	setMapLayer{layer=3, x=33, y=31, w=1, h=1, data={65}, refresh=true}
	setMapLayer{layer=3, x=29, y=35, w=2, h=3, data={2, 0, 0, 65, 0, 4}, refresh=true}
	setMapLayer{layer=3, x=27, y=38, w=2, h=2, data={66, 0, 69, 67}, refresh=true}
end

-- map55 only:
local _0ad04f=||do
	setMapLayer{layer=1, x=32, y=24, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
end

map55_npc3=||do
	if not mapFlagGet(504) then
		setCharSwitchFlags(0xde)
		if mapFlagGet(420) then return _0a71ba() end
		dialog"It doesn't look like it, but this castle incorporates some of the most high-tech devices in existence. For example, …"
		sleep(1/4)
		if mapFlagGet(72) then
			--_0a5f9b
			dialog"You've seen it, haven't you?"
		else
			dialog"Oops…they're all top-secret!"
		end
	else
		--_0a5fba
		MoveToFaceUpAtNPC()
		objScript{objIndex=19, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"[EDGAR]: Get ready…![CLEAR]SOLDIER: Yes, Sir!"
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/4)
		_0ad037()
		sleep(1/4)
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 2)
			objSetVisible(objIndex, false)
		end}
		sortObjects()
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 8)
		end}
		dialog"KEFKA: Changed your mind…?"
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(16/15)
			objAction(objIndex, 35, false)
		end}
		dialog"[EDGAR]: I guess I have no choice…"
		createObj(27)
		createObj(29)
		createObj(30)
		createObj(0)
		createObj(1)
		charSetParty(1, 1)
		charSetParty(0, 1)
		sortObjects()
		objScript{objIndex=27, cb=|objIndex|do
			changeLayerPriority(2)
			objSetPos(objIndex, 39, 22)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objSetPos(objIndex, 17, 24)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetPos(objIndex, 19, 24)
			objSetSpeed(objIndex, 3)
		end}
		objSetVisible(1, true)
		objSetVisible(0, true)
		objSetVisible(30, true)
		sortObjects()
		objSetVehicle(30, 1, false)
		objSetVehicle(1, 1, false)
		objSetVehicle(0, 1, false)
		objScript{objIndex=20, cb=|objIndex|do
			sleep(8/15)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 3, 4)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			changeLayerPriority(2)
			objMove(objIndex, 3, 7)
			sleep(6/15)
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			objAction(objIndex, 9, false)
		end}
		sleep(1/4)
		playSound(184)
		sleep(2/60)
		playSound(184)
		sleep(1/4)
		objSetVisible(27, true)
		objSetVisible(29, true)
		sortObjects()
		playSong(13)
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 0, 5)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objMove(objIndex, 0, 5)
		end}
		objScript{objIndex=30, cb=|objIndex|do
			objMove(objIndex, 0, 5)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			sleep(2/15)
			objDisableAnimation(objIndex)
			objAction(objIndex, 23, false)
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 2)
			objEnableAnimation(objIndex)
			objSetDir(objIndex, 0)
			objSetSpeed(objIndex, 3)
		end}
		sleep(1/4)
		playSound(40)
		objWaitFor(4)
		objSetVisible(30, false)
		sortObjects()
		objSetVehicle(4, 1, true)
		objScript{objIndex=4, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objMove(objIndex, 0, 3)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 3)
		end}
		dialog"[EDGAR]: Or maybe I do!"
		setScreenLocked(true)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 4)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			changeLayerPriority(0)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 1, 2)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 0, 3)
			objMoveDiag(objIndex, 4)
			objMove(objIndex, 1, 1)
			changeLayerPriority(0)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objMove(objIndex, 0, 3)
			objSetDir(objIndex, 1)
			changeLayerPriority(0)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			sleep(8/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/4)
		for i=1,4 do
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objAction(objIndex, 29, false)
			end}
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objAction(objIndex, 30, false)
			end}
		end
		sleep(1/2)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
		objWaitFor(48)
		dialog("KEFKA: Ackk!\nShameful that a king should flee, leaving his people behind![CLEAR]How utterly delightful!", {bottomOfScreen=true})
		objSetVisible(16, false)
		sortObjects()
		_0ad05b()
		objSetSolid(27, false)
		objSetSolid(29, false)
		objSetSolid(1, false)
		objSetSolid(0, false)
		objScript{objIndex=20, cb=|objIndex|do
			changeLayerPriority(3)
			sleep(8/15)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 5)
			objMove(objIndex, 2, 4)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			sleep(8/15)
			objMove(objIndex, 1, 5)
			objSetPos(objIndex, 0, 0)
			sleep(5/15)
			objSetPos(objIndex, 30, 11)
			objMove(objIndex, 1, 6)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 4)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 6)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			sleep(12/15)
			objMove(objIndex, 1, 6)
			objSetPos(objIndex, 0, 0)
			sleep(5/15)
			objSetPos(objIndex, 30, 12)
			objMove(objIndex, 1, 5)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 7)
			objSetVehicle(objIndex, 32, true)
			objMove(objIndex, 2, 7)
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 4)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 3)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			sleep(10/15)
			objMove(objIndex, 1, 6)
			objSetPos(objIndex, 0, 0)
			sleep(7/15)
			objSetPos(objIndex, 31, 10)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 6)
			objSetVehicle(objIndex, 32, true)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 4)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 5)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 8)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=27, cb=|objIndex|do
			changeLayerPriority(2)
			sleep(52/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objMove(objIndex, 2, 1)
			sleep(2/15)
			objDisableAnimation(objIndex)
			objAction(objIndex, 22, false)
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
			objSetPos(objIndex, 0, 0)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=29, cb=|objIndex|do
			changeLayerPriority(2)
			sleep(52/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objMove(objIndex, 2, 1)
			sleep(3/15)
			objDisableAnimation(objIndex)
			objAction(objIndex, 22, false)
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
			objSetPos(objIndex, 0, 0)
			objEnableAnimation(objIndex)
		end}
		sleep(1)
		dialog("[EDGAR]: Jump! [SLEEP 4][KEYPRESS][END]", {bottomOfScreen=true})
		objWaitFor(0)
		objScript{objIndex=1, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objWaitFor(48)
		dialog"[EDGAR]: OK! Dive now!!!"
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 4)
			objSetDir(objIndex, 2)
		end}
		dialog"[LOCKE]: Yahoooo!"
		objScript{objIndex=4, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			sleep(1/15)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			sleep(2/15)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
		end}
		for i=1,2 do
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objAction(objIndex, 19, false)
			end}
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
		end
		objSetSolid(1, true)
		objSetSolid(0, true)
		playSound(165)
		spcInterrupt(0xc00082)
		objScript{objIndex=20, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 31, false)
		end}
		shakeScreen(247)
		sleep(6/4)
		spcInterrupt(0x704082)
		setMap{mapIndex=54, zUpper=true, dir=0, pos={0x0d, 0x18}, noFadeIn=true}
		_0ad4be()
		objSetVisible(49, false)
		fadeIn()
		shakeScreen(245)
		waitForFade()
		sleep(1/4)
		objScript{objIndex=17, cb=|objIndex|do
			objSetDir(objIndex, 0)
			sleep(2/15)
			objJump(objIndex)
			objMove(objIndex, 0, 1)
			objSetVisible(objIndex, false)
		end}
		scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=-10, vscroll=0}
		sleep(7/4)
		sleep(7/60)
		scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
		setMapLayer{layer=1, x=16, y=19, w=5, h=12, data={217, 217, 245, 217, 245, 0, 0, 0, 0, 217, 0, 69, 54, 81, 81, 0, 241, 67, 96, 96, 0, 249, 58, 59, 60, 0, 85, 11, 12, 13, 0, 85, 27, 28, 29, 0, 120, 210, 194, 194, 0, 194, 194, 194, 194, 0, 87, 88, 81, 40, 217, 103, 104, 96, 56, 217, 116, 117, 231, 56}, refresh=true}
		objScript{objIndex=18, cb=|objIndex|do
			sleep(20/15)
			objMove(objIndex, 0, 2)
			objSetDir(objIndex, 1)
			sleep(6/15)
			objMove(objIndex, 0, 7)
			objSetPos(objIndex, 28, 8)
			objSetDir(objIndex, 2)
			changeLayerPriority(2)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 6)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
		end}
		sleep(3/4)
		dialog("SOLDIER: Figaro Submerge Mode engaged! [SLEEP 4][KEYPRESS][END]", {async=true})
		objWaitFor(48)
		objScript{objIndex=16, cb=|objIndex|do
			objSetDir(objIndex, 0)
			sleep(2/15)
			objJump(objIndex)
			objMove(objIndex, 0, 1)
			objSetVisible(objIndex, false)
		end}
		scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=10, vscroll=0}
		sleep(7/4)
		sleep(1/60)
		scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
		setMapLayer{layer=1, x=32, y=16, w=4, h=1, data={195, 195, 195, 195}, refresh=true}
		setMapLayer{layer=1, x=32, y=21, w=5, h=7, data={54, 81, 81, 68, 0, 67, 96, 96, 240, 0, 58, 59, 60, 248, 0, 11, 12, 13, 84, 0, 27, 28, 29, 84, 0, 210, 194, 194, 119, 0, 0, 244, 194, 194, 0}, refresh=true}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 4)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 10)
		end}
		_0a652b()
		dialog("CHANCELLOR: No one can touch the people of Figaro!", {bottomOfScreen=true})
		spcInterrupt(0xff2082)
		shakeScreen(247)
		objScript{objIndex=18, cb=|objIndex|do
			sleep(8/15)
			objSetDir(objIndex, 0)
			sleep(6/15)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetVisible(objIndex, false)
		end}
		shakeScreen(245)
		scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=-10}
		sleep(11/4)
		fadeOut()
		waitForFade()
		scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
		mapFlagSet(267, false)
		setMap{mapIndex=0, dir=0, pos={0x40, 0x4c}, async=true}
		worldScript{cb=|objIndex|do
			miniMapVisible = true
			objSetVisible(objIndex, false)
			figaroSubmerge()
			sleep(16/60)
		end}
		setMap{mapIndex=55, zUpper=true, dir=2, pos={0x20, 0x33}, noFadeIn=true}
		objSetVisible(49, true)
		objSetVisible(21, false)
		objSetVisible(22, false)
		objScript{objIndex=31, cb=|objIndex|do
			objSetPos(objIndex, 37, 44)
		end}
		objScript{objIndex=32, cb=|objIndex|do
			objSetPos(objIndex, 43, 44)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objSetPos(objIndex, 22, 51)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objSetPos(objIndex, 21, 52)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 22, 53)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetPos(objIndex, 31, 49)
			objAction(objIndex, 40, false)
		end}
		fadeIn()
		sleep(2)
		spcInterrupt(0x008082)
		shakeScreen(246)
		sleep(6/4)
		shakeScreen(248)
		sleep(1)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
			sleep(4/15)
			objAction(objIndex, 32, false)
		end}
		sleep(1/2)
		for i=1,4 do
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
			end}
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objAction(objIndex, 35, true)
			end}
		end
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		sleep(1/2)
		dialog("KEFKA: Go!! GET THEM!", {bottomOfScreen=true})
		objScript{objIndex=20, cb=|objIndex|do
			sleep(3/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			repeat
				objAction(objIndex, 25, true)
				sleep(1/15)
				objAction(objIndex, 26, true)
				sleep(1/15)
			until false
		end}
		objScript{objIndex=32, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 7)
		end}
		objScript{objIndex=31, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMove(objIndex, 3, 1)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 10)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 5)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 2)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(12/15)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 7)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(12/15)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 7)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(12/15)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 7)
		end}
		objWaitFor(32)
		battleFlagSet(65, true)
		objWaitFor(48)
		eventBattle{eventBattleOptionsIndex=65, background=2}
		PostBattle()
		mapFlagSet(1022, false)
		setMap{mapIndex=55, zUpper=true, dir=2, pos={0x23, 0x32}, noFadeIn=true, async=true}
		createObj(20)
		objSetVisible(20, true)
		sortObjects()
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 44, 49)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objSetPos(objIndex, 34, 47)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objSetPos(objIndex, 35, 46)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objSetPos(objIndex, 36, 48)
		end}
		fadeIn()
		objScript{objIndex=20, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(120/15)
			objSetDir(objIndex, 2)
			sleep(12/15)
			objSetDir(objIndex, 1)
			sleep(6/15)
			objDisableAnimation(objIndex)
			repeat
				objJump(objIndex)
				objSetDir(objIndex, 1)
				objAction(objIndex, 15, true)
				sleep(3/15)
			until false
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 3)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 1)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 3)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMove(objIndex, 1, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 4)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 6)
			objMoveDiag(objIndex, 8)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 6)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 6)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 6)
			objMove(objIndex, 1, 1)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 5)
			objMove(objIndex, 1, 2)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 6)
		end}
		sleep(3/4)
		dialog("[EDGAR]: Bravo, Figaro!!! [SLEEP 3][KEYPRESS][END]", {bottomOfScreen=true})
		objWaitFor(0)
		fadeOutSong{speed=64}
		dialog("KEFKA: Son of a submariner!\nThey'll pay for this…", {bottomOfScreen=true})
		sleep(1)
		objWaitFor(48)
		setMap{mapIndex=56, zUpper=true, dir=2, pos={0x11, 0x07}, noFadeIn=true}
		spcInterrupt(0x383f10)
		objScript{objIndex=4, cb=|objIndex|do
			objSetPos(objIndex, 9, 8)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 11, 9)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetPos(objIndex, 8, 10)
			objSetSpeed(objIndex, 3)
		end}
		fadeIn()
		objScript{objIndex=4, cb=|objIndex|do
			objMove(objIndex, 1, 8)
			repeat
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objMove(objIndex, 1, 8)
			repeat
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 1, 8)
			repeat
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 8)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
			until false
		end}
		sleep(3/4)
		dialog"[LOCKE]: This is great! [SLEEP 6][KEYPRESS][END]"
		sleep(2)
		dialog("[TERRA]: Was that a bad person? [SLEEP 4][KEYPRESS]\nI… [PAUSE]I'm scared…[END]", {async=true})
		for i=1,255 do
			sleep(1/60)
			if mapFlagGet(436) then break end
		end
		waitForDialogWindow()
		sleep(1/2)
		objScript{objIndex=4, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 6)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			repeat
				objMove(objIndex, 1, 1)
			until false
		end}
		sleep(6/4)
		dialog("[EDGAR]: [TERRA],\nthere's someone I'd like you to meet…!", {async=true})
		for i=1,255 do
			sleep(1/60)
			if mapFlagGet(436) then break end
		end
		waitForDialogWindow()
		sleep(1/4)
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 2)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
			until false
		end}
		sleep(1/2)
		dialog"[LOCKE]: We're members of the Returners.[CLEAR][EDGAR]: Our mentor, Banon, would certainly like to meet you.[CLEAR]“Magic” is going to be the key to winning this war."
		sleep(1/2)
		dialog"[TERRA]: “Magic”…"
		sleep(1/2)
		dialog"[EDGAR]: [TERRA] has magical powers. That Esper seemed to…react to her. Can there be some connection?[CLEAR][TERRA]: I haven't the foggiest! It just seems natural to me that I have the use of this power…"
		sleep(1/4)
		dialog("[EDGAR]: But no HUMAN is born with the powers you seem to have, and…", {async=true})
		for i=1,255 do
			sleep(1/60)
			if mapFlagGet(436) then break end
		end
		waitForDialogWindow()
		fadeOutSong{speed=128}
		objScript{objIndex=48, cb=|objIndex|do
			objMove(objIndex, 1, 4)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
			sleep(3/15)
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 3)
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 3, 2)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objMove(objIndex, 1, 8)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 6)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 8)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 11)
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 4)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 6)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 8)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 5)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 0)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 10)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 2)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 0)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 2)
		end}
		playSong(5)
		sleep(6/4)
		dialog"[EDGAR]: I apologize.\n[TERRA]: What should I do…?[CLEAR][EDGAR]: I'm sure the Empire is going to come after you…[CLEAR]If they get their hands on you again, the world's finished…[CLEAR][TERRA], you want to understand your own powers, right?"
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objSetDir(objIndex, 3)
		end}
		dialog"[EDGAR]: Then I think we need to consult with Banon.[CLEAR][TERRA]: ……"
		objWaitFor(1)
		objWaitFor(48)
		dialog"[LOCKE]: Please…"
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 3)
		end}
		dialog"[EDGAR]: OK!\nTo the south there's a cave that leads to South Figaro."
		sleep(1/2)
		fadeOut()
		waitForFade()
		setScreenLocked(false)
		objSetVehicle(4, 0, false)
		objSetVehicle(1, 0, false)
		objSetVehicle(0, 0, false)
		mapFlagSet(779, true)
		mapFlagSet(264, true)
		mapFlagSet(222, false)
		PartyHideAllExceptLeaderAndGiveUserControl()
		setMap{mapIndex=0, dir=2, pos={0x41, 0x4d}, vehicle=2, async=true}
		miniMapVisible = false
	end -- return
end

-- also called by map58_npc1 & map58_npc2 ... figaro castle common?
map55_npc7=||do
	dialog"Go see the King!"
end

map55_npc8=map55_npc7

local _0a6efe=||do
	dialog"Fire! Fire! Heh, heh heh…"
end

map55_npc5=||do
	if mapFlagGet(504) then return _0a6efe() end
	dialog"[EDGAR]: You've been busy down south!\nLooking for more cities to destroy?[CLEAR]TROOPER: That's for us to know!"
	mapFlagSet(496, true)
end

map55_npc6=||do
	if mapFlagGet(504) then return _0a6efe() end
	dialog"[EDGAR]: I thought we were allies! What are you doing in my domain?"
	mapFlagSet(497, true)
end

map55_npc4=||do
	if mapFlagGet(504) then
		--_0a6f5c
		dialog"KEFKA: Bring me the girl. Now!\n[EDGAR]: I don't know what you're talking about![CLEAR]KEFKA: Then…\nwelcome to my barbecue!!\nUwa ha ha ha!"
		return
	end
	if not mapFlagGet(496) or not mapFlagGet(497) then return end
	dialog"[EDGAR]: What brings Kefka, humble servant of Emperor Gestahl, into our lowly presence?[CLEAR]KEFKA: A girl of no importance recently escaped from us. We heard she found refuge here."
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[EDGAR]: Hmm…this wouldn't have anything to do with this “witch” everyone's been whispering about, would it?[CLEAR]KEFKA: Lies!\nShe.merely stole something of minor value.\nIs she here?"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog"[EDGAR]: That's a tough one!"
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	dialog"[EDGAR]: You see, there're more girls here than grains of sand out there. I can't keep track of 'em all![CLEAR]KEFKA: I'd hate to be you if we find out you're lying…\nMwa, ha!"
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	dialog"KEFKA: I truly hope nothing happens to your precious Figaro…!"
	fadeOutSong{speed=128}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(1/15)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(8/15)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	sleep(1)
	setUserControl(true)
	mapFlagSet(1022, false)
	mapFlagSet(6, true)
	mapFlagSet(460, false)
end

map55_npc11=||do
	if mapFlagGet(511) then return end
	if not mapFlagGet(6) then return end
	MoveToFaceUpAtNPC()
	objScript{objIndex=27, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	playSong(10)
	dialog("[LOCKE]: I'd say that guy's missing a few buttons…\n[EDGAR]: …\nWhere's [TERRA]?", {bottomOfScreen=true})
	_0ad037()
	sleep(1/4)
	createObj(0)
	charSetParty(0, 1)
	sortObjects()
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 28, 13)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(3/15)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objAction(objIndex, 35, false)
	end}
	sleep(3/4)
	dialog("[EDGAR]: Take her to her room…", {bottomOfScreen=true})
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	dialog("[EDGAR]: I'd love to chat with you, but the Chancellor and I must plan our strategy.[CLEAR]Sometimes I hate being a king!\nIf you'll excuse me.", {bottomOfScreen=true})
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(16/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	_0acfbd()
	charSetParty(4, 0)
	deleteObj(4)
	sortObjects()
	sortObjects()
	setScreenLocked(false)
	partySetChars(0, 255, 255, 255)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objSetDir(objIndex, 3)
	end}
	objWaitFor(48)
	dialog"[LOCKE]: Follow me."
	_0ad04f()
	sleep(1/4)
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(2/15)
		objAction(objIndex, 26, false)
		sleep(4/15)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	mapFlagSet(785, false)
	mapFlagSet(787, true)
	mapFlagSet(789, true)
	mapFlagSet(511, true)
	mapFlagSet(8, true)
	setUserControl(true)
end

map55_touch0=map55_touch1:=map55_touch2:=||do
	if mapFlagGet(6) then return end
	if mapFlagGet(496) or mapFlagGet(434) then return end
	--_0a715b
	mapFlagSet(496, true)
	mapFlagSet(460, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"Wait!"
	sleep(1/2)
	dialog"Hey! Oh, it's you.\nProceed."
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
end

map55_touch4=||do
	if not mapFlagGet(73) or mapFlagGet(74) then return end
	createObj(5)
	charSetParty(5, 1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 28, 39)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(5, true)
	sortObjects()
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("[SABIN]: Hey!\nWait. I'm going too!", {bottomOfScreen=true})
	objSetSolid(5, false)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	objSetSolid(5, true)
	mapFlagSet(73, false)
	mapFlagSet(770, false)
	objStatusAnd(5, 0x4008)
	objIncHP(5, math.huge)
	objIncMP(5, math.huge)
end

map55_npc0=map55_npc17:=map55_npc18:=map55_npc19:=map55_npc20:=||do
	setCharSwitchFlags(0xde)
	if mapFlagGet(420) then return _0a71ba() end
	dialog("This is Figaro, the desert castle.", {bottomOfScreen=true})
end

-- map55 only
local _0a75b0=||do
	dialog"Who'd have thought air could be so precious!"
end

-- map55 only
local _0a75c4=||do
	dialog"FIRE!!!"
end

map55_npc1=||do
	if mapFlagGet(72) then
		--_0a75a0
		setCharSwitchFlags(0xde)
		charSwitch{
			{4, _0a71ba},
		}
		if mapFlagGet(164) then
			_0a75b0()
		else
			dialog"We sighted Kefka in the area."
		end
	elseif mapFlagGet(504) then
		_0a75c4()
	else
		dialog"Figaro and the Empire are allies!"
	end
end

map55_npc2=||do
	if mapFlagGet(72) then
		--_0a75c8
		setCharSwitchFlags(0xde)
		charSwitch{
			{4, _0a71ba},
		}
		if mapFlagGet(164) then
			_0a75b0()
		else
			dialog"That girl…\nwrapped in a fireball…\nHeaded off to the west…"
		end
	elseif mapFlagGet(504) then
		_0a75c4()
	else
		dialog"Figaro Castle is the most modern structure in the world!"
	end
end

map55_npc9=||do
	dialog"Weapons and items manufactured here are sent to South Figaro."
end

map55_npc10=||do
	if mapFlagGet(164) then
		--_0a75e6
		dialog"Kefka's “one shy of a six pack!”"
	else
		dialog"The Empire has smashed the 3 cities on the southern continent. Just a matter of time 'til they come up here."
	end
end

map55_touch3=||do
	if not mapFlagGet(72) then return end
	setCharSwitchFlags(0xde)
	charSwitch{
		{5, ||do
			if mapFlagGet(74) then return end
			_0ac5c1()
			if mapFlagGet(416) then return end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 3)
			end}
			SetPartyForCharFlag()
			charSetParty(5, 0)
			sortObjects()
			_0acfe6()
			setCharSwitchFlags(0xde)
			_0ac770()
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 3)
				sleep(2/15)
				objSetDir(objIndex, 1)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(2/15)
				objSetDir(objIndex, 0)
			end}
			mapFlagSet(73, true)
			mapFlagSet(770, true)
			if not mapFlagGet(7) then
				dialog("[SABIN]: This's like old times!\nI have to wander around for a while!", {bottomOfScreen=true})
				mapFlagSet(7, true)
			end
--_0a8a4f
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 8)
				objMove(objIndex, 0, 3)
				objSetVisible(objIndex, false)
			end}
			deleteObj(5)
			sortObjects()
			objSetSolid(50, false)
			objSetSolid(51, false)
			objScript{objIndex=50, cb=|objIndex|do
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			sleep(1/2)
			objSetSolid(50, true)
			objSetSolid(51, true)
			PartyHideAllExceptLeaderAndGiveUserControl()
		end},
		{4, ||do
			if not mapFlagGet(432) or mapFlagGet(7) then return end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 3)
			end}
			SetPartyForCharFlag()
			partySetChars(4, 255, 255, 255)
			objScript{objIndex=4, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
			sleep(1)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 33, false)
			end}
			dialog"[EDGAR]: If only [SABIN] were here…"
			objSetSolid(50, false)
			objSetSolid(51, false)
			objSetSolid(52, false)
			objSetSolid(4, false)
			objScript{objIndex=4, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			sleep(1)
			objSetSolid(52, true)
			objSetSolid(50, true)
			objSetSolid(51, true)
			objSetSolid(4, true)
			PartyHideAllExceptLeaderAndGiveUserControl()
		end},
	}
end

-- also called by map59_npc3 ... should I put it in figaro castle common?
map55_start=||do
	if mapFlagGet(222) then
		--_0ad4aa
		-- hmm this was a function decoded as object-script...
		-- ... however it's called from map55_start() i.e. event-script...
		setMapLayer{layer=3, x=27, y=9, w=4, h=2, data={2, 74, 0, 65, 5, 67, 0, 132}, refresh=true}
		setMapLayer{layer=3, x=31, y=13, w=1, h=2, data={1, 4}, refresh=true}
		_0ad4be()
	end
	if mapFlagGet(511) then
		_0ad04f()
	end
	if mapFlagGet(438) or not mapFlagGet(779) then return end
	objScript{objIndex=35, cb=|objIndex|do
		repeat
			sleep(8/15)
			objMove(objIndex, 2, 4)
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 3, 8)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 1, 5)
			objMove(objIndex, 0, 4)
			objSetDir(objIndex, 2)
		until false
	end}
	objScript{objIndex=36, cb=|objIndex|do
		repeat
			sleep(8/15)
			objMove(objIndex, 2, 4)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 1, 8)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 4)
			objSetDir(objIndex, 2)
		until false
	end}
end

end	-- setfenv
