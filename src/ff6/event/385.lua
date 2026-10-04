return |env|do setfenv(1, env)
---------------- map385_ ----------------
-- Cave to the Sealed Gate: Lava Puzzle

-- only called by map385_start
local _0b2bc9=||do
	setMapLayer{layer=1, x=4, y=2, w=6, h=4, data={28, 28, 28, 115, 28, 132, 17, 28, 17, 28, 28, 28, 85, 28, 17, 28, 164, 98, 102, 17, 17, 28, 28, 98}}
	setMapLayer{layer=2, x=4, y=2, w=6, h=4, data={171, 172, 173, 242, 110, 243, 192, 110, 192, 171, 172, 173, 214, 126, 208, 6, 143, 241, 183, 127, 192, 20, 21, 209}}
	setMapLayer{layer=1, x=3, y=6, w=5, h=2, data={116, 118, 17, 17, 110, 28, 28, 17, 171, 126}}
	setMapLayer{layer=2, x=3, y=6, w=5, h=2, data={245, 246, 143, 208, 208, 171, 172, 127, 192, 192}}
	setMapLayer{layer=1, x=4, y=8, w=4, h=3, data={17, 17, 17, 110, 17, 17, 171, 171, 164, 110, 17, 17}}
	setMapLayer{layer=2, x=4, y=8, w=4, h=3, data={208, 143, 208, 143, 192, 127, 192, 127, 208, 143, 208, 143}}
	setMapLayer{layer=1, x=7, y=11, w=4, h=1, data={49, 171, 171, 17}}
	setMapLayer{layer=2, x=7, y=11, w=4, h=1, data={178, 180, 127, 192}}
	refreshMapLayerChanges()
end

-- only called by map385
local _0b2b24=||do
	setMapLayer{layer=1, x=4, y=2, w=6, h=4, data={17, 17, 17, 174, 174, 174, 17, 17, 17, 17, 17, 17, 85, 126, 17, 28, 164, 126, 102, 172, 171, 28, 28, 174}}
	setMapLayer{layer=2, x=4, y=2, w=6, h=4, data={208, 143, 208, 192, 208, 1, 192, 127, 192, 127, 192, 127, 214, 143, 208, 6, 143, 143, 183, 127, 192, 20, 203, 174}}
	setMapLayer{layer=1, x=3, y=6, w=5, h=2, data={116, 118, 17, 17, 83, 17, 28, 28, 171, 110}}
	setMapLayer{layer=2, x=3, y=6, w=5, h=2, data={245, 246, 143, 208, 208, 127, 173, 173, 192, 192}}
	setMapLayer{layer=1, x=4, y=8, w=4, h=3, data={17, 110, 17, 126, 17, 17, 110, 17, 164, 110, 171, 17}}
	setMapLayer{layer=2, x=4, y=8, w=4, h=3, data={208, 143, 208, 1, 192, 127, 192, 127, 208, 143, 208, 143}}
	setMapLayer{layer=1, x=7, y=11, w=4, h=1, data={178, 180, 17, 174}}
	setMapLayer{layer=2, x=7, y=11, w=4, h=1, data={127, 192, 127, 192}}
	refreshMapLayerChanges()
end

-- functions are the same
local _0b2b06=||do
	_0b2caa()
	_0b2dfa()
end
local _0b2cb3=||do
	_0b2caa()
	_0b2dfa()
end

timerAddrs[0x0b2c57]=||do
	if not mapFlagGet(496) then return _0b2b06() end
	_0b2bc9()
	mapFlagSet(502, false)
	mapFlagSet(501, true)
	playSound(152)
	startTimer{duration=144, timerIndex=2, cb=0x0b2bb2}
end

-- only called by map385
timerAddrs[0x0b2bb2]=||do
	if not mapFlagGet(496) then return _0b2b06() end
	_0b2b24()
	mapFlagSet(501, false)
	mapFlagSet(502, true)
	playSound(152)
	startTimer{duration=144, timerIndex=1, cb=0x0b2c57}
end

local _0b2cbc=||do
	setMapLayer{layer=1, x=10, y=4, w=4, h=6, data={83, 84, 85, 28, 99, 100, 101, 110, 115, 110, 132, 110, 28, 28, 17, 110, 17, 17, 17, 17, 17, 17, 110, 17}}
	setMapLayer{layer=2, x=10, y=4, w=4, h=6, data={143, 208, 143, 20, 127, 192, 127, 192, 243, 1, 245, 192, 171, 171, 192, 1, 208, 143, 208, 143, 192, 127, 192, 127}}
	setMapLayer{layer=1, x=14, y=7, w=1, h=4, data={171, 17, 126, 110}}
	setMapLayer{layer=2, x=14, y=7, w=1, h=4, data={1, 208, 192, 208}}
	setMapLayer{layer=1, x=6, y=11, w=5, h=1, data={164, 178, 180, 17, 174}}
	setMapLayer{layer=2, x=6, y=11, w=5, h=1, data={208, 127, 192, 127, 192}}
	refreshMapLayerChanges()
