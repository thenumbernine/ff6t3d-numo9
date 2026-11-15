local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map406_ ----------------
-- Ancient Castle: Interior

local commonEvents = require 'ff6.event.common'
local _0c9ad5 = commonEvents!._0c9ad5

map.start=||do
	changeMapPalette(14, 21)
	tintColors(7, 224, 239)
end

map.npc[17]=map.npc[18]:=||do
	playSound(103)
	flashScreenColor(128)
	sleep(1)
	for i=1,24 do
		changeSpritePalette{func=4, color=7, intensity=3, 224, 239}
		playSound(10)
		sleep(8/60)
	end
	for i=1,31 do
		changeSpritePalette{func=1, color=7, intensity=3, 224, 239}
	end
	sleep(8/60)
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3, 224, 239}
	end
	eventFlagSet(1686, false)
	objSetVisible(19, false)
	objSetVisible(33, false)
	objSetVisible(34, false)
	sleep(1/2)
	dialog("\n[TAB 7]Odin turned into a\n[TAB 9]Magicite shard…[END][TAB 11]", {bottomOfScreen=true})
	giveEsper(65)
	eventFlagSet(200, true)
	sleep(1/2)
	playSound(141)
	_0c9ad5()		-- common
	setUserControl(true)
end

map.touch[0]=||do
	if not eventFlagGet(436) then return end
	playSound(150)
	sleep(3/4)
	shakeScreen(242)
	playSound(187)
	sleep(1/2)
	shakeScreen(242)
	eventFlagSet(734, true)
	setUserControl(true)
end

return map
