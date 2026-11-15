local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map70_ ----------------
-- Cave to South Figaro: Turtle Room (Locke/Celes)

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

local ChooseAScenarioKupo = require 'ff6.event.story-3-fork'!.ChooseAScenarioKupo

map.touch[1]=||do
	if eventFlagGet(176) then return end
	eventFlagSet(176, true)
	spcInterrupt(0xc00082)
	playSound(6)
	dialog"[LOCKE]: What IS that noise?"
	nop()
	spcInterrupt(0xff0082)
end

map.touch[0]=||do
	if eventFlagGet(30) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	shakeScreen(247)
	playSound(165)
	sleep(10/4)
	dialog"[LOCKE]: Huh?\n[CELES]: Something's coming outta the wall!!"
	spcInterrupt(0x000882)
	sleep(1/4)
	shakeScreen(244)
	spcInterrupt(0xff0082)
	eventBattle{eventBattleOptionsIndex=67, background=63}
	PostBattle()
	fadeIn()
	sleep(1)
	dialog"[LOCKE]: Whew!!!\nLooks like we're in the clear!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	eventFlagSet(30, true)
	objSetVisible(49, false)
	fadeOut()
	sleep(16/4)
	eventFlagSet(460, false)
	eventFlagSet(809, false)
	return ChooseAScenarioKupo()	-- in ff6.event.story-3-fork
end

map.touch[2] = require 'ff6.event.73'.touch![1]

return map
