local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map25_ ----------------
-- Narshe: Armor Shop

local narsheEvents = require 'ff6.event.narshe'
local InitSong = narsheEvents!.InitSong

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x2e, 0x0c}, useStartEvent=true}
end

map.touch[1]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x2b, 0x0d}, useStartEvent=true}
end

map.start = InitSong

map.npc[0]=||do
	if eventFlagGet(164) then
		--_0cd274
		openShopMenu(69)
	elseif eventFlagGet(107) then
		--_0cd271
		openShopMenu(42)
	else
		openShopMenu(1)
	end
end

return map
