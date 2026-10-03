return |env|do setfenv(1, env)
---------------- map276_ ----------------
-- Gogo's Cave: First 3 Rooms

-- 276 only
local _0b7dd5=||do
	setMapLayer{layer=1, x=46, y=17, w=1, h=1, data={9}}
	setMapLayer{layer=1, x=47, y=16, w=6, h=6, data={129, 129, 130, 131, 131, 180, 232, 126, 142, 158, 232, 187, 187, 232, 232, 232, 187, 32, 13, 187, 187, 187, 13, 69, 86, 161, 162, 163, 84, 85, 1, 84, 85, 86, 1, 1}}
	setMapLayer{layer=2, x=47, y=16, w=6, h=5, data={1, 130, 130, 130, 1, 1, 193, 146, 146, 146, 195, 196, 54, 52, 64, 54, 52, 1, 70, 68, 69, 70, 68, 1, 1, 1, 1, 1, 1, 1}}
	refreshMapLayerChanges()
end

map276_touch43=||do
	fadeOutSong(32)
	playSound(209)
	flashScreenColor(128)
	sleep(3/4)
	playSound(73)
	sleep(3/4)
	_0b6acd()		-- common
	playSound(114)
	sleep(5/4)
	pixelateScreen(10)
	fadeOut(8)
	waitForFade()
	sleep(3/4)
	shakeScreen(252)
	setMap{mapIndex=1, dir=2, pos={0xed, 0x32}, async=true}
	endScript()
end

map276_start=||do
	battleFlagSet(71, false)
	mapFlagSet(458, false)
	objEnableCollisionEvent(16, true)
	objEnableCollisionEvent(17, true)
	objEnableCollisionEvent(18, true)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 46, 46}
	end
	if not mapFlagGet(496) then return end
	return _0b7dd5()
end

-- also map280_touch42
map276_touch0=map276_touch1:=map276_touch2:=map276_touch3:=map276_touch4:=map276_touch5:=map276_touch6:=map276_touch7:=map276_touch8:=map276_touch9:=map276_touch10:=map276_touch11:=map276_touch12:=map276_touch13:=map276_touch14:=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

-- also map280_touch35
map276_touch15=map276_touch16:=map276_touch17:=map276_touch18:=map276_touch19:=map276_touch20:=map276_touch21:=map276_touch22:=map276_touch23:=map276_touch24:=map276_touch25:=map276_touch26:=map276_touch27:=map276_touch28:=map276_touch29:=||do
	if not mapFlagGet(434) or not mapFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

map276_touch40=||do
	if not mapFlagGet(435) or not mapFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

-- also map280_touch36
map276_touch41=||do
	if not mapFlagGet(433) or not mapFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

map276_touch30=map276_touch31:=map276_touch32:=map276_touch33:=map276_touch34:=map276_touch35:=map276_touch36:=map276_touch37:=map276_touch38:=map276_touch39:=||do
	map276_touch0()
	map276_touch15()
end

map276_touch42=||do
	if mapFlagGet(496) then return end
	playSound(150)
	setMapLayer{layer=1, x=46, y=17, w=1, h=1, data={9}, refresh=true}
	_0b6acd()		-- common
	mapFlagSet(496, true)
	_0b7dd5()
	sleep(1/2)
	shakeScreen(248)
end

map276_npc0=map276_npc1:=map276_npc2:=||do
	playSound(45)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		sleep(4/15)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/4)
	fadeOut(8)
	waitForDialogWindow()
	waitForFade()
	setMap{mapIndex=276, dir=0, pos={0x25, 0x11}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 9)
	end}
	_0b6a9f()	-- common
end

end	-- setfenv
