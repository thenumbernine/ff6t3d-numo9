local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- jidoor

-- called from maps 198, 200, 201, 207, 209
--_0b441d
M.InitSong=||do
	if eventFlagGet(164) then
		playSong(55)	-- TheMagicHouse
	else
		playSong(42)	-- KidsRunThroughTheCity
	end
end

-- consolidated from a few matching functions
M.InitSongIfNeeded=||do
	if eventFlagGet(438) then return end
	M.InitSong()
end

-- called by maps 207, 208, 209
M._0b4928=||do
	changeBackgroundPalette{func=7, color=7, intensity=3}
	for i=1,12 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
	end
end

-- called from map207, map209
M._0b46d7=||do
	if eventFlagGet(601) then
		setMapLayer{layer=1, x=73, y=54, w=1, h=1, data={18}, refresh=true}
		if not eventFlagGet(374) then goto _0b46e9_2 end
	end
--_0b46e9
	eventFlagSet(1197, true)
::_0b46e9_2::
	if eventFlagGet(602) then
		setMapLayer{layer=1, x=75, y=55, w=1, h=1, data={18}, refresh=true}
		if not eventFlagGet(374) then goto _0b46fd_2 end
	end
--_0b46fd
	eventFlagSet(1198, true)
::_0b46fd_2::
	if eventFlagGet(603) then
		setMapLayer{layer=1, x=77, y=54, w=1, h=1, data={18}, refresh=true}
		if not eventFlagGet(374) then goto _0b4711_2 end
	end
--_0b4711
	eventFlagSet(1199, true)
::_0b4711_2::
	if eventFlagGet(604) then
		setMapLayer{layer=1, x=79, y=55, w=1, h=1, data={18}, refresh=true}
		if not eventFlagGet(374) then goto _0b4725_2 end
	end
--_0b4725
	eventFlagSet(1200, true)
::_0b4725_2::
	return
end

return M
