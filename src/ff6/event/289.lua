local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map289_ ----------------
-- Maranda: Weapon Shop

map.npc[0]=||do
	if mapFlagGet(164) then
		openShopMenu(80)
	else
		openShopMenu(37)
	end
end

local map196_start = require 'ff6.event.196'!.start

map.start[]=||do
	setMapLayer{layer=2, x=54, y=12, w=1, h=1, data={210}, refresh=true}
	map196_start()
end

return map
