local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map244_ ----------------
-- Vector Ziggurat Roof

local BanquetTalkCounter = require 'ff6.event.vector'!.BanquetTalkCounter

--_0c86eb:
map.npc[20]=||do
	dialog"Kefka's scum…\nIt serves him right!"
	if eventFlagGet(544) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(544, true)
end -- return

--_0c86ff:
map.npc[21]=||do
	dialog"My whole family was lost in the war…"
	if eventFlagGet(545) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(545, true)
end -- return

--_0c8713:
map.npc[22]=||do
	dialog"The war ended before we could use this machine…"
	if eventFlagGet(546) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(546, true)
end -- return

--_0c8727:
map.npc[23]=||do
	dialog"Kefka's in jail!"
	if eventFlagGet(547) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(547, true)
end -- return

--_0c87a6:
map.npc[24]=||do
	dialog"You're not wanted!"
	if eventFlagGet(549) then return end
	BanquetTalkCounter()
	eventFlagSet(549, true)
end -- return

--_0c92b1:
map.npc[25]=||do
	dialog"MAJESTY: General Leo's waiting in Albrook. Please head for Crescent Island and look for the Espers…"
end -- return

return map
