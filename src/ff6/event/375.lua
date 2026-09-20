return |env|do setfenv(1, env)
---------------- map375_ ----------------
-- Esper Mountain: Caves

-- only called by map375
local _0b6a83=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
	end}
	sleep(1/2)
	playSound(186)
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
	end}
	fadeOut(4)
	waitForFade()
	objWaitFor(48)
	objWaitFor(49)
end

map375_touch2 = assert(SavePoint)

map375_touch7=||do
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
end
map375_touch8=||do
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 3)
	end}
end
map375_touch9=||do
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
end
map375_touch3=||do
	if not mapFlagGet(151) then return end
	playSound(169)
	setMapLayer{layer=1, x=11, y=51, w=1, h=3, data={85, 1, 220}}
	setMapLayer{layer=2, x=11, y=51, w=1, h=3, data={162, 222, 50}}
	refreshMapLayerChanges()
	_0b6a83()
	setMap{mapIndex=375, dir=2, pos={0x27, 0x33}, noFadeIn=true, async=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 43)
	end}
	_0b6a9f()
end
map375_touch4=||do
	if not mapFlagGet(151) then return end
	playSound(169)
	setMapLayer{layer=1, x=12, y=46, w=1, h=3, data={85, 1, 64}}
	setMapLayer{layer=2, x=12, y=46, w=1, h=3, data={162, 222, 50}}
	refreshMapLayerChanges()
	_0b6a83()
	setMap{mapIndex=375, dir=2, pos={0x27, 0x2e}, noFadeIn=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 38)
	end}
	_0b6a9f()
end
map375_touch5=||do
	if not mapFlagGet(151) then return end
	playSound(169)
	setMapLayer{layer=1, x=17, y=49, w=1, h=3, data={85, 1, 218}}
	setMapLayer{layer=2, x=17, y=49, w=1, h=3, data={162, 222, 50}}
	refreshMapLayerChanges()
	_0b6a83()
	setMap{mapIndex=375, dir=2, pos={0x2c, 0x31}, noFadeIn=true, async=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 41)
	end}
	_0b6a9f()
end
map375_touch0=||do
	if mapFlagGet(153) then return end
	if mapFlagGet(379) then return end
	setUserControl(true)
	mapFlagSet(1313, true)
	createObj(28)
	sortObjects()
	objSetVisible(28, true)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	objSetSolid(28, true)
	mapFlagSet(379, true)
	mapFlagSet(1313, false)
end

map375_touch1=||do
	if mapFlagGet(153) then return end
	if mapFlagGet(381) then return end
	setUserControl(true)
	mapFlagSet(1313, true)
	createObj(28)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 53, 61)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(28, true)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objAction(objIndex, 31, false)
		sleep(3/15)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objSetSolid(28, true)
	mapFlagSet(381, true)
	mapFlagSet(1313, false)
