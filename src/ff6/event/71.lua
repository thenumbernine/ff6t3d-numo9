local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map71_ ----------------
-- Cave to South Figaro: Outside

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local _0a8482 = commonEvents!._0a8482

map.npc[1]=||do
	_0a8482()
	setMap{mapIndex=0, dir=2, pos={0x49, 0x5d}}
	endScript()
end

map.npc[2]=||do
	if not eventFlagGet(264) then
		--_0a7668
		dialog"This cave leads to South Figaro. It's closed now due to construction."
		return
	end
	MoveToFaceUpAtNPC()
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	SetPartyForCharFlag()
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"SOLDIER: King [EDGAR]!\nWhere are you headed?[CLEAR][EDGAR]: Through the cave, and eastward to South Figaro.[CLEAR][EDGAR]: Return to the castle, and tell the others we're safe.[CLEAR]SOLDIER: Yes, Sir!\nTake care!"
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetVehicle(objIndex, 1, true)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	sleep(1/2)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objSetSolid(1, false)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objSetSolid(1, true)
	objSetSolid(0, true)
	objSetSolid(4, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(786, false)
	eventFlagSet(460, false)
end

map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(26) then
		--_0a5f04
		setMap{mapIndex=70, zUpper=true, dir=0, pos={0x2f, 0x27}, useStartEvent=true}
	else
		setMap{mapIndex=73, zUpper=true, dir=0, pos={0x2f, 0x27}, useStartEvent=true}
	end
end

return map
