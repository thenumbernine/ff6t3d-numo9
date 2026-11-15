local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map93_ ----------------
-- Sabin's House: Exterior

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.npc[0]=||do
	if eventFlagGet(496) then return end
	MoveToFaceUpAtNPC()
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	SetPartyForCharFlag()
	partySetChars(4, 255, 255, 255)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[EDGAR]: What the…"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(4/15)
		objAction(objIndex, 36, false)
		sleep(10/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[EDGAR]: You know this guy?"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		sleep(1/15)
		objAction(objIndex, 44, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 44, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"MAN: Of course. He left a couple of days ago after he heard Master Duncan was slain.\nHe headed into the mountains.[CLEAR]I heard Duncan's son, Vargas, is missing as well.\nI have a bad feeling about this…"
	eventFlagSet(774, false)
	eventFlagSet(496, true)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 6)
		objSetVisible(objIndex, false)
	end}
	objSetSolid(1, false)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(1, true)
	objSetSolid(0, true)
	objSetSolid(4, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
end

return map
