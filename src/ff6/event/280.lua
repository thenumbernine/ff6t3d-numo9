return |env|do setfenv(1, env)
---------------- map280_ ----------------
-- Gogo's Cave: Last 2 Rooms

-- 280 only
local _0b7e36=||do
	setMapLayer{layer=1, x=12, y=51, w=1, h=1, data={9}}
	setMapLayer{layer=1, x=14, y=51, w=1, h=2, data={77, 93}}
	setMapLayer{layer=1, x=6, y=54, w=1, h=2, data={42, 58}}
	refreshMapLayerChanges()
end

local _0b812c
_0b812c=||do
	shakeScreen(251)
	objScript{objIndex=49, cb=|objIndex|do
		changeLayerPriority(3)
	end}
	scrollBackgroundLayer{layer=2, hscroll=0, vscroll=16}
	sleep(2)
	scrollBackgroundLayer{layer=2, hscroll=0, vscroll=0}
	playSound(187)
	shakeScreen(248)
	_0b6a37()	-- commmon
	startTimer{duration=256, timerIndex=0, pauseInMenu=true, cb=||do
		setUserControl(false)
		shakeScreen(251)
		scrollBackgroundLayer{layer=2, hscroll=0, vscroll=-128}
		if not mapFlagGet(497) or mapFlagGet(437) then
			--_0b8170
			sleep(1/4)
			objScript{objIndex=49, cb=|objIndex|do
				changeLayerPriority(2)
				objAction(objIndex, 9, false)
			end}
			scrollBackgroundLayer{layer=2, hscroll=0, vscroll=0}
			playSound(187)
			objWaitFor(49)
			sleep(1/2)
			shakeScreen(248)
			sleep(6/4)
			if not mapFlagGet(295) then return _0b812c() end
		elseif not mapFlagGet(497) or mapFlagGet(447) then
			--_0b818a
			sleep(1/4)
			objScript{objIndex=49, cb=|objIndex|do
				objAction(objIndex, 9, false)
			end}
			scrollBackgroundLayer{layer=2, hscroll=0, vscroll=0}
			playSound(187)
			objWaitFor(49)
			sleep(1/2)
			shakeScreen(248)
			sleep(6/4)
			if not mapFlagGet(295) then return _0b812c() end
		else
			sleep(1/4)
			scrollBackgroundLayer{layer=2, hscroll=0, vscroll=0}
			playSound(187)
			shakeScreen(248)
			sleep(1)
			fadeOut(1)
			waitForFade()
			GameOver()
		end
	end}
end

-- 280 only
local _0b8017=||do
	setMapLayer{layer=1, x=12, y=54, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=12, y=54, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8053=||do
	setMapLayer{layer=1, x=8, y=50, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=8, y=50, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8044=||do
	setMapLayer{layer=1, x=8, y=48, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=8, y=48, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8026=||do
	setMapLayer{layer=1, x=4, y=54, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=4, y=54, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8035=||do
	setMapLayer{layer=1, x=1, y=50, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=1, y=50, w=1, h=1, data={18}, refresh=true}
end

map280_start=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 46, 46}
	end
	if mapFlagGet(396) then _0b7e36() end
end

map280_touch42 = assert(map276_touch0)
map280_touch35 = assert(map276_touch15)
map280_touch36 = assert(map276_touch41)

map280_touch30=||do
	if not mapFlagGet(435) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	_0b8017()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
end
map280_touch31=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	_0b8053()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end
map280_touch32=||do
	if not mapFlagGet(435) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
end
map280_touch33=||do
	if not mapFlagGet(434) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	_0b8053()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
end
map280_touch34=||do
	if not mapFlagGet(433) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
end
map280_touch37=||do
	if not mapFlagGet(435) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	_0b8026()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
end
map280_touch38=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	_0b8035()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end
map280_touch39=||do
	if not mapFlagGet(434) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	_0b8035()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
end
map280_touch40=||do
	if not mapFlagGet(433) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	_0b8017()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
end
map280_touch41=||do
	if not mapFlagGet(433) or not mapFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	_0b8026()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
end

map280_touch43=||do
	if mapFlagGet(396) then return end
	playSound(150)
	setMapLayer{layer=1, x=12, y=51, w=1, h=1, data={9}, refresh=true}
	_0b6acd()	-- common
	mapFlagSet(396, true)
	_0b7e36()
	sleep(1/2)
	shakeScreen(248)
end
map280_touch26=||do
	stopTimer(0)
	mapFlagSet(450, false)
	_0b6a37()	-- commmon
	setMap{mapIndex=277, dir=2, pos={0x05, 0x1c}}
end
map280_touch27=||do
	stopTimer(0)
	mapFlagSet(450, false)
	_0b6a37()	-- commmon
	setMap{mapIndex=279, dir=2, pos={0x16, 0x04}}
end
map280_touch28=map280_touch29:=||do
	if mapFlagGet(496) then return end
	setMapLayer{layer=2, x=3, y=8, w=9, h=6, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}}
	setMapLayer{layer=2, x=21, y=6, w=11, h=3, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}}
	refreshMapLayerChanges()
	mapFlagSet(496, true)
	mapFlagSet(437, true)
	mapFlagSet(450, true)
	setUserControl(true)
	_0b812c()
end

map280_touch0=map280_touch1:=map280_touch2:=map280_touch3:=map280_touch4:=map280_touch5:=map280_touch6:=map280_touch7:=map280_touch8:=map280_touch9:=||do
	if mapFlagGet(437) then return end
	mapFlagSet(437, true)
end
map280_touch10=map280_touch11:=map280_touch12:=map280_touch13:=||do
	if mapFlagGet(447) then return end
	mapFlagSet(447, true)
end
map280_touch14=map280_touch15:=map280_touch16:=map280_touch17:=map280_touch18:=map280_touch19:=||do
	if mapFlagGet(497) then return end
	mapFlagSet(497, true)
end
map280_touch20=map280_touch21:=map280_touch22:=map280_touch23:=map280_touch24:=map280_touch25:=||do
	if not mapFlagGet(497) then return end
	mapFlagSet(497, false)
end

end	-- setfenv
