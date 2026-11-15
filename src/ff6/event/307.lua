local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map307_ ----------------
-- Tzen: Item Shop

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x15, 0x17}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x15, 0x17}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(54)
	else
		openShopMenu(31)
	end
end

map.start = require 'ff6.event.tzen'!.Start

return map
