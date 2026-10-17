return |env|do setfenv(1, env)
---------------- map334_ ----------------
-- Kefka's Tower: Exterior

-- called by 334 only
local _0a03e7=||do
	setScreenLocked(true)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(1/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 15, false)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 8)
		objEnableAnimation(objIndex)
	end}
	fadeOut()
	waitForFade()
	_0c2109()	-- common
end

-- called by 334 only
local _0c0f5e=||do
	objScript{objIndex=19, block=true, cb=|objIndex|do
		sleep(4/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
		changeLayerPriority(2)
	end}
	setScreenLocked(true)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
	end}
	fadeOut()
	waitForFade()
	_0c0f7d()	-- common
end

-- 334 only
local _0c11ae=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	for i=1,10 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 5, 7}
	end
	for i=1,4 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 5, 7}
	end
	for i=1,2 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 5, 6}
	end
	for i=1,2 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 5, 5}
	end
end

-- 334 only
local _0c14a6=||do
	setMapLayer{layer=1, x=30, y=50, w=1, h=2, data={69, 69}}
	refreshMapLayerChanges()
end

map334_touch0=||do
	if not mapFlagGet(432) or not mapFlagGet(436) or not mapFlagGet(496) then return end
	_0a03e7()
end
map334_touch1=||do
	if not mapFlagGet(432) or not mapFlagGet(436) or not mapFlagGet(497) then return end
	_0a03e7()
end
map334_touch2=||do
	if not mapFlagGet(432) or not mapFlagGet(436) or not mapFlagGet(498) then return end
	_0a03e7()
end
map334_touch6=||do
	if not mapFlagGet(436) or not mapFlagGet(496) then return end
	_0c0f5e()
	_0c2109()	-- common
end
map334_touch7=||do
	if not mapFlagGet(436) or not mapFlagGet(497) then return end
	_0c0f5e()
	_0c2109()	-- common
end
map334_touch8=||do
	if not mapFlagGet(436) or not mapFlagGet(498) then return end
	_0c0f5e()
	_0c2109()	-- common
end

-- also map303_touch2
map334_touch11=map334_touch15:=map334_touch19:=map334_touch21:=map334_touch23:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 36, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
end

-- also map287_touch1 map303_touch1
map334_touch10=map334_touch14:=map334_touch18:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
end

-- also map287_touch0
map334_touch9=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
end

map334_touch12=map334_touch22:=map334_touch24:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 2)
		objEnableAnimation(objIndex)
	end}
end

-- also map303_touch0
map334_touch13=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 3)
		objEnableAnimation(objIndex)
	end}
end

map334_touch16=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 6)
		objEnableAnimation(objIndex)
	end}
end
map334_touch17=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 5)
		objEnableAnimation(objIndex)
	end}
end
map334_touch20=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 5)
		objEnableAnimation(objIndex)
	end}
end

map334_start=||do
	changeMapPalette(15, 16)
	_0c11ae()

	--begin _0c10e6
	changeMapPalette(14, 12)
	if not mapFlagGet(438) then
		objScript{objIndex=19, cb=|objIndex|do
			repeat
				objSetSpeed(objIndex, 2)
				objSetPos(objIndex, 69, 10)
				objMove(objIndex, 3, 8)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				mapFlagSet(496, true)
				sleep(10/15)
				mapFlagSet(496, false)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 3, 8)
				objMove(objIndex, 3, 1)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				mapFlagSet(497, true)
				sleep(10/15)
				mapFlagSet(497, false)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 8)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 8)
				objMove(objIndex, 3, 8)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 7)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				mapFlagSet(498, true)
				sleep(10/15)
				mapFlagSet(498, false)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 4)
			until false
		end}
	end
	--end _0c10e6

	if not mapFlagGet(127) then return end
	_0c14a6()
end

map334_touch3=||do
	if mapFlagGet(127) or not mapFlagGet(435) or not mapFlagGet(436) then return end
	_0c14a6()
	playSound(187)
	mapFlagSet(127, true)
end
map334_touch4=||do
	if mapFlagGet(127) or not mapFlagGet(432) or not mapFlagGet(436) then return end
	_0c14a6()
	playSound(187)
	mapFlagSet(127, true)
end

map334_touch5=||do
	if mapFlagGet(116) then return end
	eventBattle{eventBattleOptionsIndex=100, background=63}
	PostBattle()
	fadeIn()
	waitForFade()
	playSound(187)
	shakeScreen(246)
	sleep(1/2)
	playSound(187)
	for i=1,24 do
		changeSpritePalette{func=4, color=7, intensity=3, 240, 255}
		playSound(10)
		sleep(8/60)
	end
	for i=1,31 do
		changeSpritePalette{func=1, color=4, intensity=3, 240, 255}
	end
	sleep(8/60)
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3, 240, 255}
	end
	shakeScreen(244)
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	mapFlagSet(1714, false)
	_0c11ae()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 36, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 22, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	sleep(1/2)
	mapFlagSet(116, true)
	_0c17df()
	setUserControl(true)
end

end	-- setfenv
