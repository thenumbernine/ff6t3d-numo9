return |env|do setfenv(1, env)
---------------- map175_ ----------------
-- Serpent Trench: Caves

-- map175 only
local _0aee5a=||do
	setMapLayer{layer=1, x=47, y=38, w=6, h=6, data={0, 0, 17, 28, 84, 106, 0, 0, 17, 28, 17, 83, 17, 17, 17, 28, 17, 0, 28, 28, 28, 28, 28, 17, 28, 28, 241, 28, 28, 178, 179, 180, 28, 178, 179, 232}, refresh=true}
	setMapLayer{layer=2, x=49, y=42, w=1, h=1, data={1}, refresh=true}
end

map175_touch3=||do
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	setUserControl(true)
	_0aee5a()
	playSound(234)
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=-8}
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		sleep(5/60)
	end
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
end

map175_touch0=||do
	setMap{mapIndex=2, dir=2, pos={0x53, 0x43}, vehicle=1}
	vehicleScript{cb=||do
		moveVehicle{dir=36, dist=14}
		sleep(3/60)
		moveVehicle{dir=17, dist=7}
		moveVehicle{dir=32, dist=16}
		sleep(1/60)
		if not mapFlagGet(295) then return _0a8b8e() end
		endScript()
	end}
end

map175_touch1=||do
	setMap{mapIndex=2, dir=2, pos={0x1f, 0x21}, vehicle=1}
	vehicleScript{cb=||do
		moveVehicle{dir=4, dist=4}
		sleep(2/60)
		moveVehicle{dir=48, dist=16}
		sleep(32/60)
		moveVehicle{dir=8, dist=22}
		sleep(4/60)
		moveVehicle{dir=68, dist=16}
		if not mapFlagGet(295) then return _0a8be3() end
		return map175_touch2()
	end}
end

map175_touch2=||do
	if not mapFlagGet(496) then return end
	setMap{mapIndex=175, zUpper=true, dir=2, pos={0x0b, 0x13}}
end

map175_start=||do
	if not mapFlagGet(496) then return end
	setMapLayer{layer=3, x=46, y=38, w=7, h=7, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
	return _0aee5a()
end

end	-- setfenv
