return |env|do setfenv(1, env)
-- jidoor

-- called from maps 198, 200, 201, 207, 209
_0b441d=||do
	if mapFlagGet(164) then
		playSong(55)
	else
		playSong(42)
	end
end

-- called by maps 207, 208, 209
_0b4928=||do
	changeBackgroundPalette{func=7, color=7, intensity=3}
	for i=1,12 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
	end
end

-- called from map207, map209
_0b46d7=||do
	if mapFlagGet(601) then
		setMapLayer{layer=1, x=73, y=54, w=1, h=1, data={18}, refresh=true}
		if not mapFlagGet(374) then goto _0b46e9_2 end
	end
--_0b46e9
	mapFlagSet(1197, true)
::_0b46e9_2::
	if mapFlagGet(602) then
		setMapLayer{layer=1, x=75, y=55, w=1, h=1, data={18}, refresh=true}
		if not mapFlagGet(374) then goto _0b46fd_2 end
	end
--_0b46fd
	mapFlagSet(1198, true)
::_0b46fd_2::
	if mapFlagGet(603) then
		setMapLayer{layer=1, x=77, y=54, w=1, h=1, data={18}, refresh=true}
		if not mapFlagGet(374) then goto _0b4711_2 end
	end
--_0b4711
	mapFlagSet(1199, true)
::_0b4711_2::
	if mapFlagGet(604) then
		setMapLayer{layer=1, x=79, y=55, w=1, h=1, data={18}, refresh=true}
		if not mapFlagGet(374) then goto _0b4725_2 end
	end
--_0b4725
	mapFlagSet(1200, true)
::_0b4725_2::
	return
end

end	-- setfenv
