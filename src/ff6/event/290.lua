local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map290_ ----------------
-- Maranda: Armor Shop

local map196_start = require 'ff6.event.196'!.start

map.start=||do
	setMapLayer{layer=2, x=44, y=4, w=1, h=1, data={211}, refresh=true}
	map196_start()
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(81)
	else
		openShopMenu(38)
	end
end

return map
