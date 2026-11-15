local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map26_ ----------------
-- Narshe: Item Shop

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x29, 0x18}, useStartEvent=true}
end

map.start = require 'ff6.event.30'!.start

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(71)
	elseif eventFlagGet(107) then
		openShopMenu(44)
	else
		openShopMenu(3)
	end
end

return map
