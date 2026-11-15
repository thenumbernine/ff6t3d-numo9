local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map140_ ----------------
-- Phantom Train: Platform (Party Gets On)

local commonEvents = require 'ff6.event.common'
local _0b6a37 = commonEvents!._0b6a37
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local map120_start = require 'ff6.event.120'!.start

map.start=||do
	playSong(0)
	setMapLayer{layer=1, x=58, y=7, w=1, h=2, data={184, 190}}
	setMapLayer{layer=1, x=70, y=10, w=15, h=2, data={122, 122, 122, 122, 122, 122, 122, 122, 122, 122, 122, 2, 122, 125, 233, 137, 136, 137, 137, 137, 137, 137, 137, 137, 3, 137, 137, 136, 138, 134}}
	setMapLayer{layer=2, x=15, y=9, w=14, h=2, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 249, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 220, 3, 222, 1, 1, 1}}
	setMapLayer{layer=1, x=56, y=10, w=14, h=2, data={238, 120, 2, 122, 120, 122, 122, 122, 122, 122, 125, 122, 122, 122, 132, 136, 137, 137, 137, 137, 137, 137, 137, 137, 137, 137, 137, 137}}
	setMapLayer{layer=2, x=2, y=9, w=13, h=2, data={1, 249, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}}
	setMapLayer{layer=2, x=24, y=10, w=1, h=2, data={3, 19}}
	refreshMapLayerChanges()
	map120_start()
end

map.touch[0]=||do
	if eventFlagGet(496) then return end
	setMapLayer{layer=2, x=24, y=10, w=1, h=2, data={2, 18}, refresh=true}
	playSound(44)
	eventFlagSet(496, true)
end

map.touch[1]=||do
	if eventFlagGet(56) then return end
	setScreenLocked(true)
	SetPartyForCharFlag()
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[CYAN]: A train's there!?\n[PAUSE]But I thought Doma's railway had been destroyed…?[CLEAR][SABIN]: May be survivors inside. Let's take a look."
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	PartySetNotSolid()
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	eventFlagSet(56, true)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
end

map.touch[2]=||do
	SetPartyForCharFlag()
	eventFlagSet(460, true)
	dialog("[SABIN]: Hey!\n[PAUSE]We can get in right here!", {async=true})
	eventFlagSet(380, false)
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	waitForDialogWindow()
	objScript{objIndex=3, cb=|objIndex|do
		sleep(9/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(9/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[CYAN]: Sir [SABIN]!"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objAction(objIndex, 36, false)
		sleep(3/15)
		objAction(objIndex, 37, false)
		sleep(3/15)
		objAction(objIndex, 36, false)
		sleep(3/15)
		objAction(objIndex, 37, false)
		sleep(3/15)
	end}
	dialog"[SABIN]: We can't just wander around out here!\nWe have to go on board!"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 27, false)
	end}
	dialog"[CYAN]: Sir [SABIN]!"
	objScript{objIndex=2, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
		objAction(objIndex, 20, false)
	end}
	dialog"[SABIN]: Don't worry!"
	playSound(44)
	setMapLayer{layer=1, x=72, y=7, w=1, h=2, data={6, 22}, refresh=true}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objSetVisible(5, false)
	dialog"[CYAN]: Sir [SABIN]!"
	fadeOut(8)
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
	end}
	objSetVisible(2, false)
	objSetVisible(3, false)
	eventFlagSet(1286, false)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	eventFlagSet(1062, false)
	eventFlagSet(1063, false)
	waitForFade()
	setMap{mapIndex=145, dir=0, pos={0x1a, 0x0b}, async=true}
	setScreenLocked(false)
	objScript{objIndex=5, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objSetVisible(5, true)
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
		sleep(5/15)
		objSetDir(objIndex, 1)
		sleep(5/15)
		objSetDir(objIndex, 3)
		sleep(5/15)
		objSetDir(objIndex, 0)
		sleep(5/15)
		objSetDir(objIndex, 2)
		sleep(5/15)
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(5)
	for i=1,2 do
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 25, false)
			sleep(3/15)
			objAction(objIndex, 26, false)
			sleep(3/15)
		end}
	end
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[SABIN]: What on earth…?"
	objSetVisible(2, true)
	objSetVisible(3, true)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"[CYAN]: Let me off!\nThis train's haunted!"
	sleep(3/4)
	playSound(146)
	sleep(2)
	playSound(146)
	sleep(3/4)
	playSong(32)
	eventFlagSet(460, false)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	shakeScreen(243)
	sleep(6/4)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[SABIN]: I…it's moving!\n[CYAN]: If we don't get off now…"
	PartySetNotSolid()
	objScript{objIndex=3, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	battleFlagSet(75, true)
	PartySetSolid()
	_0b6a37()
	PartyHideAllExceptLeaderAndGiveUserControl()
end

map.touch[3]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	map.touch[2]()
end

return map
