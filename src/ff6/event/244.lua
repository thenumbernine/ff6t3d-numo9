local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map244_ ----------------
-- Vector Ziggurat Roof

local BanquetTalkCounter = require 'ff6.event.vector'!.BanquetTalkCounter

--_0c86eb:
map.npc[20]=||do
	dialog"Kefka's scum…\nIt serves him right!"
	if mapFlagGet(544) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(544, true)
end -- return

--_0c86ff:
map.npc[21]=||do
	dialog"My whole family was lost in the war…"
	if mapFlagGet(545) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(545, true)
end -- return

--_0c8713:
map.npc[22]=||do
	dialog"The war ended before we could use this machine…"
	if mapFlagGet(546) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(546, true)
end -- return

--_0c8727:
map.npc[23]=||do
	dialog"Kefka's in jail!"
	if mapFlagGet(547) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(547, true)
end -- return

--_0c87a6:
map.npc[24]=||do
	dialog"You're not wanted!"
	if mapFlagGet(549) then return end
	BanquetTalkCounter()
	mapFlagSet(549, true)
end -- return

--_0c92b1:
map.npc[25]=||do
	dialog"MAJESTY: General Leo's waiting in Albrook. Please head for Crescent Island and look for the Espers…"
end -- return

return map
