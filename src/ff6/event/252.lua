local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map252_ ----------------
-- Vector: Castle Barracks

local BanquetTalkCounter = require 'ff6.event.vector'!.BanquetTalkCounter

map.npc[0]=||do
	dialog"The Espers surely came to free their friends…"
	if mapFlagGet(539) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(539, true)
end
map.npc[1]=||do
	dialog"The Magitek Research Facility's been dismantled."
	if mapFlagGet(540) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(540, true)
end
map.npc[2]=||do
	dialog"The Empire's talking peace now!"
	if mapFlagGet(541) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(541, true)
end
map.npc[3]=||do
	dialog"When the Emperor learned that Kefka used poison in battle, he imprisoned the fiend!"
	if mapFlagGet(542) or not mapFlagGet(124) or mapFlagGet(316) then return end
	BanquetTalkCounter()
	mapFlagSet(542, true)
end

map.npc[4]=||do
	dialog"Phepppp. Returner scum!"
	if mapFlagGet(557) then return end
	eventBattle{eventBattleOptionsIndex=27, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not mapFlagGet(559) then goto _0c889f_2 end
	end
	--_0c8885
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not mapFlagGet(559) then goto _0c889f_2 end
	end
	--_0c8892
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not mapFlagGet(559) then goto _0c889f_2 end
	end
	--_0c889f
	eventVars[0] += 5
::_0c889f_2::
	fadeIn()
	waitForFade()
	dialog"Hm.\nNot bad!"
	BanquetTalkCounter()
	mapFlagSet(557, true)
end
map.npc[5]=||do
	dialog"Everything'll be settled after the banquet…"
	if mapFlagGet(558) then return end
	BanquetTalkCounter()
	mapFlagSet(558, true)
end

return map