end
map375_start=||do
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
end
map375_touch6=||do
	if mapFlagGet(153) then return end
	mapFlagSet(379, false)
	mapFlagSet(380, false)
	mapFlagSet(381, false)
	mapFlagSet(388, false)
	setScreenLocked(true)
	fadeOutSong{speed=80}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 3)
	end}
	SetPartyForCharFlag()
	partySetChars(0, 1, 7, 8)
	sortObjects()
	mapFlagSet(1527, true)
	PartySetNotSolid()
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(1)
	objWaitFor(0)
	objWaitFor(8)
	objWaitFor(7)
	sleep(1)
	dialog("[RELM]: Are these.Espers?!", {async=true})
	sleep(6/4)
	fadeInSong{song=33, speed=112, altStart=true}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		sleep(5/15)
		objAction(objIndex, 13, true)
	end}
	waitForDialogWindow()
	sleep(1)
	playSound(195)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	sleep(1/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 10, true)
	end}
	sleep(1/4)
	objScript{objIndex=18, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objAction(objIndex, 24, false)
	end}
	sleep(2)
	objSetSolid(21, false)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(4/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(3/15)
			objAction(objIndex, 7, false)
			sleep(3/15)
			objAction(objIndex, 8, false)
			sleep(3/15)
			objAction(objIndex, 7, false)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(3/15)
			objAction(objIndex, 7, true)
			sleep(3/15)
			objAction(objIndex, 8, true)
			sleep(3/15)
			objAction(objIndex, 7, true)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
		sleep(1/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(3/15)
			objAction(objIndex, 4, false)
			sleep(3/15)
			objAction(objIndex, 5, false)
			sleep(3/15)
			objAction(objIndex, 4, false)
			sleep(3/15)
		until false
	end}
	sleep(3/4)
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog"[STRAGO]: What about you?"
	createObj(24)
	createObj(25)
	sortObjects()
	objSetVisible(24, true)
	objSetVisible(25, true)
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	sleep(6/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[TERRA]: I didn't think they'd look so… [PAUSE][CLEAR][LOCKE]: Gramps, take [RELM] and clear outta here!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(6/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	objWaitFor(8)
	objWaitFor(7)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 13, true)
	end}
	sleep(1/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
	end}
	sleep(3/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
	sleep(3/4)
	createObj(26)
	sortObjects()
	createObj(27)
	sortObjects()
	objSetVisible(26, true)
	objSetVisible(27, true)
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 15, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(15/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 10, false)
		sleep(4/15)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		sleep(12/15)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(9/15)
		objMove(objIndex, 2, 4)
	end}
	objWaitFor(8)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 0)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(6/15)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		sleep(8/15)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		sleep(14/15)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(15/4)
	objScript{objIndex=0, cb=|objIndex|do
		repeat
			objAction(objIndex, 16, false)
			sleep(1/15)
			objAction(objIndex, 17, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=7, cb=|objIndex|do
		repeat
			objAction(objIndex, 16, false)
			sleep(1/15)
			objAction(objIndex, 17, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(2)
	dialog("YURA: Halt!", {bottomOfScreen=true})
	objScript{objIndex=0, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		sleep(8/15)
		objSetDir(objIndex, 0)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(10/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 0)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		sleep(6/15)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(17)
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(8)
	objWaitFor(1)
	objWaitFor(7)
	sleep(2)
	playSound(24)
	sleep(3/4)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	dialog("[RELM]: What is it?\n[STRAGO]: I sense some immense magical power in [TERRA]… [PAUSE]It…frightens me.", {bottomOfScreen=true})
	flashScreenColor(128)
	playSound(23)
	sleep(5/4)
	flashScreenColor(128)
	playSound(23)
	sleep(6/4)
	disableFixedColorMath()
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("[LOCKE]: I wonder if she's gonna go ballistic again?!", {bottomOfScreen=true})
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	setFixedColorMathAdd(2, 3, 2)
	playSound(54)
	sleep(6/4)
	disableFixedColorMath()
	sleep(3/4)
	setFixedColorMathAdd(5, 3, 2)
	playSound(54)
	sleep(2)
	disableFixedColorMath()
	sleep(3/4)
	setFixedColorMathAdd(7, 3, 2)
	playSound(54)
	sleep(1)
	playSound(70)
	sleep(1/2)
	fadeOut(2)
	waitForFade()
	disableFixedColorMath()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 17, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 17, 21)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetPos(objIndex, 18, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 16, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 17, 24)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 18, 26)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 21, 27)
		objSetDir(objIndex, 0)
		changeLayerPriority(0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 20, 26)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 13, 23)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 22, 23)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 14, 26)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 12, 25)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 13, 28)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 9, 27)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetPos(objIndex, 16, 27)
		objSetDir(objIndex, 0)
	end}
	sleep(5/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	sleep(3/4)
	fadeIn(4)
	waitForFade()
	sleep(5/4)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog("YURA: You're somehow different…\n[PAUSE]I sense a familiar power radiating from you…[CLEAR][TERRA]: Yes.", {bottomOfScreen=true})
	objWaitFor(0)
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(9/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[STRAGO]: You're the Espers that fled through the sealed gate?[CLEAR]YURA: As a rule, we are not allowed to visit to your world.[CLEAR]We few had gathered near the gate, and were wondering how we could save the Espers that had been kidnapped.[CLEAR]It was just a coincidence that [TERRA] appeared when she did…", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(1/4)
	objScript{objIndex=0, cb=|objIndex|do
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 0)
	end}
	dialog("[TERRA]: I felt…\nyour presence.\nthrough the gate.[CLEAR]YURA: We bolted the moment [TERRA] opened the gate.\nBut once in your world, we lost control of our powers.", {bottomOfScreen=true})
	objWaitFor(0)
	sleep(3/4)
	objScript{objIndex=17, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 2)
	end}
	dialog("YURA: We completely leveled a city…and took some innocent lives…", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		sleep(3/15)
		objAction(objIndex, 32, false)
	end}
	dialog("[TERRA]: That's what happened to me! I lost all control of my power…", {bottomOfScreen=true})
	objWaitFor(0)
	sleep(1/2)
	objScript{objIndex=7, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, true)
			sleep(3/15)
			objSetDir(objIndex, 1)
			sleep(3/15)
		until false
	end}
	dialog("[STRAGO]: There must be something in your world that allows you to focus your power differently.[CLEAR]You must use caution while in our world…", {bottomOfScreen=true})
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	dialog("YURA: We are deeply sorry to have caused you humans such suffering and pain.", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objWaitFor(0)
	objWaitFor(1)
	objScript{objIndex=17, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	dialog("[LOCKE]: The past is history. The Empire seems to want to talk peace with you. Why not come with us?[CLEAR]YURA: They would forgive us so easily?", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("[LOCKE]: Let's go to Thamasa and talk with General Leo.\n[TERRA]: Right!", {bottomOfScreen=true})
	mapFlagSet(153, true)
	fadeOut(2)
	waitForFade()
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 9)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 3)
	end}
	objWaitFor(0)
	objWaitFor(1)
	objWaitFor(7)
	objWaitFor(8)
	PartySetNotSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	mapFlagSet(1311, true)
	mapFlagSet(1307, false)
	mapFlagSet(1527, false)
	setScreenLocked(false)
	setMap{mapIndex=341, dir=0, pos={0x18, 0x1b}, noFadeIn=true, async=true}
	playSong(42)
	SetPartyForCharFlag()
	partySetChars(0, 1, 7, 8)
	sortObjects()
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 24, 31)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetPos(objIndex, 25, 31)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 24, 28)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 23, 29)
		objSetDir(objIndex, 1)
	end}
	objWaitFor(48)
	objWaitFor(0)
	objWaitFor(1)
	objWaitFor(7)
	objWaitFor(8)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	fadeIn(2)
	sleep(5/4)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(5/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[LOCKE]: General Leo.[CLEAR]LEO: [LOCKE]…you're back! And you've made the Espers understand our desire for peace!"
	objWaitFor(16)
	sleep(1)
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(8)
	objWaitFor(7)
	objWaitFor(1)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(5/15)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: I am General Leo.\nMay I have your name, please?\nYURA: I am called Yura."
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	dialog"YURA: We have done something inexcusable to your people.[CLEAR]YURA: This probably isn't the time or place to ask for your forgiveness, but…"
	objWaitFor(16)
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: Speak no further.\nIt is we who owe you an apology. We hungered for your power…[CLEAR]How close we came to reenacting the War of the Magi!!![CLEAR]YURA: We must put this all behind us."
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: I believe our job is finally over! I, for one, could use some peace and quiet…[CLEAR][CELES]: Let's return to Vector."
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[LOCKE]: [CELES]…"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
		sleep(2/15)
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
	end}
	dialog"[CELES]: Please, not another word."
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	fadeOutSong{speed=240}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 35, false)
	end}
	sleep(3/4)
	dialog"[RELM]: I'm too hot, Grandpa.\n[STRAGO]: Kids!!"
	sleep(5/4)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(3/15)
		objSetDir(objIndex, 3)
		sleep(5/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	for i=1,5 do
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		repeat
			objAction(objIndex, 25, false)
			sleep(1/15)
			objAction(objIndex, 26, false)
			sleep(1/15)
		until false
	end}
	for i=1,3 do
		objScript{objIndex=0, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=26, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	mapFlagSet(1309, true)
	mapFlagSet(1527, true)
	sleep(5/4)
	playSound(205)
	sleep(5/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(3/4)
	playSong(22)
	createObj(18)
	sortObjects()
	objSetVisible(18, true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objWaitFor(48)
	sleep(3/4)
	playSound(106)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	playSound(106)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(6/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1)
	createObj(22)
	sortObjects()
	createObj(23)
	sortObjects()
	createObj(24)
	sortObjects()
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	for i=1,9 do
		playSound(120)
		objScript{objIndex=22, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
	end
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	playSound(45)
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	for i=1,2 do
		playSound(120)
		objScript{objIndex=22, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
	end
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	playSound(120)
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	for i=1,4 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("KEFKA: Hee, hee.!\nHow 'bout a little Magitek mayhem!", {async=true,bottomOfScreen=true})
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	waitForDialogWindow()
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objAction(objIndex, 15, true)
	end}
	sleep(3/4)
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	for i=1,3 do
		playSound(120)
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
	end
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 22, false)
		sleep(10/15)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	playSound(21)
	flashScreenColor(32)
	shakeScreen(250)
	flashScreenColor(32)
	sleep(1/2)
	objScript{objIndex=25, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 5)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		sleep(4/15)
		objAction(objIndex, 40, false)
	end}
	flashScreenColor(32)
	objWaitFor(25)
	objWaitFor(26)
	shakeScreen(248)
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 24, false)
		objDisableAnimation(objIndex)
		repeat
			objJumpHigh(objIndex)
			sleep(5/15)
		until false
	end}
	sleep(1/2)
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	playSound(21)
	flashScreenColor(32)
	shakeScreen(250)
	flashScreenColor(32)
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 40, false)
	end}
	flashScreenColor(32)
	objWaitFor(17)
	objWaitFor(1)
	objWaitFor(0)
	objWaitFor(8)
	objWaitFor(7)
	sleep(1/4)
	shakeScreen(248)
	sleep(3/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, true)
		sleep(4/15)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 34, false)
	end}
	for i=1,12 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(5/4)
	objWaitFor(16)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	dialog"LEO: Kefka! What ARE you doing?!\nKEFKA: G'ha, ha, ha! Emperor's orders![CLEAR]I'm to bring the Magicite remains of these Espers to his excellency! Behold! A Magicite mother lode!!"
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	createObj(27)
	sortObjects()
	objSetVisible(27, true)
	objSetSolid(27, false)
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 5)
	end}
	flashScreenColor(96)
	sleep(1/4)
	flashScreenColor(96)
	sleep(1/4)
	flashScreenColor(96)
	objSetVisible(19, false)
	deleteObj(19)
	sortObjects()
	playSound(109)
	flashScreenColor(96)
	createObj(28)
	objSetVisible(28, true)
	sortObjects()
	flashScreenColor(96)
	objSetVisible(27, false)
	deleteObj(27)
	sortObjects()
	playSound(109)
	flashScreenColor(96)
	objSetSolid(28, false)
	sleep(1/4)
	flashScreenColor(96)
	sleep(1/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 31, false)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objSetVisible(28, false)
	deleteObj(28)
	sleep(1)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	createObj(27)
	sortObjects()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 21)
	end}
	objSetVisible(27, true)
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 6)
	end}
	flashScreenColor(128)
	sleep(1/4)
	flashScreenColor(128)
	sleep(1/4)
	flashScreenColor(128)
	objSetVisible(21, false)
	deleteObj(21)
	sortObjects()
	playSound(109)
	flashScreenColor(128)
	createObj(28)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 29)
	end}
	objSetVisible(28, true)
	sortObjects()
	flashScreenColor(128)
	objSetVisible(27, false)
	deleteObj(27)
	sortObjects()
	playSound(109)
	flashScreenColor(128)
	sleep(1/4)
	flashScreenColor(128)
	sleep(1/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	sleep(1/4)
	objSetVisible(28, false)
	deleteObj(28)
	sleep(1)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(3/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	createObj(27)
	sortObjects()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 21)
	end}
	objSetVisible(27, true)
	sleep(1/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 7)
	end}
	flashScreenColor(32)
	sleep(1/4)
	flashScreenColor(32)
	sleep(1/4)
	flashScreenColor(32)
	objSetVisible(20, false)
	deleteObj(20)
	sortObjects()
	playSound(109)
	flashScreenColor(32)
	createObj(28)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 30)
	end}
	objSetVisible(28, true)
	sortObjects()
	flashScreenColor(32)
	objSetVisible(27, false)
	deleteObj(27)
	sortObjects()
	playSound(109)
	flashScreenColor(32)
	sleep(1/4)
	flashScreenColor(32)
	sleep(1/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 7)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objSetVisible(28, false)
	deleteObj(28)
	sleep(1)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(10/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog("KEFKA: Idiots!", {bottomOfScreen=true})
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 23, false)
	end}
	objWaitFor(48)
	dialog("KEFKA: I don't care for the appearance of this pitiful little hamlet…\nSo burn it!!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	for i=1,4 do
		playSound(120)
		objScript{objIndex=22, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
	end
	playSound(120)
	sleep(1)
	for i=1,2 do
		playSound(21)
		flashScreenColor(32)
		shakeScreen(254)
		flashScreenColor(32)
		sleep(1)
		flashScreenColor(32)
		shakeScreen(252)
		playSound(25)
		flashScreenColor(32)
		sleep(1)
	end
	flashScreenColor(32)
	shakeScreen(250)
	playSound(25)
	shakeScreen(252)
	for i=1,6 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	dialog("LEO: Kefka! No!", {async=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	waitForDialogWindow()
	shakeScreen(250)
	playSound(25)
	shakeScreen(252)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog"KEFKA: Shut up!"
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 23, false)
	end}
	playSound(120)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	playSound(120)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	playSound(120)
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1)
	playSound(21)
	flashScreenColor(32)
	shakeScreen(250)
	flashScreenColor(32)
	sleep(1)
	shakeScreen(248)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	fadeOut(2)
	playSound(205)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	mapFlagSet(394, true)
	mapFlagSet(1311, false)
	mapFlagSet(1527, false)
	mapFlagSet(1310, true)
	waitForFade()
	sortObjects()
	sleep(3/4)
	setScreenLocked(false)
	PartySetSolid()
	charSetParty(1, 0)
	charSetParty(0, 0)
	sortObjects()
	deleteObj(1)
	deleteObj(0)
	sortObjects()
	charResetStats(14, 15)
	createObj(14)
	charSetParty(14, 1)
	objSetSprite(14, 16)
	objSetPal(14, 0)
	charSetName(14, 15)
	sortObjects()
	charSetParty(8, 0)
	charSetParty(7, 0)
	sortObjects()
	deleteObj(8)
	deleteObj(7)
	sortObjects()
	_0acfbd()
	updateParty()
	setMap{mapIndex=341, dir=2, pos={0x16, 0x16}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 22)
		objAction(objIndex, 40, false)
	end}
	sortObjects()
	objSetSolid(28, true)
	objSetSolid(27, true)
	fadeIn(4)
	sleep(1/2)
	_0b6a37()
	_0b6a09()
