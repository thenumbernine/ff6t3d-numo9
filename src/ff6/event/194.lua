local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map194_ ----------------
-- Kohlingen: General Store

local kohlingenEvents = require 'ff6.event.kohlingen'
local PlaySongKidsRunThroughTheCity = kohlingenEvents!.PlaySongKidsRunThroughTheCity
local PlaySongDayAfter = kohlingenEvents!.PlaySongDayAfter

-- also called by map192_start, map193_start, map197_start
map.start=||do
	if eventFlagGet(729) then return end
	if eventFlagGet(215) then
		PlaySongKidsRunThroughTheCity()
	elseif eventFlagGet(164) then
		PlaySongDayAfter()
	else
		playSong(42)
	end
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x0e, 0x0f}, useStartEvent=true}
end
map.touch[1]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x0b, 0x0d}, useStartEvent=true}
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(65)
	else
		openShopMenu(17)
	end
end
map.npc[1]=||do
	if eventFlagGet(164) then
		openShopMenu(66)
	else
		openShopMenu(18)
	end
end
map.npc[2]=||do
	if eventFlagGet(164) then
		openShopMenu(67)
	else
		openShopMenu(19)
	end
end

return map
