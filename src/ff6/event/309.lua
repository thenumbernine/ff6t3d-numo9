local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map309_ ----------------
-- Tzen: Weapon Shop

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x06, 0x18}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x06, 0x18}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(52)
	else
		openShopMenu(29)
	end
end

map.start = require 'ff6.event.tzen'!.Start

return map
