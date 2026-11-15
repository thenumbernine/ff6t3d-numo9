local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map394_ ----------------
-- Floating Island: Exterior

local commonEvents = require 'ff6.event.common'
local _0ad033 = commonEvents!._0ad033
local _0b0e1c = commonEvents!._0b0e1c
local PostBattle = commonEvents!.PostBattle
local GameOver = commonEvents!.GameOver
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfe6 = commonEvents!._0acfe6
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceDownAtNPC = commonEvents!.MoveToFaceDownAtNPC
local _0ac7fe = commonEvents!._0ac7fe
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty

local floatingContinentEvents = require 'ff6.event.floating-continent'
local _0a5abe = floatingContinentEvents!._0a5abe
local _0a5806 = floatingContinentEvents!._0a5806
local _0ae46f = floatingContinentEvents!._0ae46f
local WorldRuined = floatingContinentEvents!.WorldRuined
local _0ad97a = floatingContinentEvents!._0ad97a
local _0ad995 = floatingContinentEvents!._0ad995

map.touch[20] = commonEvents!.SavePoint

-- 394 only
local _0ad9fc=||do
	_0b0e1c()
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objScrollTo(objIndex)
	end}
	objSetVisible(3, true)
	charSetParty(3, 0)
	sortObjects()
	updateParty()
	objScript{objIndex=3, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[SHADOW]: I sold my skills to the Empire…\nI have no right to fight together with you."
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 5)
		objAction(objIndex, 15, true)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		objAction(objIndex, 9, false)
		objAction(objIndex, 2, false)
		objMove(objIndex, 1, 3)
		objSetVisible(objIndex, false)
	end}
	deleteObj(3)
	sortObjects()
	eventFlagSet(755, false)
	_0acfe6()
end

