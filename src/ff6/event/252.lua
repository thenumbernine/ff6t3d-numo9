local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map252_ ----------------
-- Vector: Castle Barracks

local BanquetTalkCounter = require 'ff6.event.vector'!.BanquetTalkCounter

map.npc[0]=||do
	dialog"The Espers surely came to free their friends…"
	if eventFlagGet(539) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(539, true)
end
map.npc[1]=||do
	dialog"The Magitek Research Facility's been dismantled."
	if eventFlagGet(540) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(540, true)
end
map.npc[2]=||do
	dialog"The Empire's talking peace now!"
	if eventFlagGet(541) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(541, true)
end
map.npc[3]=||do
	dialog"When the Emperor learned that Kefka used poison in battle, he imprisoned the fiend!"
	if eventFlagGet(542) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(542, true)
end

map.npc[4]=||do
	dialog"Phepppp. Returner scum!"
	if eventFlagGet(557) then return end
	eventBattle{eventBattleOptionsIndex=27, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not eventFlagGet(559) then goto _0c889f_2 end
	end
	--_0c8885
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not eventFlagGet(559) then goto _0c889f_2 end
	end
	--_0c8892
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not eventFlagGet(559) then goto _0c889f_2 end
	end
	--_0c889f
	eventVars[0] += 5
::_0c889f_2::
	fadeIn()
	waitForFade()
	dialog"Hm.\nNot bad!"
	BanquetTalkCounter()
	eventFlagSet(557, true)
end
map.npc[5]=||do
	dialog"Everything'll be settled after the banquet…"
	if eventFlagGet(558) then return end
	BanquetTalkCounter()
	eventFlagSet(558, true)
end

return map
