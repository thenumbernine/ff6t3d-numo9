local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map35_ ----------------
-- Narshe: Cliffs (WoR)

local commonEvents = require 'ff6.event.common'
local _0c9ad5 = commonEvents!._0c9ad5
local PostBattle = commonEvents!.PostBattle

local LandFromFall = require 'ff6.event.umaros-cave'!.LandFromFall

local _0c37c3=||do
	setMapLayer{layer=1, x=7, y=8, w=5, h=6, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 9, 9, 9, 9, 9, 85, 24, 25, 166, 108, 101, 146, 146, 146, 212, 244, 146, 146, 146, 212}, refresh=true}
end

map.touch[0]=||do
	if eventFlagGet(670) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	playSound(103)
	_0c9ad5()
	sleep(6/4)
	playSound(103)
	_0c9ad5()
	playSound(103)
	for i=1,20 do
		changeBackgroundPalette{func=1, color=1, intensity=3}
	end
	sleep(12/4)
	eventBattle{eventBattleOptionsIndex=119, background=63}
	PostBattle()
	setMapLayer{layer=3, x=8, y=9, w=3, h=4, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
	createObj(17)
	sortObjects()
	for i=1,20 do
		changeBackgroundPalette{func=1, color=1, intensity=3}
	end
	fadeIn(8)
	waitForFade()
	sleep(1/2)
	dialog("ESPER: You HUMANS freed me from that prison of ice?\nYou possess Magicite?!\nWho are you?![CLEAR]I sense war and destruction…\nCould that stupid war possibly have lasted a thousand years?[CLEAR]I can tell that you want to put a stop to the madness…\nLet's see if you are worthy!", {bottomOfScreen=true})
	sleep(6/4)
	playSound(103)
	for i=1,20 do
		changeBackgroundPalette{func=3, color=1, intensity=3}
	end
	objSetVisible(17, true)
	objSetVisible(16, false)
	sleep(6/4)
	objSetSolid(17, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	playSound(103)
	_0c9ad5()
	objSetVisible(17, false)
	sleep(1)
	dialog("\n[TAB 5]Received the Magicite\n[TAB 14]“Tritoch!”[END]Th", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	playSound(187)
	shakeScreen(243)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	_0c37c3()
	shakeScreen(243)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	eventFlagSet(1676, false)
	eventFlagSet(670, true)
	giveEsper(64)
	setUserControl(true)
end

map.start=||do
	if not eventFlagGet(670) then return end
	setMapLayer{layer=3, x=8, y=9, w=3, h=4, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
	return _0c37c3()
end

map.touch[1]=||do
	if not eventFlagGet(670) then return end
	dialog"There's an opening in the cliff. Hop into it?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			sleep(1/2)
			setScreenLocked(true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 9, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 2)
				objAction(objIndex, 23, false)
				objJump(objIndex)
				objMove(objIndex, 0, 1)
				changeLayerPriority(3)
			end}
			setMapLayer{layer=1, x=9, y=12, w=1, h=3, data={130, 26, 26}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objMove(objIndex, 2, 2)
			end}
			objSetVisible(49, false)
			sortObjects()
			eventFlagSet(460, true)
			fadeOutSong(128)
			playSound(186)
			fadeOut(8)
			waitForFade()
			sleep(16/4)
			setMap{mapIndex=281, dir=2, pos={0x0e, 0x37}, noFadeIn=true, async=true}
			playSound(186)
			LandFromFall()
			sleep(1/2)
			playSong(48)
		end,
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
			end}
			setUserControl(true)
		end
	)
end

return map