-- 394 only
local _0adb2b=||do
	setMapLayer{layer=1, x=18, y=8, w=5, h=4, data={34, 50, 50, 202, 20, 50, 82, 83, 20, 20, 51, 68, 17, 79, 132, 73, 16, 147, 51, 43}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adb46=||do
	setMapLayer{layer=1, x=25, y=14, w=6, h=5, data={86, 33, 34, 51, 82, 82, 79, 49, 50, 51, 160, 23, 34, 82, 33, 34, 35, 39, 50, 68, 49, 50, 51, 55, 83, 84, 65, 67, 149, 71}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adb6b=||do
	setMapLayer{layer=1, x=25, y=13, w=6, h=6, data={20, 38, 4, 49, 50, 51, 86, 49, 51, 82, 82, 82, 50, 82, 83, 20, 20, 23, 35, 68, 17, 160, 160, 39, 51, 68, 33, 34, 35, 55, 83, 84, 49, 50, 149, 71}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adb96=||do
	setMapLayer{layer=1, x=40, y=9, w=2, h=3, data={73, 255, 89, 49, 68, 65}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adba3=||do
	setMapLayer{layer=1, x=40, y=8, w=1, h=3, data={16, 16, 16}}
	refreshMapLayerChanges()
end

-- 394 only
local _0ad5d5=||do
	setMapLayer{layer=1, x=40, y=6, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=39, y=5, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad5f0=||do
	setMapLayer{layer=1, x=39, y=5, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 16, 74}, refresh=true}
end

-- 394 only
local _0ad602=||do
	setMapLayer{layer=1, x=32, y=16, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=31, y=15, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad566=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		sleep(3/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	playSound(48)
	objSetVisible(49, false)
	sortObjects()
end

-- 394 only
local _0ad577=||do
	objSetVisible(49, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
end

-- 394 only
local _0ad61d=||do
	setMapLayer{layer=1, x=31, y=15, w=3, h=4, data={24, 25, 26, 103, 254, 104, 56, 57, 58, 181, 16, 181}, refresh=true}
end

-- 394 only
local _0adbad=||do
	setMapLayer{layer=1, x=45, y=11, w=2, h=4, data={20, 17, 20, 33, 165, 49, 255, 66}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adbbc=||do
	setMapLayer{layer=1, x=46, y=11, w=2, h=5, data={20, 22, 48, 33, 16, 49, 16, 65, 16, 81}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adbcd=||do
	setMapLayer{layer=1, x=38, y=31, w=3, h=6, data={97, 133, 0, 20, 97, 175, 20, 48, 43, 20, 102, 59, 132, 74, 75, 228, 229, 225}}
	setMapLayer{layer=1, x=36, y=28, w=1, h=1, data={162}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adbec=||do
	setMapLayer{layer=1, x=39, y=31, w=3, h=6, data={100, 133, 0, 20, 97, 175, 20, 48, 43, 20, 102, 59, 132, 74, 59, 228, 229, 71}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adc05=||do
	setMapLayer{layer=1, x=40, y=31, w=3, h=6, data={100, 133, 0, 20, 97, 175, 20, 20, 20, 20, 20, 20, 132, 132, 98, 228, 71, 72}}
	refreshMapLayerChanges()
end

-- 394 only
local _0ad6ce=||do
	setMapLayer{layer=1, x=67, y=39, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=66, y=38, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad6e9=||do
	setMapLayer{layer=1, x=66, y=38, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 16, 74}, refresh=true}
end

-- 394 only
local _0ad6fb=||do
	setMapLayer{layer=1, x=42, y=17, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=41, y=16, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad716=||do
	setMapLayer{layer=1, x=41, y=16, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 16, 74}, refresh=true}
end

-- 394 only
local _0ad77c=||do
	setMapLayer{layer=1, x=40, y=24, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=39, y=23, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad797=||do
	setMapLayer{layer=1, x=39, y=23, w=3, h=4, data={8, 105, 26, 103, 254, 104, 56, 57, 58, 72, 16, 74}, refresh=true}
end

-- 394 only
local _0ad7a9=||do
	setMapLayer{layer=1, x=63, y=31, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=62, y=30, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad7c4=||do
	setMapLayer{layer=1, x=62, y=30, w=3, h=4, data={24, 25, 26, 103, 254, 104, 56, 57, 58, 72, 16, 74}, refresh=true}
end

-- 394 only
local _0ad82e=||do
	setMapLayer{layer=1, x=48, y=22, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=47, y=21, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad849=||do
	setMapLayer{layer=1, x=47, y=21, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 16, 74}, refresh=true}
end

-- 394 only
local _0ad85b=||do
	setMapLayer{layer=1, x=77, y=31, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=76, y=30, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
end

-- 394 only
local _0ad876=||do
	setMapLayer{layer=1, x=76, y=30, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 16, 74}, refresh=true}
end

-- 394 only
local _0adc1e=||do
	setMapLayer{layer=1, x=52, y=24, w=1, h=1, data={162}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adc26=||do
	setMapLayer{layer=1, x=53, y=27, w=3, h=7, data={233, 50, 249, 232, 9, 231, 219, 41, 220, 56, 57, 58, 72, 73, 74, 72, 73, 74, 227, 228, 229}}
	refreshMapLayerChanges()
end

-- 394 only
local _0adc42=||do
	setMapLayer{layer=1, x=53, y=28, w=3, h=7, data={67, 66, 49, 232, 9, 231, 219, 41, 220, 56, 57, 58, 72, 73, 74, 72, 73, 74, 227, 228, 229}}
	refreshMapLayerChanges()
end

-- only 394
local _0adc5e=||do
	setMapLayer{layer=1, x=59, y=39, w=1, h=1, data={162}}
	refreshMapLayerChanges()
end

-- only 394
local _0adc66=||do
	setMapLayer{layer=1, x=52, y=44, w=7, h=12, data={41, 41, 28, 233, 50, 50, 219, 57, 57, 233, 51, 66, 66, 219, 50, 51, 51, 232, 9, 231, 249, 66, 67, 232, 45, 41, 185, 49, 47, 9, 45, 41, 41, 44, 231, 56, 41, 41, 41, 41, 41, 42, 72, 40, 41, 28, 57, 57, 46, 72, 56, 57, 58, 73, 47, 9, 72, 72, 73, 74, 55, 40, 41, 227, 72, 73, 74, 55, 40, 30, 0, 72, 73, 74, 55, 56, 29, 0, 227, 228, 229, 71, 72, 56}}
	refreshMapLayerChanges()
end

-- only 394
local _0adcc1=||do
	setMapLayer{layer=1, x=82, y=30, w=1, h=1, data={162}, refresh=true}
end

-- only 394
local _0adcc8=||do
	setMapLayer{layer=1, x=87, y=26, w=5, h=3, data={147, 50, 50, 50, 149, 71, 72, 16, 74, 75, 87, 88, 16, 90, 91}}
	refreshMapLayerChanges()
end

-- only 394
local _0adcde=||do
	setMapLayer{layer=1, x=87, y=24, w=5, h=3, data={174, 253, 160, 255, 175, 39, 33, 34, 35, 43, 55, 147, 50, 149, 59}}
	refreshMapLayerChanges()
end

-- only 394
local _0adcf4=||do
	setMapLayer{layer=1, x=88, y=24, w=3, h=3, data={205, 206, 207, 221, 34, 223, 237, 238, 239}}
	refreshMapLayerChanges()
end

-- only 394
local _0add04=||do
	setMapLayer{layer=1, x=88, y=24, w=3, h=3, data={8, 9, 10, 40, 251, 42, 56, 57, 58}}
	refreshMapLayerChanges()
end

-- only 394
local _0add14=||do
	setMapLayer{layer=1, x=63, y=25, w=1, h=3, data={31, 31, 31}}
	refreshMapLayerChanges()
end

-- only 394
local _0af419=||do
	objScript{objIndex=30, cb=|objIndex|do
		repeat
			repeat
				sleep(9/15)
				objSetPos(objIndex, 60, 5)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 4)
				objSetPos(objIndex, 0, 0)
			until math.random() < .5
			sleep(3/15)
		until false
	end}
end

timerAddrs[0x0ae414]=||do
	stopTimer(0)
	stopTimer(2)
	setScreenLocked(true)
	playSound(165)
	shakeScreen(247)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	sleep(2)
	spcInterrupt(0x00a082)
	fadeOut(8)
	sleep(32/4)
	objWaitFor(48)
	GameOver()
end

timerAddrs[0x0a57b3]=||do
	if not eventFlagGet(510) or not eventFlagGet(509) then return end
	stopTimer(0)
	stopTimer(2)
	createObj(3)
	sortObjects()
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetPos(objIndex, 104, 12)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 15, true)
	end}
	objSetVisible(3, true)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objAction(objIndex, 11, true)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 6)
		objAction(objIndex, 9, true)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	playSound(24)
	dialog("“[SHADOW]!!”\n[SHADOW]: I'll be blown to bits before I can even collect my pay…", {bottomOfScreen=true})
	eventFlagSet(893, true)
	_0a5806()
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		sleep(3/15)
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 9, false)
		sleep(1/15)
		objAction(objIndex, 10, true)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 6)
	end}
	WorldRuined()
end

map.touch[21]=||do
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	dialog"The airship's below![CLEAR]Do you wish to return?\n[PROMPT] (No)\n[PROMPT] (Yes)"
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	setScreenLocked(false)
	return callForDialogResult(
		assert(Return),
		||do
			setCharSwitchFlags(0xde)
			charSwitch{
				{3, assert(_0ad9fc)},
			}
			_0a5abe()
			eventFlagSet(582, true)
			setMap{mapIndex=6, zUpper=true, dir=0, pos={0x10, 0x06}, noFadeIn=true, useStartEvent=true, async=true}
			setScreenLocked(true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				changeLayerPriority(2)
				objSetPos(objIndex, 14, 0)
				objSetSpeed(objIndex, 3)
			end}
			fadeIn()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 22, false)
				objMove(objIndex, 2, 6)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMove(objIndex, 1, 2)
				objAction(objIndex, 40, false)
				objEnableAnimation(objIndex)
				changeLayerPriority(0)
			end}
			setScreenLocked(false)
			if not eventFlagGet(863) then return end
			eventFlagSet(862, true)
		end
	)
end

map.touch[0]=||do
	if eventFlagGet(496) then return end
	eventFlagSet(496, true)
	playSound(25)
	_0adb2b()
end
map.touch[1]=||do
	if eventFlagGet(497) then return end
	eventFlagSet(497, true)
	playSound(25)
	_0adb46()
	sleep(1/4)
	playSound(25)
	_0adb6b()
end
map.touch[2]=||do
	if eventFlagGet(498) then return end
	eventFlagSet(498, true)
	playSound(25)
	_0adb96()
	sleep(1/4)
	playSound(25)
	_0adba3()
end

map.touch[3]=||do
	_0ad5d5()
	_0ad566()
	_0ad5f0()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
	end}
	_0ad602()
	_0ad577()
	_0ad61d()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end
map.touch[4]=||do
	_0ad602()
	_0ad566()
	_0ad61d()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
	end}
	_0ad5d5()
	_0ad577()
	_0ad5f0()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

map.touch[5]=||do
	if eventFlagGet(501) then return end
	eventFlagSet(501, true)
	playSound(25)
	_0adbad()
	sleep(1/4)
	playSound(25)
	_0adbbc()
end
map.touch[6]=||do
	if eventFlagGet(502) then return end
	eventFlagSet(502, true)
	playSound(25)
	_0adbcd()
	sleep(1/4)
	_0adbec()
	sleep(1/4)
	playSound(25)
	_0adc05()
end
map.touch[7]=||do
	_0ad6ce()
	_0ad566()
	_0ad6e9()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 10)
	end}
	_0ad6fb()
	_0ad577()
	_0ad716()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end
map.touch[8]=||do
	_0ad6fb()
	_0ad566()
	_0ad716()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 6)
	end}
	_0ad6ce()
	_0ad577()
	_0ad6e9()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