end

map375_touch7=||do
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
end
map375_touch8=||do
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 3)
	end}
end
map375_touch9=||do
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
end
map375_touch3=||do
	if not mapFlagGet(151) then return end
	playSound(169)
	setMapLayer{layer=1, x=11, y=51, w=1, h=3, data={85, 1, 220}}
	setMapLayer{layer=2, x=11, y=51, w=1, h=3, data={162, 222, 50}}
	refreshMapLayerChanges()
	_0b6a83()
	setMap{mapIndex=375, dir=2, pos={0x27, 0x33}, noFadeIn=true, async=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 43)
	end}
	_0b6a9f()
end
map375_touch4=||do
	if not mapFlagGet(151) then return end
	playSound(169)
	setMapLayer{layer=1, x=12, y=46, w=1, h=3, data={85, 1, 64}}
	setMapLayer{layer=2, x=12, y=46, w=1, h=3, data={162, 222, 50}}
	refreshMapLayerChanges()
	_0b6a83()
	setMap{mapIndex=375, dir=2, pos={0x27, 0x2e}, noFadeIn=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 38)
	end}
	_0b6a9f()
end
map375_touch5=||do
	if not mapFlagGet(151) then return end
	playSound(169)
	setMapLayer{layer=1, x=17, y=49, w=1, h=3, data={85, 1, 218}}
	setMapLayer{layer=2, x=17, y=49, w=1, h=3, data={162, 222, 50}}
	refreshMapLayerChanges()
	_0b6a83()
	setMap{mapIndex=375, dir=2, pos={0x2c, 0x31}, noFadeIn=true, async=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 41)
	end}
	_0b6a9f()
