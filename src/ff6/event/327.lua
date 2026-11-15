local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map327_ ----------------
-- Albrook: Armor Shop

map.start = require 'ff6.event.albrook'!.Start

map.npc[1]=||do
	if eventFlagGet(164) then
		dialog"I finished the Emperor's portrait. It was a true representation of the Emperor… but he hated it.[CLEAR]I ended selling it to Owzer, a rich man who lives in Jidoor."
	else
		dialog"Emperor Gestahl himself asked me to do his portrait…\nWhat if he doesn't like it…?"
	end
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(50)
	else
		openShopMenu(26)
	end
end

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x27, 0x15}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x27, 0x15}, useStartEvent=true}
	end
end

return map
