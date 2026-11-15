local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map232_ ----------------
-- Opera House: Backstage (Before Opera)

local commonEvents = require 'ff6.event.common'
local _0c1f9f = commonEvents!._0c1f9f
local _0ac8e1 = commonEvents!._0ac8e1
local PostBattle = commonEvents!.PostBattle

-- also map237_npc1, map238_npc2
map.npc[1]=||do
	if not eventFlagGet(272) then
		dialog"STAGE MASTER: Off limits!\nPlease turn around."
		return
	end
	--_0ab45f
	if not eventFlagGet(496) then
		eventFlagSet(496, true)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
	end

	--_0ab46c
	if eventFlagGet(853) then
		dialog"STAGE MASTER: The Impresario asked me to have you press the far right switch."
	--_0ab476
	elseif not eventFlagGet(164) then
		dialog"STAGE MASTER: Enter the room to the far left of the stage, then make for the framework above the stage."
	else
		--_0ab480
		dialog"STAGE MASTER: Don't press the wrong switch, or…"
	end
end

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(44)
	setMapLayer{layer=1, x=120, y=25, w=1, h=1, data={135}, refresh=true}
	eventFlagSet(853, false)
end

map.touch[1]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(44)
	setMapLayer{layer=1, x=118, y=25, w=1, h=1, data={135}, refresh=true}
	sleep(1/4)
	playSound(187)
	setMapLayer{layer=1, x=118, y=27, w=1, h=1, data={1}}
	setMapLayer{layer=2, x=118, y=28, w=1, h=2, data={63, 62}}
	refreshMapLayerChanges()
	for i=1,6 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1/4)
	playSound(186)
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		changeLayerPriority(3)
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 5)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 5)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	objWaitFor(48)
	objWaitFor(49)
	waitForFade()
	setMap{mapIndex=231, zUpper=true, dir=0, pos={0x16, 0x16}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(false)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		changeLayerPriority(0)
	end}
	fadeIn()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(16/15)
	end}
	if eventFlagGet(903) then
		--_0ab6d6
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 0)
			sleep(8/15)
			objMove(objIndex, 0, 2)
		end}
		eventBattle{eventBattleOptionsIndex=134, background=63}
		PostBattle()
		eventFlagSet(903, false)
		eventFlagSet(879, false)
		eventFlagSet(818, true)
		setMap{mapIndex=237, zUpper=true, dir=3, pos={0x3c, 0x2c}, useStartEvent=true, async=true}
		sleep(1/2)
		_0c1f9f()
		dialog"Looks like we're gonna have to save the day once again!"
		return
	end
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(6/15)
		objAction(objIndex, 9, false)
		sleep(16/15)
		objAction(objIndex, 9, true)
		sleep(4/15)
		objAction(objIndex, 9, false)
		objAction(objIndex, 8, false)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 2)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 8)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	sleep(26/4)
	fadeOut()
	objWaitFor(49)
	waitForFade()
	setMap{mapIndex=237, zUpper=true, dir=0, pos={0x42, 0x27}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 3)
	end}
	fadeIn()
	sleep(1)
	playSound(187)
	setMapLayer{layer=1, x=65, y=38, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	objSetVisible(49, true)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(1/15)
		objAction(objIndex, 36, false)
		objEnableAnimation(objIndex)
	end}
	sleep(1/2)
	setMapLayer{layer=1, x=65, y=38, w=3, h=2, data={11, 12, 13, 27, 28, 29}, refresh=true}
	objWaitFor(49)
	dialog"\n[TAB 14]Surprise![END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.touch[2]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(44)
	setMapLayer{layer=1, x=117, y=25, w=1, h=1, data={134}, refresh=true}
	setMap{mapIndex=239, zUpper=true, dir=0, pos={0x10, 0x25}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	fadeIn()
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 50, false)
	end}
	sleep(1/2)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
	end
	sleep(1/2)
	playSound(200)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 14, 34)
		repeat
			objAction(objIndex, 50, false)
			sleep(1/15)
			objAction(objIndex, 50, true)
			sleep(1/15)
		until false
	end}
	sleep(40/60)
	playSound(200)
	objScript{objIndex=27, cb=|objIndex|do
		objSetPos(objIndex, 18, 38)
		repeat
			objAction(objIndex, 50, false)
			sleep(2/15)
			objAction(objIndex, 50, true)
			sleep(3/15)
		until false
	end}
	sleep(24/60)
	playSound(200)
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 16, 35)
		repeat
			objAction(objIndex, 50, false)
			sleep(3/15)
			objAction(objIndex, 50, true)
			sleep(4/15)
		until false
	end}
	sleep(8/60)
	playSound(200)
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 18, 37)
		repeat
			objAction(objIndex, 50, false)
			sleep(5/15)
			objAction(objIndex, 50, true)
			sleep(8/15)
		until false
	end}
	sleep(3/60)
	playSound(200)
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 18, 34)
		repeat
			objAction(objIndex, 50, false)
			sleep(2/15)
			objAction(objIndex, 50, true)
			sleep(1/15)
		until false
	end}
	sleep(1/60)
	playSound(200)
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 15, 35)
		repeat
			objAction(objIndex, 50, false)
			sleep(3/15)
			objAction(objIndex, 50, true)
			sleep(5/15)
		until false
	end}
	sleep(10/60)
	playSound(200)
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 17, 37)
		repeat
			objAction(objIndex, 50, false)
			sleep(7/15)
			objAction(objIndex, 50, true)
			sleep(1/15)
		until false
	end}
	sleep(11/60)
	playSound(200)
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 14, 37)
		repeat
			objAction(objIndex, 50, false)
			sleep(1/15)
			objAction(objIndex, 50, true)
			sleep(1/15)
		until false
	end}
	sleep(8/60)
	playSound(200)
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 15, 37)
		repeat
			objAction(objIndex, 50, false)
			sleep(2/15)
			objAction(objIndex, 50, true)
			sleep(3/15)
		until false
	end}
	sleep(4/60)
	playSound(200)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 16, 39)
		repeat
			objAction(objIndex, 50, false)
			sleep(3/15)
			objAction(objIndex, 50, true)
			sleep(1/15)
		until false
	end}
	sleep(8/60)
	playSound(200)
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 15, 34)
		repeat
			objAction(objIndex, 50, false)
			sleep(6/15)
			objAction(objIndex, 50, true)
			sleep(3/15)
		until false
	end}
	sleep(1/60)
	playSound(200)
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 18, 35)
		repeat
			objAction(objIndex, 50, false)
			sleep(1/15)
			objAction(objIndex, 50, true)
			sleep(3/15)
		until false
	end}
	sleep(2/60)
	playSound(200)
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 14, 38)
		repeat
			objAction(objIndex, 50, false)
			sleep(2/15)
			objAction(objIndex, 50, true)
			sleep(2/15)
		until false
	end}
	sleep(3/60)
	playSound(200)
	objScript{objIndex=28, cb=|objIndex|do
		objSetPos(objIndex, 19, 38)
		repeat
			objAction(objIndex, 50, false)
			sleep(4/15)
			objAction(objIndex, 50, true)
			sleep(1/15)
		until false
	end}
	sleep(2)
	setMap{mapIndex=232, zUpper=true, dir=0, pos={0x75, 0x1b}, noFadeIn=true, useStartEvent=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 119, 29)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(49, true)
	fadeIn()
	eventFlagSet(496, true)
end

map.touch[3]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(151)
	setMapLayer{layer=1, x=116, y=25, w=1, h=1, data={135}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=116, y=25, w=1, h=1, data={134}, refresh=true}
end

map.start=||do
	spcInterrupt(0xff1081)
	_0ac8e1()
end

return map
