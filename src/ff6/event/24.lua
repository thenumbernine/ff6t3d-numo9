local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map24_ ----------------
-- Narshe: Weapon Shop

local commonEvents = require 'ff6.event.common'
local _0c9ad5 = commonEvents!._0c9ad5
local _0acfbd = commonEvents!._0acfbd

local narsheEvents = require 'ff6.event.narshe'
local InitSong = narsheEvents!.InitSong

-- also map94_touch5, map94_touch6, map94_touch7, map162_touch1,
map.touch[1] = ||do
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
	fadeOutSong(48)
	sleep(1)
	fadeOut(8)
	waitForFade()
	playSong(184)
	_0acfbd()
	waitForSPC(3)
	fadeInPrevSong(32)
	fadeIn(8)
end

map.npc[2]=||do
	if eventFlagGet(182) then
		--_0c0b6c
		dialog"I'll stay here.\nThis is my home."
		return
	end
	dialog"I've been waiting for you! [PAUSE]\nI wanted to give you this."
	createObj(17)
	sortObjects()
	sleep(1/2)
	playSound(103)
	_0c9ad5()
	objSetVisible(17, true)
	_0c9ad5()
	dialog"I ran a Weapon Shop for 70 years!\nThis stone gives off an eerie aura![CLEAR]If I melted it, and forged a sword, it'd be powerful![CLEAR]Well?\nMake this stone into a sword?\n[PROMPT] Leave it the stone “Ragnarok”\n[PROMPT] Make it the sword “Ragnarok”"
	return callForDialogResult(
		||do
			dialog"Right."
			playSound(103)
			_0c9ad5()
			objSetVisible(17, false)
			_0c9ad5()
			playSound(141)
			giveEsper(70)
			eventFlagSet(182, true)
		end,
		||do
			dialog"Right."
			playSound(103)
			_0c9ad5()
			objSetVisible(17, false)
			_0c9ad5()
			giveItem(27)
			eventFlagSet(182, true)
		end
	)
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x20, 0x20}, useStartEvent=true}
end

map.start = InitSong

map.npc[0]=||do
	if eventFlagGet(164) then
		--_0cd25f
		openShopMenu(68)
	elseif eventFlagGet(107) then
		--_0cd25c
		openShopMenu(41)
	else
		openShopMenu(0)
	end
end

return map
