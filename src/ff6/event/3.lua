local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map3_ ----------------
-- Empty
-- setMap from:
-- WorldTent()
-- BlackjackGround()
-- used by top of kefka's tower (356, 357)

local commonEvents = require 'ff6.event.common'
local _0a5e01 = commonEvents!._0a5e01
local _0a5de7 = commonEvents!._0a5de7
local _0a5dcc = commonEvents!._0a5dcc
local _0ac8e1 = commonEvents!._0ac8e1
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local _0ac7fe = commonEvents!._0ac7fe

local AirshipLiftOffPromptFloatingContinent = require 'ff6.event.airship'!.AirshipLiftOffPromptFloatingContinent

-- only used by map3_touch1 / FloatingIslandCinematic
local _0a5d94=||do
	createObj(6)
	createObj(9)
	createObj(7)
	createObj(8)
	createObj(0)
	objSetVisible(6, true)
	objSetVisible(7, true)
	objSetVisible(8, true)
	objSetVisible(9, true)
	objSetVisible(0, true)
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 16, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 17, 5)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 18, 7)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetPos(objIndex, 19, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 6)
		objSetDir(objIndex, 3)
	end}
end

map.touch[0]=||do
	mapFlagSet(450, false)
	playSong(184)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(6/15)
		objAction(objIndex, 39, false)
	end}
	_0acfbd()
	waitForSPC(3)
	fadeInPrevSong(16)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	for i=1,3 do _0ac7fe() end
	sleep(1/2)
	setMap{mapIndex=510, zUpper=true, dir=2, pos={0x00, 0x00}}
	endScript()
end

