local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map94_ ----------------
-- Sabin's House: Interior

local commonEvents = require 'ff6.event.common'
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.touch[0]=||do
	if not eventFlagGet(436) or eventFlagGet(16) or not eventFlagGet(433) then return end
	dialog("[EDGAR]: Flowers…\nHis favorite…", {bottomOfScreen=true})
	eventFlagSet(496, true)
end
map.touch[1]=||do
	if not eventFlagGet(436) or eventFlagGet(16) or not eventFlagGet(432) then return end
	dialog("[EDGAR]: And this…\nHis favorite tea…", {bottomOfScreen=true})
	eventFlagSet(496, true)
end
map.touch[2]=map.touch[3]:=||do
	if not eventFlagGet(436) or eventFlagGet(16) or not eventFlagGet(432) then return end
	dialog("[EDGAR]: These dishes!\nThey were his favorite!", {bottomOfScreen=true})
	eventFlagSet(496, true)
end

map.touch[4]=||do
	if eventFlagGet(256) or eventFlagGet(16) then return end
	if not eventFlagGet(432) then
		--_0a814e
		if not eventFlagGet(496) then return end
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
		sleep(8/4)
		SetPartyForCharFlag()
		partySetChars(4, 255, 255, 255)
		objSetSolid(49, false)
		objSetSolid(50, false)
		objSetSolid(51, false)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 3)
			sleep(8/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objAction(objIndex, 35, false)
		end}
		dialog("[EDGAR]: [SABIN]…he was…here?!", {bottomOfScreen=true})
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 3)
			objSetVisible(objIndex, false)
		end}
		sortObjects()
		eventFlagSet(774, true)
		PartyHideAllExceptLeaderAndGiveUserControl()
		objSetSolid(49, true)
		objSetSolid(50, true)
		objSetSolid(51, true)
		setMap{mapIndex=93, zUpper=true, dir=2, pos={0x07, 0x0b}}
		eventFlagSet(496, true)
		eventFlagSet(256, true)
		eventFlagSet(496, false)
		return
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	SetPartyForCharFlag()
	partySetChars(4, 255, 255, 255)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		sleep(6/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 35, false)
	end}
	dialog("[EDGAR]: Hm…\nWhat's that smell…?", {bottomOfScreen=true})
	objSetSolid(1, false)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objSetSolid(1, true)
	objSetSolid(0, true)
	objSetSolid(4, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
end

-- TODO also map24_touch1, map162_touch1
map.touch[5]=map.touch[6]:=map.touch[7]:=||do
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

return map
