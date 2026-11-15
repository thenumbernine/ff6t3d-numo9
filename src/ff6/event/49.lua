local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map49_ ----------------
-- Narshe: Checkpoint Cave (WoB)

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

-- only map49
local _0ce405=||do
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
end

map.touch[18]=||do
	if eventFlagGet(496) then return end
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 7)
	end}
	sleep(1/2)
	playSound(141)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 111, 24)
		objSetSpeed(objIndex, 3)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 1)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	playSound(141)
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
	end}
	setScreenLocked(false)
	eventFlagSet(496, true)
	eventVars[0] = 0
	eventVars[1] = 0
	if eventFlagGet(728) then return end
	SetPartyForCharFlag()
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Goodness…\n[TERRA]: What's that…?[CLEAR][EDGAR]: I think this's a security check point. If we follow the light exactly, we'll probably be okay.[CLEAR]If we make a mistake, the light'll surround us.\nTo proceed safely we must “tag” the glimmering light."
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		sleep(4/15)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(728, true)
end

map.touch[0]=||do
	eventVarCmp(eventVars[0], 0)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 109, 22)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 110, 22)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 111, 22)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 111, 23)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 111, 24)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 110, 24)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 109, 24)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 109, 23)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 1
	setUserControl(true)
end

map.touch[1]=||do
	eventVarCmp(eventVars[0], 7)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 112, 22)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 113, 22)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 114, 22)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 114, 23)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 114, 24)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 113, 24)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 112, 24)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 112, 23)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 2
	setUserControl(true)
end

map.touch[2]=||do
	eventVarCmp(eventVars[0], 1)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 105, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 106, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 107, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 107, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 107, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 106, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 105, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 105, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 3
	setUserControl(true)
end

map.touch[3]=||do
	eventVarCmp(eventVars[0], 3)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 108, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 109, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 110, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 110, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 110, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 109, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 108, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 108, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 4
	setUserControl(true)
end

map.touch[4]=||do
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 109, 19)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 110, 19)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 111, 19)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 111, 20)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 111, 21)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 110, 21)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 109, 21)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 109, 20)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
	eventFlagSet(437, true)
	eventVars[0] = 5
	setUserControl(true)
end

map.touch[5]=||do
	eventVarCmp(eventVars[0], 16)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 111, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 112, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 113, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 113, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 113, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 112, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 111, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 111, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 6
	setUserControl(true)
end

map.touch[6]=||do
	eventVarCmp(eventVars[0], 6)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 112, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 113, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 114, 19)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 114, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 114, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 113, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 112, 21)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 112, 20)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 7
	eventVars[1] = 7
	setUserControl(true)
end

local _0cde9e=||do
	eventFlagSet(437, true)
	eventVars[0] = 8
	setUserControl(true)
end

map.touch[7]=||do
	eventVarCmp(eventVars[1], 7)
	if eventFlagGet(416) then
		eventVarCmp(eventVars[0], 21)
		if eventFlagGet(416) then
			return _0cde9e()
		-- else run through _0cde25 and then call _0cde9e
		end
	end
	--_0cde25
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 115, 19)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 116, 19)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 117, 19)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 117, 20)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 117, 21)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 116, 21)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 115, 21)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 115, 20)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
	return _0cde9e()
end

map.touch[8]=||do
	eventVarCmp(eventVars[0], 4)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 108, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 109, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 110, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 110, 17)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 110, 18)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 109, 18)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 108, 18)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 108, 17)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 9
	setUserControl(true)
end

map.touch[9]=||do
	eventVarCmp(eventVars[0], 9)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 111, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 112, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 113, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 113, 17)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 113, 18)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 112, 18)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 111, 18)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 111, 17)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 16
	setUserControl(true)
end

map.touch[10]=||do
	eventVarCmp(eventVars[0], 18)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 111, 15)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 112, 15)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 113, 15)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 113, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 113, 17)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 112, 17)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 111, 17)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 111, 16)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 17
	setUserControl(true)
end

map.touch[11]=||do
	eventVarCmp(eventVars[1], 7)
	if eventFlagGet(416) then
		eventVarCmp(eventVars[0], 8)
		if eventFlagGet(416) then goto _0ce0d4 end
	end
	--_0ce05b
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 115, 15)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 116, 15)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 117, 15)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 117, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 117, 17)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 116, 17)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 115, 17)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 115, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
::_0ce0d4::
	eventFlagSet(437, true)
	eventVars[0] = 18
	setUserControl(true)
end

map.touch[12]=||do
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 108, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 109, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 110, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 110, 15)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 110, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 109, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 108, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 108, 15)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
	eventFlagSet(437, true)
	eventVars[0] = 19
	setUserControl(true)
end

map.touch[13]=||do
	eventVarCmp(eventVars[0], 17)
	if not eventFlagGet(416) then
		if eventFlagGet(437) then return end
		_0ce405()
		playSound(223)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 111, 12)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			until false
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 112, 12)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 1)
			until false
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 113, 12)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 113, 13)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			until false
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 113, 14)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
			until false
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 112, 14)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
			until false
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 111, 14)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 2)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
			until false
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 111, 13)
			objSetSpeed(objIndex, 3)
			repeat
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 1)
			until false
		end}
		sleep(1/2)
	end
	eventFlagSet(437, true)
	eventVars[0] = 20
	setUserControl(true)
end

map.touch[14]=||do
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 108, 12)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 109, 12)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 110, 12)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 110, 13)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 110, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 109, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 108, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 108, 13)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
	eventFlagSet(437, true)
	setUserControl(true)
end

map.touch[15]=||do
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 115, 12)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 116, 12)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 117, 12)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 117, 13)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 117, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 116, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 115, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 115, 13)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
	eventFlagSet(437, true)
	setUserControl(true)
end

map.touch[16]=||do
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 105, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 106, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 107, 14)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 107, 15)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 107, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 106, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 105, 16)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 105, 15)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
	eventFlagSet(437, true)
	setUserControl(true)
end

map.touch[17]=||do
	eventVarCmp(eventVars[1], 7)
	if eventFlagGet(416) then
		eventVarCmp(eventVars[0], 2)
		if eventFlagGet(416) then goto _0ce3ec end
	end
	--_0ce373
	if eventFlagGet(437) then return end
	_0ce405()
	playSound(223)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 115, 22)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 116, 22)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 117, 22)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 117, 23)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 117, 24)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 116, 24)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 115, 24)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 115, 23)
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	sleep(1/2)
::_0ce3ec::
	eventFlagSet(437, true)
	eventVars[0] = 21
	setUserControl(true)
end

map.touch[19]=||do
	if eventFlagGet(437) then return end
	eventVars[0] = 0
	eventVars[1] = 0
	eventFlagSet(437, true)
end

map.npc[6]=||do
	playSound(204)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 3, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 1, 1)
		objSetPos(objIndex, 0, 0)
		sleep(1/15)
	end}
	playSound(141)
	setUserControl(true)
end
map.npc[0]=map.npc[1]:=map.npc[2]:=map.npc[3]:=map.npc[4]:=map.npc[5]:=map.npc[7]:=||do
	eventBattle{eventBattleOptionsIndex=38, background=63}
	PostBattle()
	eventFlagSet(437, false)
	setMap{mapIndex=49, dir=0, pos={0x6f, 0x1b}, noFadeIn=true, useStartEvent=true, async=true}
	fadeIn()
	waitForFade()
	setUserControl(false)
end

return map