map.touch[9]=||do
	_0ad77c()
	_0ad566()
	_0ad797()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 1)
	end}
	_0ad7a9()
	_0ad577()
	_0ad7c4()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end
map.touch[10]=||do
	_0ad7a9()
	_0ad566()
	_0ad7c4()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	_0ad77c()
	_0ad577()
	_0ad797()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

map.touch[11]=||do
	_0ad82e()
	_0ad566()
	_0ad849()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 3)
	end}
	_0ad85b()
	_0ad577()
	_0ad876()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end
map.touch[12]=||do
	_0ad85b()
	_0ad566()
	_0ad876()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	_0ad82e()
	_0ad577()
	_0ad849()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

map.touch[13]=||do
	if eventFlagGet(503) then return end
	setScreenLocked(true)
	playSound(44)
	_0adc1e()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	eventFlagSet(503, true)
	playSound(25)
	_0adc26()
	sleep(1/4)
	playSound(25)
	_0adc42()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 5)
	end}
	setScreenLocked(false)
end
map.touch[14]=||do
	if eventFlagGet(504) then return end
	setScreenLocked(true)
	playSound(44)
	_0adc5e()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
	end}
	eventFlagSet(504, true)
	playSound(25)
	_0adc66()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
	end}
	setScreenLocked(false)
