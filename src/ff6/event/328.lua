local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map328_ ----------------
-- Albrook: Item Shop

map.start = require 'ff6.event.albrook'!.Start

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(48)
	else
		openShopMenu(24)
	end
end

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x07, 0x0f}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x07, 0x0f}, useStartEvent=true}
	end
end

return map
