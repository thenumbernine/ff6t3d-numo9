local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map27_ ----------------
-- Narshe: Relic Shop

local narsheEvents = require 'ff6.event.narshe'
local InitSong = narsheEvents!.InitSong

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x1d, 0x1b}, useStartEvent=true}
end

map.start = InitSong

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(70)
	elseif eventFlagGet(107) then
		openShopMenu(43)
	else
		openShopMenu(2)
	end
end

return map