end

local _0b2d35=||do
	setMapLayer{layer=1, x=10, y=4, w=4, h=6, data={83, 110, 85, 28, 99, 110, 101, 83, 115, 110, 117, 83, 28, 17, 17, 99, 28, 173, 28, 28, 17, 17, 17, 17}}
	setMapLayer{layer=2, x=10, y=4, w=4, h=6, data={143, 208, 143, 20, 127, 192, 127, 20, 243, 1, 245, 192, 110, 127, 192, 243, 126, 143, 173, 172, 192, 127, 192, 127}}
	setMapLayer{layer=1, x=14, y=7, w=1, h=4, data={116, 28, 28, 17}}
	setMapLayer{layer=2, x=14, y=7, w=1, h=4, data={243, 126, 110, 208}}
	setMapLayer{layer=1, x=6, y=11, w=5, h=1, data={163, 49, 171, 17, 17}}
	setMapLayer{layer=2, x=6, y=11, w=5, h=1, data={208, 178, 180, 127, 192}}
	refreshMapLayerChanges()
end

timerAddrs[0x0b2d97]=||do
	if not mapFlagGet(497) then return _0b2cb3() end
	_0b2d35()
	mapFlagSet(502, false)
	mapFlagSet(501, true)
	playSound(152)
	startTimer{duration=144, timerIndex=2, cb=0x0b2d1e}
end

-- only called by map385
timerAddrs[0x0b2d1e]=||do
	if not mapFlagGet(497) then return _0b2cb3() end
	_0b2cbc()
	mapFlagSet(501, false)
	mapFlagSet(502, true)
	playSound(152)
	startTimer{duration=144, timerIndex=1, cb=0x0b2d97}
end

-- only called by map385
local _0b2dae=||do
	objIncHP(49, -8)
	objIncHP(50, -8)
	objIncHP(51, -8)
	objIncHP(52, -8)
end

-- only called by map385
local _0b2e1b=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 2, 6)
		objAction(objIndex, 40, false)
	end}
	_0b0e1c()
	_0b2dfa()
end

map385_touch0=||do
	if mapFlagGet(496) then return end
	_0b2cb3()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2bb2}
	mapFlagSet(496, true)
	mapFlagSet(498, true)
	mapFlagSet(499, false)
	mapFlagSet(500, false)
	sleep(144/60)
	mapFlagSet(501, true)
end
map385_touch1=||do
	if mapFlagGet(496) then return end
	_0b2cb3()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2bb2}
	mapFlagSet(496, true)
	mapFlagSet(499, true)
	mapFlagSet(498, false)
	mapFlagSet(500, false)
	sleep(144/60)
	mapFlagSet(501, true)
end

map385_start=||do
	if not mapFlagGet(496) then return _0b2bc9() end
	_0b2b24()
	if not mapFlagGet(497) then return _0b2d35() end
	_0b2cbc()
end

map385_touch2=||do
	if mapFlagGet(497) then return end
	_0b2b06()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2d1e}
	mapFlagSet(497, true)
	mapFlagSet(499, true)
	mapFlagSet(498, false)
	mapFlagSet(500, false)
	sleep(144/60)
	mapFlagSet(501, true)
end

map385_touch3=||do
	if mapFlagGet(497) then return end
	_0b2b06()
	setUserControl(true)
	startTimer{duration=1, timerIndex=0, cb=0x0b2d1e}
	mapFlagSet(497, true)
	mapFlagSet(500, true)
	mapFlagSet(498, false)
	mapFlagSet(499, false)
	sleep(144/60)
	mapFlagSet(501, true)
end

map385_touch4=map385_touch5:=map385_touch6:=map385_touch7:=map385_touch8:=map385_touch9:=map385_touch10:=map385_touch11:=map385_touch12:=map385_touch13:=map385_touch14:=map385_touch15:=map385_touch16:=map385_touch17:=map385_touch18:=map385_touch19:=map385_touch20:=||do
	if not mapFlagGet(501) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	playSound(80)
	flashScreenColor(32)
	_0b2dae()
	_0b2e1b()
end
map385_touch21=map385_touch22:=map385_touch23:=map385_touch24:=map385_touch25:=map385_touch26:=map385_touch27:=map385_touch28:=map385_touch29:=map385_touch30:=map385_touch31:=map385_touch32:=map385_touch33:=map385_touch34:=map385_touch35:=map385_touch36:=map385_touch37:=map385_touch38:=||do
	if not mapFlagGet(502) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	playSound(80)
	flashScreenColor(32)
	_0b2dae()
	_0b2e1b()
end
map385_touch39=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	playSound(80)
	flashScreenColor(32)
	_0b2dae()
	_0b2e1b()
end

end	-- setfenv
