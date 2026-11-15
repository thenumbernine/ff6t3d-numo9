local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map17_ ----------------
-- Falcon: Exterior (Cutscenes)

local commonEvents = require 'ff6.event.common'
local RestorePartyHP = commonEvents!.RestorePartyHP

local kefkasTowerEvents = require 'ff6.event.kefkas-tower'
local _0ac90b = kefkasTowerEvents!._0ac90b
local _0ac9ed = kefkasTowerEvents!._0ac9ed

local airshipEvents = require 'ff6.event.airship'

map.touch[2] = airshipEvents!.DoomGaze

local phoenixCaveEvents = require 'ff6.event.phoenix-cave'
local _0a0429 = phoenixCaveEvents!._0a0429
local _0a0456 = phoenixCaveEvents!._0a0456
local _0a0469 = phoenixCaveEvents!._0a0469

map.touch[1] = phoenixCaveEvents!.PhoenixCave

--KefkasTower
map.touch[0]:=||do
	if eventFlagGet(41) then
		--_0a0198
		dialog"Right.\nWe're going in!"
		if eventFlagGet(295) then return end
	else
		dialog"Right.\nWe're going in!"
		setMap{mapIndex=1, dir=2, pos={0x89, 0xc6}, vehicle=1}
		vehicleScript{cb=|objIndex|do
			airshipSetAlt(32256)
			vehicleMove(64, 56)
			airshipSetPos(137, 199)
		end}
		setMap{mapIndex=17, setParentMap=true, zUpper=true, dir=3, pos={0x0f, 0x08}, noFadeIn=true}
		setScreenLocked(true)
		_0ac90b()
		_0ac9ed()
		if eventFlagGet(752) then
			objScript{objIndex=0, cb=|objIndex|do
				objSetPos(objIndex, 21, 7)
				objSetDir(objIndex, 2)
			end}
		end
		if eventFlagGet(753) then
			objScript{objIndex=1, cb=|objIndex|do
				objSetPos(objIndex, 23, 9)
				objSetDir(objIndex, 3)
			end}
		end
		if eventFlagGet(754) then
			objScript{objIndex=2, cb=|objIndex|do
				objSetPos(objIndex, 24, 7)
				objSetDir(objIndex, 3)
			end}
		end
		if eventFlagGet(755) then
			objScript{objIndex=3, cb=|objIndex|do
				objSetPos(objIndex, 25, 9)
				objSetDir(objIndex, 3)
			end}
		end
		if eventFlagGet(756) then
			objScript{objIndex=4, cb=|objIndex|do
				objSetPos(objIndex, 16, 8)
				objSetDir(objIndex, 2)
			end}
		end
		if eventFlagGet(757) then
			objScript{objIndex=5, cb=|objIndex|do
				objSetPos(objIndex, 14, 6)
				objSetDir(objIndex, 3)
			end}
		end
		if eventFlagGet(758) then
			objScript{objIndex=6, cb=|objIndex|do
				objSetPos(objIndex, 17, 8)
				objSetDir(objIndex, 3)
			end}
		end
		if eventFlagGet(759) then
			objScript{objIndex=7, cb=|objIndex|do
				objSetPos(objIndex, 18, 9)
				objSetDir(objIndex, 2)
			end}
		end
		if eventFlagGet(760) then
			objScript{objIndex=8, cb=|objIndex|do
				objSetPos(objIndex, 11, 7)
				objSetDir(objIndex, 3)
			end}
		end
		if eventFlagGet(761) then
			objScript{objIndex=9, cb=|objIndex|do
				objSetPos(objIndex, 15, 8)
				objAction(objIndex, 10, false)
			end}
		end
		objSetVisible(10, false)
		objSetVisible(11, false)
		objSetVisible(12, false)
		objSetVisible(13, false)
		sleep(2)
		fadeIn()
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			sleep(8/15)
			objAction(objIndex, 25, false)
		end}
		dialog"[EDGAR]: It's time to break into Kefka's domain!"
		sleep(1/2)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(8/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 2)
			objAction(objIndex, 28, false)
		end}
		objScript{objIndex=9, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		dialog("[SETZER]: What's wrong?\n[CELES]……", {bottomOfScreen=true})
		sleep(6/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1)
		dialog("[CELES]: The Statues give the Espers the magical energy they need to live.\nIf we destroy the Statues…", {bottomOfScreen=true})
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 2)
		end}
		dialog("[EDGAR]: What'll happen?", {bottomOfScreen=true})
		sleep(1/2)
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
			objAction(objIndex, 34, false)
		end}
		dialog("[CELES]: I'm really not sure,\nbut…", {bottomOfScreen=true})
		setCharSwitchFlags(0xe1)
		charSwitch{
			{7, ||do
				objScript{objIndex=7, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 1)
					objMove(objIndex, 3, 1)
					objAction(objIndex, 34, false)
				end}
				objScript{objIndex=4, block=true, cb=|objIndex|do
					objSetDir(objIndex, 1)
				end}
				dialog("[STRAGO]: The Espers…and magic, too, will most definitely disappear from this world.", {bottomOfScreen=true})
			end},
			{6, ||do
				objScript{objIndex=6, block=true, cb=|objIndex|do
					objSetDir(objIndex, 2)
				end}
				dialog("[CELES]: The Espers, and magic, too, will cease to exist.", {bottomOfScreen=true})
			end},
		}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1)
		for i=1,3 do
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 21, true)
			end}
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
		end
		sleep(1/2)
		dialog("[EDGAR]: And then…", {bottomOfScreen=true})
		sleep(3/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		dialog("[CELES]: What will happen to …\n[TERRA]…?", {bottomOfScreen=true})
		if eventFlagGet(416) then
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 2)
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 1, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objAction(objIndex, 32, false)
			end}
		end
	end
	--_0a02d5
	sleep(2)
	RestorePartyHP()
	openSelectPartyMenu(3, 0, true)
	setMap{mapIndex=17, zUpper=true, dir=3, pos={0x0f, 0x08}, noFadeIn=true, async=true}
	partySetMap(3, 17)
	_0a0429()
	partySetActive(3)
	sortObjects()
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 17, 10)
	end}
	objSetVisible(49, true)
	updateParty()
	_0a0456()
	partySetActive(3)
	sortObjects()
	_0a0469()
	fadeOut()
	waitForFade()
	partySetActive(1)
	sortObjects()
	eventFlagSet(460, true)
	setMap{mapIndex=334, zUpper=true, dir=3, pos={0x0b, 0x07}, noFadeIn=true, useStartEvent=true, async=true}
	eventFlagSet(460, false)
	setScreenLocked(true)
	objSetVisible(49, false)
	partySetMap(2, 334)
	partySetMap(3, 334)
	partySetActive(2)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 7)
	end}
	objSetVisible(49, true)
	sortObjects()
	updateParty()
	partySetActive(3)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 56, 9)
	end}
	objSetVisible(49, true)
	sortObjects()
	updateParty()
	partySetActive(1)
	sortObjects()
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 11, 0)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 3)
	end}
	updateParty()
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	partySetActive(2)
	sortObjects()
	updateParty()
	objWaitFor(48)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
	end}
	sleep(14/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		changeLayerPriority(2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objWaitFor(48)
	partySetActive(3)
	sortObjects()
	updateParty()
	fadeOutSong(64)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 5)
		objAction(objIndex, 9, true)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(48)
	partySetActive(1)
	sortObjects()
	updateParty()
	setMap{mapIndex=334, zUpper=true, dir=3, pos={0x09, 0x10}, useStartEvent=true}
	setScreenLocked(false)
	if not eventFlagGet(41) then
		dialog"The Statues are up ahead…"
	end
	dialog("   Divide into 3 groups.\n   Use the Y Button to switch\n   between them.", {hideBG=true,bottomOfScreen=true})
	eventFlagSet(462, true)
	eventFlagSet(702, true)
	eventFlagSet(41, true)
end

return map
