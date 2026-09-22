return |env|do setfenv(1, env)
---------------- map300_ ----------------
-- Darill's Tomb: Downstairs

-- 300 only
local _0a4226=||do
	setMapLayer{layer=1, x=79, y=3, w=1, h=2, data={4, 20}, refresh=true}
end

-- 300 only
local _0a4299=||do
	objSetSolid(49, false)
	objSetSolid(16, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 9, true)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 3)
		sleep(2/15)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	mapFlagSet(694, true)
	objSetSolid(49, true)
end

-- 300 only
local _0af286=||do
	setMapLayer{layer=1, x=61, y=32, w=1, h=1, data={102}, refresh=true}
end

map300_touch6 = assert(SavePoint)

map300_touch0=||do
	if mapFlagGet(691) or not mapFlagGet(432) or not mapFlagGet(436) then return end
	mapFlagSet(691, true)
	playSound(44)
	_0af286()
	sleep(1/2)
	playSound(235)
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=9}
	sleep(1)
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
end
map300_touch1=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(235)
	if mapFlagGet(693) then
		objScript{objIndex=16, cb=|objIndex|do
			objMove(objIndex, 2, 2)
		end}
		scrollBackgroundLayer{layer=3, hscroll=0, vscroll=-8}
		sleep(6/4)
		scrollBackgroundLayer{layer=3, hscroll=0, vscroll=0}
		objWaitFor(16)
		mapFlagSet(693, false)
		mapFlagSet(918, false)
	else
		objScript{objIndex=16, cb=|objIndex|do
			objMove(objIndex, 0, 2)
		end}
		scrollBackgroundLayer{layer=3, hscroll=0, vscroll=8}
		sleep(6/4)
		scrollBackgroundLayer{layer=3, hscroll=0, vscroll=0}
		objWaitFor(16)
		mapFlagSet(693, true)
		mapFlagSet(918, true)
	end
end
map300_touch5=||do
	if not mapFlagGet(432) or not mapFlagGet(436) or mapFlagGet(696) then return end
	playSound(187)
	shakeScreen(241)
	mapFlagSet(696, true)
	return _0a4226(objIndex)
end
map300_touch2=||do
	if not mapFlagGet(433) or not mapFlagGet(436) or mapFlagGet(694) or not mapFlagGet(693) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	_0a4299()
end
map300_touch3=||do
	if not mapFlagGet(433) or not mapFlagGet(436) or mapFlagGet(694) or not mapFlagGet(693) then return end
	return _0a4299()
end
map300_touch4=||do
	if not mapFlagGet(434) or not mapFlagGet(436) or not mapFlagGet(694) then return end
	objSetSolid(49, false)
	objSetSolid(16, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 7)
		sleep(2/15)
		objAction(objIndex, 15, false)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	mapFlagSet(694, false)
	objSetSolid(49, true)
end

map300_start=||do
	if mapFlagGet(696) then
		_0a4226()
	end
	if mapFlagGet(693) then
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetPos(objIndex, 72, 10)
		end}
		setMapLayer{layer=3, x=72, y=7, w=10, h=4, data={2, 8, 8, 8, 2, 8, 8, 8, 8, 8, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, refresh=true}
	end
	if mapFlagGet(694) then
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetPos(objIndex, 79, 7)
		end}
	end
	if not mapFlagGet(691) then return end
	setMapLayer{layer=3, x=58, y=36, w=1, h=4, data={7, 10, 0, 0}, refresh=true}
	setMapLayer{layer=3, x=64, y=36, w=1, h=4, data={7, 10, 0, 0}, refresh=true}
	setMapLayer{layer=3, x=58, y=41, w=2, h=4, data={1, 1, 1, 1, 0, 0, 0, 0}, refresh=true}
	setMapLayer{layer=3, x=63, y=41, w=2, h=4, data={1, 1, 1, 1, 0, 0, 0, 0}, refresh=true}
	return _0af286()
end

end	-- setfenv
