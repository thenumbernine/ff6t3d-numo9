local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map301_ ----------------
-- Darill's Tomb: Stairway

local commonEvents = require 'ff6.event.common'
local _0a0159 = commonEvents!._0a0159
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl

local darylsTombEvents = require 'ff6.event.daryls-tomb'
local _0a433f = darylsTombEvents!._0a433f
local _0a434e = darylsTombEvents!._0a434e

-- 301 only
local _0a48a4=||do
	objSetVisible(9, true)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 6)
		objSetDir(objIndex, 3)
	end}
	fadeIn()
	local _0a48b0=|objIndex|do
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 1)
	end
	objScript{objIndex=29, cb=_0a48b0}
	objScript{objIndex=30, cb=_0a48b0}
	objScript{objIndex=31, cb=_0a48b0}
end

map.npc[4]=||do
	if not eventFlagGet(499) then
		if not eventFlagGet(497) or eventFlagGet(496) then return end
		eventFlagSet(496, true)
		dialog"[SETZER]: Watch your step."
		setMapLayer{layer=1, x=9, y=12, w=3, h=4, data={1, 1, 1, 34, 34, 1, 2, 2, 1, 16, 3, 1}}
		setMapLayer{layer=2, x=9, y=12, w=3, h=4, data={1, 1, 1, 1, 1, 27, 1, 1, 43, 47, 42, 43}}
		setMapLayer{layer=1, x=15, y=0, w=9, h=8, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}}
		setMapLayer{layer=2, x=15, y=0, w=9, h=4, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}}
		setMapLayer{layer=2, x=15, y=5, w=2, h=3, data={1, 1, 1, 1, 1, 1}}
		setMapLayer{layer=2, x=22, y=5, w=2, h=3, data={1, 1, 1, 1, 1, 1}}
		setMapLayer{layer=2, x=16, y=8, w=7, h=1, data={1, 1, 1, 1, 1, 1, 1}}
		refreshMapLayerChanges()
		objScript{objIndex=20, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 1)
		end}
		sleep(1/2)
		return
	end
	--_0a4502
	objScript{objIndex=20, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	setScreenLocked(true)
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut(8)
	objWaitFor(49)
	waitForFade()
	charSetParty(9, 1)
	setMap{mapIndex=0, dir=0, pos={0x60, 0x77}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		miniMapVisible = true
		objSetVisible(objIndex, false)
		airshipMoveFwd(800)
		vehicleMove(44, 24)
		vehicleMove(36, 24)
		vehicleMove(52, 24)
		sleep(16/60)
		vehicleMove(68, 8)
		vehicleMove(76, 8)
		sleep(8/60)
		vehicleMove(9, 24)
		vehicleMove(32, 16)
		sleep(8/60)
		vehicleMove(72, 16)
		vehicleMove(80, 32)
		vehicleMove(64, 32)
		sleep(16/60)
		vehicleMove(32, 32)
		vehicleMove(40, 48)
		sleep(8/60)
		vehicleMove(81, 64)
		sleep(16/60)
		fadeOut()
		sleep(2/60)
		objSetVisible(objIndex, true)
	end}
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x08, 0x06}, noFadeIn=true}
	changeMapPalette(15, 20)
	setScreenLocked(true)
	objSetVisible(49, false)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 1, 3)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetPos(objIndex, 3, 3)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 3, 4)
	end}
	_0a48a4()
	objScript{objIndex=9, cb=|objIndex|do
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	sleep(12/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(8/15)
		objAction(objIndex, 15, false)
		sleep(4/15)
		objAction(objIndex, 10, false)
	end}
	dialog("[SETZER]: There's nothing like flying!", {bottomOfScreen=true})
	objWaitFor(29)
	setMap{mapIndex=11, zUpper=true, dir=3, pos={0x0f, 0x08}, noFadeIn=true}
	changeMapPalette(6, 29)
	objSetVisible(9, false)
	fadeIn()
	sleep(2)
	dialog"DARYL: Come on!\nStop lagging back there!"
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x0e, 0x06}, noFadeIn=true}
	changeMapPalette(15, 20)
	objSetVisible(9, true)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 7, 3)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetPos(objIndex, 9, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 4)
	end}
	fadeIn()
	waitForFade()
	dialog("DARYL: Or do you like chewing on my wake!", {hideBG=true})
	for i=1,3 do
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	sleep(1/2)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 8)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 8)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 8)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=0, dir=0, pos={0x60, 0x77}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleSetGfx"falcon"
		airshipMoveFwd(800)
		vehicleMove(44, 24)
		vehicleMove(36, 24)
		vehicleMove(52, 24)
		sleep(16/60)
		vehicleMove(68, 8)
		vehicleMove(76, 8)
		sleep(8/60)
		vehicleMove(9, 24)
		vehicleMove(32, 16)
		sleep(8/60)
		vehicleMove(72, 16)
		vehicleMove(80, 32)
		vehicleMove(64, 32)
		fadeOut()
		sleep(2/60)
	end}
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x0a, 0x06}, noFadeIn=true}
	changeMapPalette(15, 20)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 2, 11)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetPos(objIndex, 4, 11)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 4, 12)
	end}
	_0a48a4()
	sleep(10/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 4)
	end}
	dialog"[SETZER]: Listen to you!"
	sleep(1/4)
	dialog("DARYL: This time's for real.\nI'm going to break every record![CLEAR]I'll be known as the woman who flew closest to the stars!", {hideBG=true})
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(5/15)
		objAction(objIndex, 10, false)
	end}
	dialog"[SETZER]: Be back before sunset! I'll be waiting for you on our hill."
	local _0a465d=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 4)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end
	objScript{objIndex=29, cb=_0a465d}
	objScript{objIndex=30, cb=_0a465d}
	objScript{objIndex=31, block=true, cb=_0a465d}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/4)
	local _0a467a=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 4)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end
	objScript{objIndex=29, cb=_0a467a}
	objScript{objIndex=30, cb=_0a467a}
	objScript{objIndex=31, cb=_0a467a}
	objWaitFor(48)
	sleep(1/2)
	fadeOut(8)
	waitForFade()
	sleep(2)
	setMap{mapIndex=214, zUpper=true, dir=3, pos={0x1d, 0x02}, noFadeIn=true, async=true}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 4)
		objSetDir(objIndex, 0)
	end}
	fadeIn(8)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 5)
	end}
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 3)
		sleep(12/15)
		objAction(objIndex, 34, false)
		sleep(16/15)
		objMove(objIndex, 2, 1)
		sleep(20/15)
		objAction(objIndex, 35, false)
	end}
	sleep(2)
	for i=1,17 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		changeSpritePalette{func=4, color=7, intensity=3}
		sleep(3/60)
	end
	sleep(2)
	dialog("\n  The wreck of the Falcon was\n    found a full year later,\n[TAB 6]in a distant land…[END]", {hideBG=true,bottomOfScreen=true})
	objWaitFor(48)
	fadeOut(8)
	waitForFade()
	sleep(1)
	eventFlagSet(1011, false)
	setMap{mapIndex=11, zUpper=true, dir=3, pos={0x17, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	setLayerVel(2, 0, 0, true)
	setMapAnimationSpeed{tile=0, speed=0}
	setMapAnimationSpeed{tile=1, speed=0}
	setMapAnimationSpeed{tile=2, speed=0}
	for i=1,26 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
	end
	objSetVisible(9, true)
	partySetChars(9, 4, 6, 255)
	local _0a46f2=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 24, 8)
		objSetDir(objIndex, 3)
	end
	objScript{objIndex=9, block=true, cb=_0a46f2}
	objScript{objIndex=4, cb=_0a46f2}
	objScript{objIndex=6, cb=_0a46f2}
	objScript{objIndex=52, cb=_0a46f2}
	sleep(1)
	fadeIn(4)
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 4)
	end}
	objSetVisible(4, true)
	objSetVisible(6, true)
	objSetVisible(52, true)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objWaitFor(48)
	dialog"[SETZER]: I restored the craft, and then put it to rest down here."
	sleep(3/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
		sleep(8/15)
		objAction(objIndex, 35, false)
	end}
	sleep(3/4)
	dialog"[EDGAR]: This is THE Falcon?"
	fadeOutSong(64)
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
		sleep(10/15)
		objSetDir(objIndex, 1)
		sleep(8/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(16/15)
		objSetDir(objIndex, 2)
	end}
	playSong(76)
	dialog"[SETZER]: I put it in storage.\nI couldn't bear to look at it.\nBut now it just may save us…[CLEAR]\n[TAB 10]The Falcon.[END]"
	setScreenLocked(false)
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 5)
		sleep(8/15)
		objAction(objIndex, 15, false)
		sleep(4/15)
		objAction(objIndex, 10, false)
	end}
	setMapAnimationSpeed{tile=0, speed=32}
	setMapAnimationSpeed{tile=1, speed=32}
	setMapAnimationSpeed{tile=2, speed=32}
	setLayerVel(2, -16, 0, true)
	sleep(1/2)
	setLayerVel(2, -64, 0, true)
	sleep(1)
	setMap{mapIndex=1, dir=0, pos={0x9e, 0x33}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		unknown_c0(32)
		changeMoveDir(100)
		showFalconRiseFromWater()
	end}
	setMap{mapIndex=17, zUpper=true, dir=3, pos={0x10, 0x08}, noFadeIn=true}
	setScreenLocked(true)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 8)
		objSetDir(objIndex, 3)
	end}
	fadeIn()
	sleep(1)
	dialog"[EDGAR]: I finally think we're gonna pull this off![CLEAR][CELES]: We can attack Kefka's tower from the air![CLEAR][EDGAR]: The Falcon's going to give us one last chance at that guy…"
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog"[SETZER]: But first we need to find our friends!"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(6/15)
		objAction(objIndex, 34, false)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[EDGAR]: Right.\nFirst things first.\n[PAUSE]For once I feel hopeful!"
	sleep(2)
	createObj(25)
	objSetVisible(25, true)
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 10)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 10)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 10)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(10/15)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
		sleep(6/15)
		objAction(objIndex, 35, false)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[CELES]: Hey!\nA bird!"
	setMap{mapIndex=1, dir=0, pos={0x19, 0xa0}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		vehicleSetGfx"bird"
		airshipSetAlt(32256)
		changeCameraDir(180)
		changeMoveDir(180)
		airshipMoveFwd(800)
		vehicleMove(16, 16)
		sleep(24/60)
		vehicleMove(64, 26)
		vehicleMove(32, 26)
		sleep(8/60)
		vehicleMove(16, 18)
		sleep(4/60)
		vehicleMove(18, 2)
		vehicleMove(80, 6)
		sleep(4/60)
		vehicleMove(80, 4)
		vehicleMove(64, 10)
		fadeOut()
		sleep(2/60)
		miniMapVisible = false
	end}
	setMap{mapIndex=11, zUpper=true, dir=3, pos={0x10, 0x08}, noFadeIn=true}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	fadeIn()
	waitForFade()
	sleep(1)
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objAction(objIndex, 27, false)
	end}
	dialog"[CELES]: [SETZER]!\nFollow that bird![CLEAR][SETZER]: But why?[CLEAR][CELES]: I…don't know…!\nSomething inside just tells me it's important…"
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	fadeOut(2)
	waitForFade()
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(441, true)	-- airshipIsVisible
	eventFlagSet(440, true)	-- WorldMap_AltMusic
	eventFlagSet(204, true)	-- DarylsTomb_Flashback
	eventFlagSet(205, true)	-- DarylsTomb_GotFalcon
	eventFlagSet(449, false)	-- disableSprintShoes
	eventFlagSet(450, false)	-- disableMainMenu
	eventFlagSet(158, false)	-- FloatingIsland_CanAccess
	eventFlagSet(844, false)
	eventFlagSet(845, false)
	eventFlagSet(846, false)
	eventFlagSet(847, false)
	eventFlagSet(848, false)
	eventFlagSet(839, false)
	eventFlagSet(1012, false)
	eventFlagSet(833, false)
	eventFlagSet(902, true)
	eventFlagSet(879, true)
	eventFlagSet(903, true)
	eventFlagSet(841, false)
	eventFlagSet(923, true)
	objSetFullHPMP(11)
	setScreenLocked(false)
	_0a0159()
	setMap{mapIndex=1, dir=0, pos={0x19, 0xa0}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		airshipSetAlt(32256)
		changeCameraDir(180)
		changeMoveDir(180)
		airshipMoveFwd(800)
		miniMapVisible = false
		vehicleMove(16, 16)
		sleep(24/60)
		vehicleMove(64, 26)
		vehicleMove(32, 26)
		sleep(8/60)
		vehicleMove(16, 18)
		sleep(4/60)
		vehicleMove(18, 2)
		vehicleMove(16, 6)
		sleep(8/60)
		vehicleMove(80, 4)
		vehicleMove(66, 1)
	end}
end

map.touch[0]=||do
	if eventFlagGet(498) then return end
	eventFlagSet(498, true)
	setUserControl(true)
	for i=1,8 do _0a433f() end
	createObj(19)
	createObj(18)
	objSetVisible(18, true)
	objSetVisible(19, true)
	for i=1,24 do _0a433f() end
	dialog("DARYL: If something should happen to me, the Falcon's yours!", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	dialog("[SETZER]: Nonsense!\nI'll win the Falcon from you when I whip you in a race![CLEAR][SETZER]: You'd better clear outta my way!\nDARYL: Big talk, buster!", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetVisible(objIndex, false)
	end}
	for i=1,8 do _0a434e() end
	deleteObj(18)
	deleteObj(19)
	for i=1,24 do _0a434e() end
	eventFlagSet(499, true)
end

return map