end
map.touch[15]=||do
	if eventFlagGet(505) then return end
	setScreenLocked(true)
	playSound(44)
	_0adcc1()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
	end}
	eventFlagSet(505, true)
	playSound(25)
	_0adcc8()
	sleep(10/60)
	_0adcde()
	sleep(10/60)
	playSound(25)
	_0adcf4()
	sleep(10/60)
	_0add04()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
	end}
	setScreenLocked(false)
end
map.touch[16]=||do
	if eventFlagGet(507) then return end
	eventFlagSet(507, true)
	playSound(25)
	_0add14()
end
map.touch[22]=||do
	_0ad97a()
	_0ad566()
	_0ad995()
	sleep(1)
	setMap{mapIndex=358, zUpper=true, dir=2, pos={0x08, 0x07}, noFadeIn=true}
	objSetVisible(49, true)
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 0)
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
	end}
	fadeIn()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	setScreenLocked(false)
	eventFlagSet(437, true)
end

map.npc[11]=||do
	MoveToFaceDownAtNPC()
	if eventFlagGet(42) then
		dialog"[SHADOW]: We meet again."
	else
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		dialog"[SHADOW]: Down with the Empire! Once I outlived my usefulness, they tried to off me![CLEAR]“We thought you were a goner!”"
		sleep(1/2)
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objAction(objIndex, 35, false)
		end}
		dialog"[SHADOW]: Is Interceptor all right?[CLEAR]“He's fine.\nCome on, let's go!”"
		dialog"[SHADOW]: Forget about me.[CLEAR]“We can't just leave you!”"
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(3/15)
			objSetDir(objIndex, 2)
		end}
		objSetFullHPMP(3)
	end
	--_0ad9d3
	objSetSolid(49, false)
	objSetSolid(27, false)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	deleteObj(27)
	charSetParty(3, 1)
	createObj(3)
	eventFlagSet(755, true)
	sortObjects()
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 16)
	end}
	objSetSolid(49, true)
	eventFlagSet(862, false)
	eventFlagSet(42, true)
	updateParty()

end

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=80, background=63}
	PostBattle()
	objSetVisible(16, false)
	deleteObj(16)
	sortObjects()
	eventFlagSet(863, false)
	fadeIn()
	setCharSwitchFlags(0xde)
	charSwitch{
		{3, assert(_0ad9fc)},
	}
	eventFlagSet(862, false)
end