map.touch[1]=||do
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x10, 0x06}, noFadeIn=true}
	playSong(6)
	mapFlagSet(460, true)
	if mapFlagGet(158) then return end
	_0a5d94()
	sleep(1/2)
	fadeIn()
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog("[SETZER]: The Empire's after the sealed gate! They're looking for some statues or something.[CLEAR][STRAGO]: No!!!", {bottomOfScreen=true})
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		sleep(8/15)
		objAction(objIndex, 34, false)
	end}
	sleep(1/2)
	fadeOutSong(32)
	mapFlagSet(1128, false)
	setMap{mapIndex=391, zUpper=true, dir=2, pos={0x08, 0x0a}, noFadeIn=true, useStartEvent=true}
	playSong(57)
	objSetVisible(0, false)
	objSetVisible(6, false)
	objSetVisible(7, false)
	objSetVisible(8, false)
	objSetVisible(9, false)
	createObj(25)
	objSetVisible(25, true)
	createObj(22)
	objSetVisible(22, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 17)
		objSetDir(objIndex, 0)
		changeLayerPriority(2)
	end}
	fadeIn()
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 5)
	end}
	sleep(1)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	dialog"GESTAHL: Oh, those silly Espers! To think they opened the gate themselves! The Statues should be just ahead.[CLEAR]If we can just get our hands on them, we'll have everything we ever dreamed of!"
	objWaitFor(48)
	playSound(205)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(12/15)
		objMove(objIndex, 2, 1)
	end}
	dialog"GESTAHL: Come quickly!"
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objAction(objIndex, 24, true)
	end}
	sleep(3/4)
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 6)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	_0ac8e1()
	setMap{mapIndex=6, zUpper=true, dir=2, pos={0x10, 0x08}, noFadeIn=true, async=true}
	_0a5d94()
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 15, 7)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(0, true)
	sleep(1/4)
	fadeIn()
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(16/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		sleep(10/15)
		objAction(objIndex, 19, false)
	end}
	sleep(12/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 35, false)
	end}
	sleep(3/4)
	fadeOutSong(128)
	dialog("[CELES]: What's wrong, [TERRA]?[CLEAR][TERRA]: The island…\nThe world is groaning in pain…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1/2)
	playSound(165)
	spcInterrupt(0x000082)
	spcInterrupt(0x70c082)
	sleep(10/4)
	for i=1,3 do _0ac7fe() end
	sleep(6/4)
	fadeOut()
	waitForFade()
	objSetVisible(0, false)
	deleteObj(6)
	deleteObj(7)
	deleteObj(8)
	deleteObj(9)
	spcInterrupt(0xa03082)
	setMap{mapIndex=0, dir=0, pos={0xb4, 0xd8}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		objSetVisible(objIndex, false)
		miniMapVisible = true
		airshipSetAlt(32256)
		unknown_c0(32)
		changeCameraDir(20)
		airshipMoveFwd(120)
		sleep(112/60)
	end}
	setMap{mapIndex=395, zUpper=true, dir=2, pos={0x08, 0x07}, noFadeIn=true}
	spcInterrupt(0x003082)
	fadeIn()
	sleep(1/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 2, 1)
	end}
	sleep(3/4)
	playSong(54)
	shakeScreen(243)
	flashScreenColor(224)
	playSound(18)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	_0a5dcc()
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 40, false)
	end}
	shakeScreen(243)
	playSound(18)
	_0a5de7()
	sleep(1)
	shakeScreen(243)
	playSound(18)
	flashScreenColor(224)
	_0a5e01()
	objScript{objIndex=17, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 45, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 45, false)
		sleep(10/15)
		objSetDir(objIndex, 2)
		sleep(16/15)
		objSetDir(objIndex, 1)
		sleep(16/15)
		objAction(objIndex, 45, false)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		changeLayerPriority(3)
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(3/15)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 45, false)
		sleep(8/15)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objMove(objIndex, 0, 1)
	end}
	spcInterrupt(0xa00182)
	playSound(165)
	shakeScreen(250)
	setLayerVel(2, -5, 8, true)
	sleep(2)
	objScript{objIndex=20, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		sleep(24/15)
		objAction(objIndex, 11, false)
		changeLayerPriority(3)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 5)
		objSetVisible(objIndex, false)
	end}
	setLayerVel(2, -2, -2, true)
	sleep(1)
	setLayerVel(2, -1, 14, true)
	sleep(12/4)
	shakeScreen(249)
	setMap{mapIndex=392, zUpper=true, dir=2, pos={0x0e, 0x28}, noFadeIn=true}
	spcInterrupt(0x704082)
	setScreenLocked(true)
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	for i=1,4 do
		changeBackgroundPalette{func=6, color=7, intensity=0, 5, 7}
	end
	fadeIn()
	setLayerVel(3, 0, -12, true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
		sleep(26/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
		sleep(16/15)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 0)
		sleep(8/15)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(16/15)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 0, 1)
		sleep(48/15)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(5/4)
	for i=1,6 do
		changeSpritePalette{func=4, color=7, intensity=3, 0, 15}
	end
	sleep(5/4)
	for i=1,6 do
		changeSpritePalette{func=4, color=7, intensity=3, 48, 63}
	end
	sleep(7/4)
	for i=1,6 do
		changeSpritePalette{func=4, color=7, intensity=3, 16, 31}
	end
	objWaitFor(48)
	fadeOut()
	waitForFade()
	setLayerVel(3, 0, 0, true)
	cutscene'floating island'
	setMap{mapIndex=394, zUpper=true, dir=2, pos={0x34, 0x14}, noFadeIn=true, useStartEvent=true, async=true}
	spcInterrupt(0x00f082)
	shakeScreen(248)
	objSetVisible(49, false)
	objSetVisible(16, false)
	fadeIn()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 8)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	sleep(1)
	dialog"GESTAHL: Fuwa, ha, ha!\nNow THIS is power!\nThis, and my Magicite.\nnow nothing can stop me!"
	sleep(1)
	spcInterrupt(0x008082)
	setMap{mapIndex=6, zUpper=true, dir=2, pos={0x10, 0x08}, noFadeIn=true}
	_0a5d94()
	objSetVisible(0, true)
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 16, 8)
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 15, 7)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 17, 7)
		objAction(objIndex, 35, false)
	end}
	fadeIn()
	sleep(2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(10/15)
		objAction(objIndex, 35, true)
	end}
	dialog("[STRAGO]: The beginning of all magic…\n[TERRA]: Those?[CLEAR][STRAGO]: It is said that they somehow neutralized each other's power, then sealed themselves away…[CLEAR][STRAGO]: If the 3 statues should ever be moved out of alignment, the resulting inbalance of power would…[CLEAR]…rearrange the face of our planet…\n[TERRA]: What?!", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,2 do _0ac7fe() end
	fadeOut(8)
	waitForFade()
	deleteObj(6)
	deleteObj(9)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	mapFlagSet(582, true)
	setMap{mapIndex=0, dir=0, pos={0xf9, 0x7e}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleMove(48, 64)
		vehicleMove(32, 16)
		sleep(8/60)
		vehicleMove(4, 1)
		sleep(1/60)
		vehicleMove(4, 1)
		sleep(1/60)
		vehicleMove(4, 1)
		sleep(8/60)
	end}
	setMap{mapIndex=6, setParentMap=true, zUpper=true, dir=2, pos={0x10, 0x06}, useStartEvent=true}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	mapFlagSet(158, true)
	mapFlagSet(460, false)
	mapFlagSet(442, false)

	--_0ce4c2
	mapFlagSet(1590, false)
	mapFlagSet(1579, false)
	mapFlagSet(1583, false)
	mapFlagSet(1584, false)
	mapFlagSet(1588, false)
	mapFlagSet(1618, false)
	mapFlagSet(1631, false)
	mapFlagSet(1633, false)
	mapFlagSet(1596, false)
	mapFlagSet(1591, false)
	mapFlagSet(1592, false)

	AirshipLiftOffPromptFloatingContinent()
end

map.start=||do
	if not mapFlagGet(701) then return end
	objSetVisible(49, false)
	mapFlagSet(701, false)
end

-- not yet used but should it be?
env.TentAnimationWorld = map.touch![0]

-- does anything outside the event-script call this?
--env.FloatingIslandCinematic = map.touch![1]

return map
