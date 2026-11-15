local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map85_ ----------------
--- South Figaro: Item Shop

local UhHuh = require 'ff6.event.south-figaro'!.UhHuh
map.npc[0] = require 'ff6.event.76'.npc![0]

map.npc[2]=||do
	if eventFlagGet(164) then
		--_0a788d
		openShopMenu(63)
	else
		openShopMenu(8)
	end
end

map.npc[1]=||do
	if eventFlagGet(259) then return UhHuh() end
	dialog"Avoid the armored soldiers! They have no sense of humor!"
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x2c, 0x20}, useStartEvent=true}
end

return map
