local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map350_ ----------------
-- Thamasa: Relic Shop

local thamasaEvents = require 'ff6.event.thamasa'
local IveNeverSeenYouBefore = thamasaEvents!.IveNeverSeenYouBefore

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x28, 0x20}, useStartEvent=true}
	elseif eventFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x28, 0x20}, useStartEvent=true}
	elseif eventFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x28, 0x20}, useStartEvent=true}
	end
end

map.start=||do
	setMapLayer{layer=2, x=44, y=4, w=1, h=1, data={208}, refresh=true}
	thamasaEvents!.Start()
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(75)
	elseif not eventFlagGet(125) then
		return IveNeverSeenYouBefore()
	else
		openShopMenu(45)
	end
end

return map
