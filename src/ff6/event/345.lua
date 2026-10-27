local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map345_ ----------------
-- Thamasa: Armory

local thamasaEvents = require 'ff6.event.thamasa'
local IveNeverSeenYouBefore = thamasaEvents!.IveNeverSeenYouBefore

map.start = thamasaEvents!.Start

map.touch[0]=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x0e, 0x27}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x0e, 0x27}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x0e, 0x27}, useStartEvent=true}
	end
end

map.touch[1]=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x14, 0x27}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x14, 0x27}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x14, 0x27}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if mapFlagGet(164) then
		openShopMenu(72)
	elseif not mapFlagGet(125) then
		return IveNeverSeenYouBefore()
	else
		openShopMenu(33)
	end
end
map.npc[1]=||do
	if mapFlagGet(164) then
		openShopMenu(73)
	elseif not mapFlagGet(125) then
		return IveNeverSeenYouBefore()
	else
		openShopMenu(34)
	end
end

return map
