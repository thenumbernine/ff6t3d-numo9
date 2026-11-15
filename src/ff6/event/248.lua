local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map248_ ----------------
-- Vector: Armor Shop

map.touch[0]=||do
	if eventFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x0b, 0x2b}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x0b, 0x2b}, useStartEvent=true}
	end
end

map.npc[0]=||do
	openShopMenu(28)
end

return map