map.touch[17]=||do
	setMapLayer{layer=1, x=89, y=25, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=88, y=24, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
	_0ad566()
	setMapLayer{layer=1, x=88, y=24, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 16, 74}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 7)
	end}
	setMapLayer{layer=1, x=70, y=23, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=69, y=22, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
	_0ad577()
	setMapLayer{layer=1, x=69, y=22, w=3, h=4, data={24, 25, 26, 103, 254, 104, 56, 57, 58, 72, 16, 74}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end
map.touch[18]=||do
	setMapLayer{layer=1, x=70, y=23, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=69, y=22, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
	_0ad566()
	setMapLayer{layer=1, x=69, y=22, w=3, h=4, data={24, 25, 26, 103, 254, 104, 56, 57, 58, 72, 16, 74}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 7)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
	end}
	setMapLayer{layer=1, x=89, y=25, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=88, y=24, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 250, 74}, refresh=true}
	_0ad577()
	setMapLayer{layer=1, x=88, y=24, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 16, 74}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

map.touch[19]=||do
	eventFlagSet(460, true)
	playSong(54)
	setCharSwitchFlags(0xde)
	if eventFlagGet(422) then
		eventFlagSet(614, true)
		if not eventFlagGet(295) then goto _0add31_2 end
	end
	createObj(6)
	charSetParty(6, 1)
	sortObjects()
::_0add31_2::
	setScreenLocked(true)
	updateParty()
	partySetChars(6, 255, 255, 255)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
	if not eventFlagGet(614) then
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetPos(objIndex, 60, 19)
		end}
	end
	objSetVisible(49, true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 7)
	end}
	sleep(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	objScript{objIndex=28, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objWaitFor(48)
	sleep(1/2)
	dialog("GESTAHL: Well, well…", {bottomOfScreen=true})
	if not eventFlagGet(614) then
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 7)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		dialog"[CELES]!!\nWelcome back![CLEAR][CELES]: I came to stop you!"
		sleep(3/4)
		objScript{objIndex=50, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
	end
	dialog"GESTAHL: Fwa, ha, ha…\nThen you're just in time to perish. Behold! The Statues!!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(5/4)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	_0ae46f()
	objScript{objIndex=31, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 61, 4)
			objMoveDiag(objIndex, 8)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=32, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 58, 2)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
			sleep(5/15)
		until false
	end}
	objScript{objIndex=33, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 60, 1)
			objMove(objIndex, 2, 6)
			objSetPos(objIndex, 0, 0)
			sleep(5/15)
		until false
	end}
	for i=1,3 do _0ae46f() end
	objWaitFor(48)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	for i=1,12 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 44, false)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objWaitFor(48)
	dialog("GESTAHL: Ooh! I've got goose bumps! What power…[CLEAR][CELES]: Emperor Gestahl!\nPlease, stop this madness!", {bottomOfScreen=true})
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 42, false)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 58, 3)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 4)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetPos(objIndex, 58, 4)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 4)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetPos(objIndex, 61, 4)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 4)
	end}
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	playSound(24)
	objScript{objIndex=32, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 60, 4)
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 3)
		objSetSpeed(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 40, false)
		objMoveDiag(objIndex, 1)
	end}
	objWaitFor(31)
	_0ad033()
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(5/15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	objWaitFor(48)
	CountParty()

	local _0ae453=||do
		playSound(24)
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetPos(objIndex, 61, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 8)
			objMove(objIndex, 2, 4)
		end}
		flashScreenColor(224)
		objScript{objIndex=33, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=51, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 31, false)
			objDisableAnimation(objIndex)
			objMove(objIndex, 2, 1)
			sleep(4/15)
			objAction(objIndex, 9, false)
		end}
	end

	charSwitch{
		{3, ||do
			--_0ae437
			playSound(24)
			objScript{objIndex=32, block=true, cb=|objIndex|do
				objSetPos(objIndex, 58, 4)
				objMoveDiag(objIndex, 6)
				objMoveDiag(objIndex, 7)
				objMove(objIndex, 2, 3)
			end}
			flashScreenColor(224)
			objScript{objIndex=32, cb=|objIndex|do
				objMove(objIndex, 2, 1)
			end}
			objScript{objIndex=52, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 2, 1)
				sleep(4/15)
				objAction(objIndex, 9, true)
			end}
			sleep(1/4)
			return _0ae453()
		end},
		{2, assert(_0ae453)},
	}
	sleep(2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	for i=1,8 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
	end
	sleep(2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		sleep(5/15)
		objMove(objIndex, 3, 2)
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	objScript{objIndex=28, cb=|objIndex|do
		repeat
			objAction(objIndex, 44, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
		until false
	end}
	dialog("GESTAHL: [CELES]…\nCome to me, my pretty![CLEAR]You and Kefka were given life to serve me!!\nIt is your birthright to rule the world with me!!", {bottomOfScreen=true})
	objScript{objIndex=28, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	dialog("KEFKA: Kill the others and we'll overlook your treachery!", {bottomOfScreen=true})
	playSound(205)
	for i=1,15 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(6/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objAction(objIndex, 16, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 9, false)
		sleep(1/15)
		objAction(objIndex, 22, false)
		sleep(2/15)
		objAction(objIndex, 9, true)
		sleep(1/15)
		objAction(objIndex, 22, false)
		objAction(objIndex, 10, false)
		sleep(2/15)
		objAction(objIndex, 25, false)
	end}
	dialog("KEFKA: Take this sword!\nTake care of them. Immediately!!", {bottomOfScreen=true})
	sleep(5/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(12/15)
		objSetDir(objIndex, 3)
		sleep(10/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(8/15)
		objSetDir(objIndex, 0)
		sleep(6/15)
		objAction(objIndex, 27, true)
		sleep(8/15)
		objSetDir(objIndex, 0)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	_0ac7fe()
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		sleep(10/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog("GESTAHL: [CELES]…together we can rule an entire world!\nThink of it…!", {bottomOfScreen=true})
	for i=1,3 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 16, false)
		objMove(objIndex, 3, 1)
		sleep(1/15)
		objAction(objIndex, 16, true)
		sleep(1/15)
		objAction(objIndex, 16, false)
		sleep(1/15)
		objAction(objIndex, 17, false)
		sleep(1/15)
		objAction(objIndex, 24, false)
		objSetSpeed(objIndex, 3)
	end}
	sleep(2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(20/15)
		objAction(objIndex, 32, false)
		objSetSpeed(objIndex, 3)
	end}
	sleep(1)
	dialog("[CELES]: Power only breeds war…\nI wish I'd never been…born.", {bottomOfScreen=true})
	sleep(10/4)
	objSetSolid(6, false)
	objSetSolid(17, false)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 27, true)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
	end}
	playSound(46)
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objMove(objIndex, 0, 1)
	end}
	sleep(16/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	playSound(199)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
		sleep(16/15)
		objAction(objIndex, 9, true)
		objEnableAnimation(objIndex)
	end}
	sleep(1)
	dialog("KEFKA: Ouch!!", {bottomOfScreen=true})
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	for i=1,3 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 2)
			objMove(objIndex, 1, 2)
		end}
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	for i=1,10 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
	end
	dialog("KEFKA: B…blood!?", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog("KEFKA: You…vicious brat!", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	dialog("Grrr… [PAUSE]Aargh…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	dialog("I\nhate hate hate\nhate hate hate…[CLEAR]hate hate hate hate hate\nhate hate hate hate hate[CLEAR]\n[TAB 6]HATE YOU! Grrr…[END]", {bottomOfScreen=true})
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	for i=1,4 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objJump(objIndex)
			objSetDir(objIndex, 2)
			sleep(4/15)
		end}
	end
	sleep(5/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(6/15)
		objAction(objIndex, 23, false)
	end}
	objWaitFor(48)
	dialog"KEFKA: Goddesses…you were born only to fight.\nI implore you…show me your power!!"
	sleep(6/4)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	playSound(80)
	shakeScreen(242)
	flashScreenColor(224)
	sleep(1/4)
	flashScreenColor(224)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objMoveDiag(objIndex, 2)
		sleep(6/15)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(17)
	for i=1,8 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(7/15)
		objEnableAnimation(objIndex)
		objMove(objIndex, 0, 2)
		sleep(4/15)
		objAction(objIndex, 22, false)
	end}
	sleep(3/4)
	dialog"KEFKA: I command you!\nGive me your power!\nArrrgh! Curses!"
	sleep(4/4)
	for i=1,3 do
		shakeScreen(243)
		_0ae46f()
	end
	sleep(16/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(12/15)
		objAction(objIndex, 22, false)
		sleep(2/15)
		objAction(objIndex, 24, false)
	end}
	dialog("KEFKA: Listen to me,\nor you'll regret it!\nGive me.POWER!", {bottomOfScreen=true})
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	dialog("GESTAHL: Kefka, stop it!\nRevive those statues, and you'll destroy the very world we're trying to possess![CLEAR]KEFKA: Shuddap!", {bottomOfScreen=true})
	eventBattle{eventBattleOptionsIndex=127, background=63}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 57, 7)
		objAction(objIndex, 41, false)
	end}
	fadeIn()
	sleep(6/4)
	objScript{objIndex=48, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
	end}
	dialog("GESTAHL: There'll be no one to worship us…", {bottomOfScreen=true})
	objWaitFor(48)
	objSetSolid(17, false)
	objSetSolid(28, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 9, false)
		sleep(8/15)
		objSetSpeed(objIndex, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	sleep(8/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 16, false)
	end}
	playSound(186)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 41, false)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 4)
		objSetVisible(objIndex, false)
	end}
	deleteObj(28)
	sortObjects()
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 2)
	end}
	for i=1,2 do _0ae46f() end
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[CELES]: Snap out of it, Kefka!"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
	end}
	sleep(1/2)
	playSound(51)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 16, true)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 6)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	shakeScreen(253)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
		sleep(5/15)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 0)
	end}
	playSound(6)
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	sleep(1/4)
	for i=1,2 do _0ad033() end
	objWaitFor(26)
	spcInterrupt(0x0000f2)
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(3/4)
	objWaitFor(48)
	dialog"[CELES]: Oh, that's really smart, Kefka!\nDisturb their delicate balance, and they'll go haywire…!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 0)
	end}
	playSound(6)
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	for i=1,2 do _0ad033() end
	objWaitFor(23)
	spcInterrupt(0x0000f2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
	end}
	sleep(1/2)
	playSound(6)
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
	end}
	for i=1,2 do _0ad033() end
	objWaitFor(23)
	spcInterrupt(0x0000f2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 1, 1)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
	end}
	playSound(6)
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	spcInterrupt(0x0000f2)
	for i=1,3 do _0ad033() end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		while true do
			sleep(3/15)
			objSetPos(objIndex, 61, 4)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
			if math.random() < .5 then
				sleep(3/15)
			end
		end
	end}
	_0af419()
	for i=1,3 do _0ad033() end
	createObj(27)
	objSetVisible(27, true)
	sortObjects()
	objSetSolid(27, false)
	objSetSolid(6, false)
	sleep(1)
	playSound(184)
	sleep(3/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("KEFKA: Who're you?!", {bottomOfScreen=true})
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 5)
		sleep(24/15)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 70, 1)
		objSetSpeed(objIndex, 0)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objAction(objIndex, 9, false)
	end}
	objWaitFor(48)
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 3)
	end}
	playSound(24)
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 25, false)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 10, true)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 9)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 9)
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 40, false)
		objMove(objIndex, 3, 2)
	end}
	objWaitFor(48)
	sleep(1/2)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 23, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
	end}
	sleep(5/4)
	playSound(6)
	objScript{objIndex=27, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
	end}
	for i=1,2 do _0ad033() end
	objWaitFor(23)
	spcInterrupt(0x0000f2)
	objSetSolid(27, false)
	objSetSolid(17, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 0)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 0)
		objDisableAnimation(objIndex)
		objAction(objIndex, 10, true)
	end}
	playSound(6)
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	playSound(25)
	for i=1,2 do _0ad033() end
	dialog("KEFKA: Noooo!", {bottomOfScreen=true})
	sleep(1)
	playSound(88)
	objScript{objIndex=31, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1)
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	dialog"[SHADOW]: Go!\nThere are people counting on you!"
	sleep(3/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	sleep(3/4)
	PartySetNotSolid()
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(6/15)
		objMove(objIndex, 0, 2)
	end}
	_0ad033()
	for i=1,2 do
		playSound(80)
		changeSpritePalette{func=2, color=7, intensity=3, 112, 127}
		sleep(4/60)
		changeSpritePalette{func=7, color=7, intensity=3, 112, 127}
		sleep(4/60)
	end
	playSound(80)
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objSetPos(objIndex, 60, 5)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetPos(objIndex, 0, 0)
		repeat
			sleep(3/15)
		until math.random() < .5
		while true do yield() end
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objSetPos(objIndex, 59, 5)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objSetPos(objIndex, 0, 0)
			repeat
				sleep(2/15)
			until math.random() < .5
		until false
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objSetPos(objIndex, 60, 6)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetPos(objIndex, 0, 0)
			repeat
				sleep(6/15)
			until math.random() < .5
		until false
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objSetPos(objIndex, 59, 6)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
			repeat
				sleep(1/15)
			until math.random() < .5
		until false
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objSetPos(objIndex, 60, 5)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objSetPos(objIndex, 0, 0)
			repeat
				sleep(3/15)
			until math.random() < .5
		until false
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objSetPos(objIndex, 67, 16)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	sleep(1/2)
	dialog("[SHADOW]: Don't worry about me! Run!!\nI can't stop this chain reaction![CLEAR]I'll see you again.\nCount on it![CLEAR]KEFKA: You can't escape me!!", {bottomOfScreen=true})
	sleep(1/2)
	playSound(38)
	for i=1,2 do _0ad033() end
	sleep(3/4)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 64, 95}
	end
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
	end}
	sleep(1/2)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 60, 6)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
	end}
	objWaitFor(48)
	fadeOut()
	waitForFade()
	setMap{mapIndex=393, zUpper=true, dir=2, pos={0x43, 0x10}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(false)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 40, false)
		sleep(10/15)
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	fadeIn()
	objWaitFor(49)
	dialog("[SHADOW]……\nGet outta here on the double!", {bottomOfScreen=true})
	objUnequipAll(3)
	playSong(31)
	eventFlagSet(700, true)
	startTimer{duration=21600, timerIndex=0, showInMenu=true, endsBattle=true, showInMap=true, cb=0x0ae414}
	startTimer{duration=21300, timerIndex=2, showInMenu=true, endsBattle=true, showInMap=true, cb=0x0a57b3}
