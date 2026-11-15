local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map297_ ----------------
-- Darill's Tomb: Entrance

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.touch[0]=||do
	if eventFlagGet(203) then return end
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(425) then return end
	SetPartyForCharFlag()
	partySetChars(9, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[CELES]: This person…\nShe was your friend?[CLEAR][SETZER]: Yeah.\nShe was a piece of work.\nNothing scared her…"
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
		sleep(8/15)
		objAction(objIndex, 28, false)
	end}
	eventFlagSet(203, true)
	playSound(187)
	shakeScreen(243)
	map.start()
	sleep(6/4)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 35, false)
		sleep(4/15)
		objAction(objIndex, 35, true)
	end}
	dialog"[SETZER]: Could be anything lurking down here, so keep your eyes peeled!"
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	PartyHideAllExceptLeaderAndGiveUserControl()
end

map.start=||do
	if not eventFlagGet(203) then return end
	setMapLayer{layer=1, x=7, y=8, w=3, h=2, data={194, 194, 194, 187, 240, 240}}
	setMapLayer{layer=2, x=7, y=8, w=3, h=2, data={122, 36, 121, 138, 35, 137}}
	refreshMapLayerChanges()
end

return map