end
map375_touch0=||do
	if mapFlagGet(153) then return end
	if mapFlagGet(379) then return end
	setUserControl(true)
	mapFlagSet(1313, true)
	createObj(28)
	sortObjects()
	objSetVisible(28, true)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	objSetSolid(28, true)
	mapFlagSet(379, true)
	mapFlagSet(1313, false)
end

map375_touch1=||do
	if mapFlagGet(153) then return end
	if mapFlagGet(381) then return end
	setUserControl(true)
	mapFlagSet(1313, true)
	createObj(28)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 53, 61)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(28, true)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objAction(objIndex, 31, false)
		sleep(3/15)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objSetSolid(28, true)
	mapFlagSet(381, true)
	mapFlagSet(1313, false)
end
map375_start=||do
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
end
map375_touch6=||do
	if mapFlagGet(153) then return end
	mapFlagSet(379, false)
	mapFlagSet(380, false)
	mapFlagSet(381, false)
	mapFlagSet(388, false)
	setScreenLocked(true)
	fadeOutSong{speed=80}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 3)
	end}
	SetPartyForCharFlag()
	partySetChars(0, 1, 7, 8)
	sortObjects()
	mapFlagSet(1527, true)
	PartySetNotSolid()
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(1)
	objWaitFor(0)
	objWaitFor(8)
	objWaitFor(7)
	sleep(1)
	dialog("[RELM]: Are these.Espers?!", {async=true})
	sleep(6/4)
	fadeInSong{song=33, speed=112, altStart=true}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		sleep(5/15)
		objAction(objIndex, 13, true)
	end}
	waitForDialogWindow()
	sleep(1)
	playSound(195)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	sleep(1/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 10, true)
	end}
	sleep(1/4)
	objScript{objIndex=18, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objAction(objIndex, 24, false)
	end}
	sleep(2)
	objSetSolid(21, false)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(4/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(3/15)
			objAction(objIndex, 7, false)
			sleep(3/15)
			objAction(objIndex, 8, false)
			sleep(3/15)
			objAction(objIndex, 7, false)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(3/15)
			objAction(objIndex, 7, true)
			sleep(3/15)
			objAction(objIndex, 8, true)
			sleep(3/15)
			objAction(objIndex, 7, true)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
		sleep(1/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(3/15)
			objAction(objIndex, 4, false)
			sleep(3/15)
			objAction(objIndex, 5, false)
			sleep(3/15)
			objAction(objIndex, 4, false)
			sleep(3/15)
		until false
	end}
	sleep(3/4)
	objScript{objIndex=7, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog"[STRAGO]: What about you?"
	createObj(24)
	createObj(25)
	sortObjects()
	objSetVisible(24, true)
	objSetVisible(25, true)
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	sleep(6/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[TERRA]: I didn't think they'd look so… [PAUSE][CLEAR][LOCKE]: Gramps, take [RELM] and clear outta here!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(6/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	objWaitFor(8)
	objWaitFor(7)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 13, true)
	end}
	sleep(1/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
	end}
	sleep(3/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
	sleep(3/4)
	createObj(26)
	sortObjects()
	createObj(27)
	sortObjects()
	objSetVisible(26, true)
	objSetVisible(27, true)
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 15, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(15/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 10, false)
		sleep(4/15)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		sleep(12/15)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(9/15)
		objMove(objIndex, 2, 4)
	end}
	objWaitFor(8)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 0)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(6/15)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		sleep(8/15)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		sleep(14/15)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(15/4)
	objScript{objIndex=0, cb=|objIndex|do
		repeat
			objAction(objIndex, 16, false)
			sleep(1/15)
			objAction(objIndex, 17, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=7, cb=|objIndex|do
		repeat
			objAction(objIndex, 16, false)
			sleep(1/15)
			objAction(objIndex, 17, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(2)
	dialog("YURA: Halt!", {bottomOfScreen=true})
	objScript{objIndex=0, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		sleep(8/15)
		objSetDir(objIndex, 0)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(10/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 0)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		sleep(6/15)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
		repeat
			objAction(objIndex, 0, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
			objAction(objIndex, 2, false)
			sleep(2/15)
			objAction(objIndex, 1, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(17)
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(8)
	objWaitFor(1)
	objWaitFor(7)
	sleep(2)
	playSound(24)
	sleep(3/4)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	dialog("[RELM]: What is it?\n[STRAGO]: I sense some immense magical power in [TERRA]… [PAUSE]It…frightens me.", {bottomOfScreen=true})
	flashScreenColor(128)
	playSound(23)
	sleep(5/4)
	flashScreenColor(128)
	playSound(23)
	sleep(6/4)
	disableFixedColorMath()
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("[LOCKE]: I wonder if she's gonna go ballistic again?!", {bottomOfScreen=true})
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	setFixedColorMathAdd(2, 3, 2)
	playSound(54)
	sleep(6/4)
	disableFixedColorMath()
	sleep(3/4)
	setFixedColorMathAdd(5, 3, 2)
	playSound(54)
	sleep(2)
	disableFixedColorMath()
	sleep(3/4)
	setFixedColorMathAdd(7, 3, 2)
	playSound(54)
	sleep(1)
	playSound(70)
	sleep(1/2)
	fadeOut(2)
	waitForFade()
	disableFixedColorMath()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 17, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 17, 21)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetPos(objIndex, 18, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 16, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 17, 24)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 18, 26)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 21, 27)
		objSetDir(objIndex, 0)
		changeLayerPriority(0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 20, 26)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 13, 23)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 22, 23)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 14, 26)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 12, 25)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 13, 28)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 9, 27)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetPos(objIndex, 16, 27)
		objSetDir(objIndex, 0)
	end}
	sleep(5/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
			objAction(objIndex, 8, false)
			sleep(2/15)
			objAction(objIndex, 7, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	sleep(3/4)
	fadeIn(4)
	waitForFade()
	sleep(5/4)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog("YURA: You're somehow different…\n[PAUSE]I sense a familiar power radiating from you…[CLEAR][TERRA]: Yes.", {bottomOfScreen=true})
	objWaitFor(0)
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(9/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[STRAGO]: You're the Espers that fled through the sealed gate?[CLEAR]YURA: As a rule, we are not allowed to visit to your world.[CLEAR]We few had gathered near the gate, and were wondering how we could save the Espers that had been kidnapped.[CLEAR]It was just a coincidence that [TERRA] appeared when she did…", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(1/4)
	objScript{objIndex=0, cb=|objIndex|do
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 0)
	end}
	dialog("[TERRA]: I felt…\nyour presence.\nthrough the gate.[CLEAR]YURA: We bolted the moment [TERRA] opened the gate.\nBut once in your world, we lost control of our powers.", {bottomOfScreen=true})
	objWaitFor(0)
	sleep(3/4)
	objScript{objIndex=17, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 2)
	end}
	dialog("YURA: We completely leveled a city…and took some innocent lives…", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		sleep(3/15)
		objAction(objIndex, 32, false)
	end}
	dialog("[TERRA]: That's what happened to me! I lost all control of my power…", {bottomOfScreen=true})
	objWaitFor(0)
	sleep(1/2)
	objScript{objIndex=7, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, true)
			sleep(3/15)
			objSetDir(objIndex, 1)
			sleep(3/15)
		until false
	end}
	dialog("[STRAGO]: There must be something in your world that allows you to focus your power differently.[CLEAR]You must use caution while in our world…", {bottomOfScreen=true})
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	dialog("YURA: We are deeply sorry to have caused you humans such suffering and pain.", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objWaitFor(0)
	objWaitFor(1)
	objScript{objIndex=17, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	dialog("[LOCKE]: The past is history. The Empire seems to want to talk peace with you. Why not come with us?[CLEAR]YURA: They would forgive us so easily?", {bottomOfScreen=true})
	objWaitFor(17)
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("[LOCKE]: Let's go to Thamasa and talk with General Leo.\n[TERRA]: Right!", {bottomOfScreen=true})
	mapFlagSet(153, true)
	fadeOut(2)
	waitForFade()
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 9)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 3)
	end}
	objWaitFor(0)
	objWaitFor(1)
	objWaitFor(7)
	objWaitFor(8)
	PartySetNotSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	mapFlagSet(1311, true)
	mapFlagSet(1307, false)
	mapFlagSet(1527, false)
	setScreenLocked(false)
	setMap{mapIndex=341, dir=0, pos={0x18, 0x1b}, noFadeIn=true, async=true}
	playSong(42)
	SetPartyForCharFlag()
	partySetChars(0, 1, 7, 8)
	sortObjects()
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 24, 31)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetPos(objIndex, 25, 31)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 24, 28)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 23, 29)
		objSetDir(objIndex, 1)
	end}
	objWaitFor(48)
	objWaitFor(0)
	objWaitFor(1)
	objWaitFor(7)
	objWaitFor(8)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	fadeIn(2)
	sleep(5/4)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(5/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[LOCKE]: General Leo.[CLEAR]LEO: [LOCKE]…you're back! And you've made the Espers understand our desire for peace!"
	objWaitFor(16)
	sleep(1)
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(8)
	objWaitFor(7)
	objWaitFor(1)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(5/15)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: I am General Leo.\nMay I have your name, please?\nYURA: I am called Yura."
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	dialog"YURA: We have done something inexcusable to your people.[CLEAR]YURA: This probably isn't the time or place to ask for your forgiveness, but…"
	objWaitFor(16)
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: Speak no further.\nIt is we who owe you an apology. We hungered for your power…[CLEAR]How close we came to reenacting the War of the Magi!!![CLEAR]YURA: We must put this all behind us."
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: I believe our job is finally over! I, for one, could use some peace and quiet…[CLEAR][CELES]: Let's return to Vector."
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[LOCKE]: [CELES]…"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
		sleep(2/15)
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
	end}
	dialog"[CELES]: Please, not another word."
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	fadeOutSong{speed=240}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 35, false)
	end}
	sleep(3/4)
	dialog"[RELM]: I'm too hot, Grandpa.\n[STRAGO]: Kids!!"
	sleep(5/4)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(3/15)
		objSetDir(objIndex, 3)
		sleep(5/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	for i=1,5 do
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		repeat
			objAction(objIndex, 25, false)
			sleep(1/15)
			objAction(objIndex, 26, false)
			sleep(1/15)
		until false
	end}
	for i=1,3 do
		objScript{objIndex=0, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=26, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	mapFlagSet(1309, true)
	mapFlagSet(1527, true)
	sleep(5/4)
	playSound(205)
	sleep(5/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(3/4)
	playSong(22)
	createObj(18)
	sortObjects()
	objSetVisible(18, true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	objWaitFor(48)
	sleep(3/4)
	playSound(106)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	playSound(106)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(6/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1)
	createObj(22)
	sortObjects()
	createObj(23)
	sortObjects()
	createObj(24)
	sortObjects()
	objSetVisible(22, true)
	objSetVisible(23, true)
	objSetVisible(24, true)
	for i=1,9 do
		playSound(120)
		objScript{objIndex=22, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
	end
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	playSound(45)
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	for i=1,2 do
		playSound(120)
		objScript{objIndex=22, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
	end
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	playSound(120)
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	for i=1,4 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("KEFKA: Hee, hee.!\nHow 'bout a little Magitek mayhem!", {async=true,bottomOfScreen=true})
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	waitForDialogWindow()
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objAction(objIndex, 15, true)
	end}
	sleep(3/4)
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	for i=1,3 do
		playSound(120)
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
	end
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 22, false)
		sleep(10/15)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	playSound(21)
	flashScreenColor(32)
	shakeScreen(250)
	flashScreenColor(32)
	sleep(1/2)
	objScript{objIndex=25, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 5)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		sleep(4/15)
		objAction(objIndex, 40, false)
	end}
	flashScreenColor(32)
	objWaitFor(25)
	objWaitFor(26)
	shakeScreen(248)
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 24, false)
		objDisableAnimation(objIndex)
		repeat
			objJumpHigh(objIndex)
			sleep(5/15)
		until false
	end}
	sleep(1/2)
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	playSound(120)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	playSound(21)
	flashScreenColor(32)
	shakeScreen(250)
	flashScreenColor(32)
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 40, false)
	end}
	flashScreenColor(32)
	objWaitFor(17)
	objWaitFor(1)
	objWaitFor(0)
	objWaitFor(8)
	objWaitFor(7)
	sleep(1/4)
	shakeScreen(248)
	sleep(3/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, true)
		sleep(4/15)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 34, false)
	end}
	for i=1,12 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(5/4)
	objWaitFor(16)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	dialog"LEO: Kefka! What ARE you doing?!\nKEFKA: G'ha, ha, ha! Emperor's orders![CLEAR]I'm to bring the Magicite remains of these Espers to his excellency! Behold! A Magicite mother lode!!"
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	createObj(27)
	sortObjects()
	objSetVisible(27, true)
	objSetSolid(27, false)
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 5)
	end}
	flashScreenColor(96)
	sleep(1/4)
	flashScreenColor(96)
	sleep(1/4)
	flashScreenColor(96)
	objSetVisible(19, false)
	deleteObj(19)
	sortObjects()
	playSound(109)
	flashScreenColor(96)
	createObj(28)
	objSetVisible(28, true)
	sortObjects()
	flashScreenColor(96)
	objSetVisible(27, false)
	deleteObj(27)
	sortObjects()
	playSound(109)
	flashScreenColor(96)
	objSetSolid(28, false)
	sleep(1/4)
	flashScreenColor(96)
	sleep(1/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 6, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
			objAction(objIndex, 8, true)
			sleep(2/15)
			objAction(objIndex, 7, true)
			sleep(2/15)
		until false
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 31, false)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objSetVisible(28, false)
	deleteObj(28)
	sleep(1)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	createObj(27)
	sortObjects()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 21)
	end}
	objSetVisible(27, true)
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 6)
	end}
	flashScreenColor(128)
	sleep(1/4)
	flashScreenColor(128)
	sleep(1/4)
	flashScreenColor(128)
	objSetVisible(21, false)
	deleteObj(21)
	sortObjects()
	playSound(109)
	flashScreenColor(128)
	createObj(28)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 29)
	end}
	objSetVisible(28, true)
	sortObjects()
	flashScreenColor(128)
	objSetVisible(27, false)
	deleteObj(27)
	sortObjects()
	playSound(109)
	flashScreenColor(128)
	sleep(1/4)
	flashScreenColor(128)
	sleep(1/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		repeat
			objAction(objIndex, 3, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
			objAction(objIndex, 5, false)
			sleep(2/15)
			objAction(objIndex, 4, false)
			sleep(2/15)
		until false
	end}
	sleep(1/4)
	objSetVisible(28, false)
	deleteObj(28)
	sleep(1)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(3/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(1)
	createObj(27)
	sortObjects()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 21)
	end}
	objSetVisible(27, true)
	sleep(1/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 7)
	end}
	flashScreenColor(32)
	sleep(1/4)
	flashScreenColor(32)
	sleep(1/4)
	flashScreenColor(32)
	objSetVisible(20, false)
	deleteObj(20)
	sortObjects()
	playSound(109)
	flashScreenColor(32)
	createObj(28)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 21, 30)
	end}
	objSetVisible(28, true)
	sortObjects()
	flashScreenColor(32)
	objSetVisible(27, false)
	deleteObj(27)
	sortObjects()
	playSound(109)
	flashScreenColor(32)
	sleep(1/4)
	flashScreenColor(32)
	sleep(1/4)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 7)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objSetVisible(28, false)
	deleteObj(28)
	sleep(1)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(10/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog("KEFKA: Idiots!", {bottomOfScreen=true})
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 23, false)
	end}
	objWaitFor(48)
	dialog("KEFKA: I don't care for the appearance of this pitiful little hamlet…\nSo burn it!!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	playSound(120)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	for i=1,4 do
		playSound(120)
		objScript{objIndex=22, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
	end
	playSound(120)
	sleep(1)
	for i=1,2 do
		playSound(21)
		flashScreenColor(32)
		shakeScreen(254)
		flashScreenColor(32)
		sleep(1)
		flashScreenColor(32)
		shakeScreen(252)
		playSound(25)
		flashScreenColor(32)
		sleep(1)
	end
	flashScreenColor(32)
	shakeScreen(250)
	playSound(25)
	shakeScreen(252)
	for i=1,6 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	dialog("LEO: Kefka! No!", {async=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	waitForDialogWindow()
	shakeScreen(250)
	playSound(25)
	shakeScreen(252)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog"KEFKA: Shut up!"
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 23, false)
	end}
	playSound(120)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	playSound(120)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	playSound(120)
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1)
	playSound(21)
	flashScreenColor(32)
	shakeScreen(250)
	flashScreenColor(32)
	sleep(1)
	shakeScreen(248)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	fadeOut(2)
	playSound(205)
	for i=1,8 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	mapFlagSet(394, true)
	mapFlagSet(1311, false)
	mapFlagSet(1527, false)
	mapFlagSet(1310, true)
	waitForFade()
	sortObjects()
	sleep(3/4)
	setScreenLocked(false)
	PartySetSolid()
	charSetParty(1, 0)
	charSetParty(0, 0)
	sortObjects()
	deleteObj(1)
	deleteObj(0)
	sortObjects()
	charResetStats(14, 15)
	createObj(14)
	charSetParty(14, 1)
	objSetSprite(14, 16)
	objSetPal(14, 0)
	charSetName(14, 15)
	sortObjects()
	charSetParty(8, 0)
	charSetParty(7, 0)
	sortObjects()
	deleteObj(8)
	deleteObj(7)
	sortObjects()
	_0acfbd()
	updateParty()
	setMap{mapIndex=341, dir=2, pos={0x16, 0x16}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 22)
		objAction(objIndex, 40, false)
	end}
	sortObjects()
	objSetSolid(28, true)
	objSetSolid(27, true)
	fadeIn(4)
	sleep(1/2)
	_0b6a37()
	_0b6a09()
end

end	-- setfenv
