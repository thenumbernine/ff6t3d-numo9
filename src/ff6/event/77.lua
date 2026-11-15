local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map77_ ----------------
--- South Figaro: Arsenal

local UhHuh = require 'ff6.event.south-figaro'!.UhHuh

map.npc[2]=||do
	if eventFlagGet(164) then
		--_0a7869
		openShopMenu(60)
	else
		openShopMenu(5)
	end
end

map.npc[3]=||do
	if eventFlagGet(164) then
		--_0a7875
		openShopMenu(61)
	else
		openShopMenu(6)
	end
end

map.npc[0]=||do
	if eventFlagGet(259) then return UhHuh() end
	dialog"Imperial soldiers are pigs!\nGreen Suits live to brawl…"
end

map.npc[1]=||do
	if eventFlagGet(259) then return UhHuh() end
	dialog"Lower ranking soldiers like to brawl. Try humiliating them by stealing their clothes!"
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x1d, 0x13}, useStartEvent=true}
end
map.touch[1]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x23, 0x13}, useStartEvent=true}
end

return map