end

map.start=||do
	changeMapPalette(15, 16)
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objSetSolid(32, false)
	objSetSolid(33, false)
	if eventFlagGet(496) then
		_0adb2b()
	end
	if eventFlagGet(497) then
		_0adb46()
		_0adb6b()
	end
	if eventFlagGet(498) then
		_0adb96()
		_0adba3()
	end
	if eventFlagGet(501) then
		_0adbad()
		_0adbbc()
	end
	if eventFlagGet(502) then
		_0adbcd()
		_0adbec()
		_0adc05()
	end
	if eventFlagGet(503) then
		_0adc1e()
		_0adc26()
		_0adc42()
	end
	if eventFlagGet(504) then
		_0adc5e()
		_0adc66()
	end
	if eventFlagGet(505) then
		_0adcc1()
		_0adcc8()
		_0adcde()
		_0adcf4()
		_0add04()
	end
	if eventFlagGet(507) then
		_0add14()
	end
	if eventFlagGet(862) then
		if not eventFlagGet(42) then
			objScript{objIndex=27, block=true, cb=|objIndex|do
				objAction(objIndex, 40, false)
			end}
			if not eventFlagGet(295) then goto _0af3b7_2 end
		end
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
::_0af3b7_2::
	end
	if eventFlagGet(438) then return end
	objScript{objIndex=31, cb=|objIndex|do
		repeat
			repeat
				sleep(3/15)
				objSetPos(objIndex, 58, 3)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 6)
				objSetPos(objIndex, 0, 0)
			until math.random() < .5
			sleep(4/15)
		until false
	end}
	objScript{objIndex=32, cb=|objIndex|do
		repeat
			repeat
				sleep(6/15)
				objSetPos(objIndex, 58, 4)
				objMove(objIndex, 1, 2)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 1, 1)
				objSetPos(objIndex, 0, 0)
			until math.random() < .5
			sleep(3/15)
		until false
	end}
	objScript{objIndex=33, cb=|objIndex|do
		repeat
			repeat
				sleep(1/15)
				objSetPos(objIndex, 61, 2)
				objMoveDiag(objIndex, 9)
				objMove(objIndex, 3, 1)
				objSetPos(objIndex, 0, 0)
			until math.random() < .5
			sleep(6/15)
		until false
	end}
	objScript{objIndex=29, cb=|objIndex|do
		repeat
			repeat
				sleep(3/15)
				objSetPos(objIndex, 61, 4)
				objMove(objIndex, 3, 1)
				objMoveDiag(objIndex, 10)
				objSetPos(objIndex, 0, 0)
			until math.random() < .5
			sleep(3/15)
		until false
	end}
	objScript{objIndex=35, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 1)
			sleep(8/15)
			objMove(objIndex, 0, 1)
			sleep(8/15)
		until false
	end}
	return _0af419()
end

return map
