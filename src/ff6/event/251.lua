local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map251_ ----------------
-- Vector: Castle Dining Room

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

local _0c8a92=||do
	dialog"TROOPER: Just as we thought…"
end

map.npc[0]=||do
	dialog"GESTAHL: ……"
end
map.npc[6]=||do
	dialog"CID: All will be put right if we can achieve peace…!"
end

-- why is the timer callback set to Return? hmm...
timerAddrs[0x0a5eb3] = assert(Return)

map.npc[2]=map.npc[3]:=map.npc[4]:=map.npc[5]:=||do
	if eventFlagGet(567) then return _0c8a92() end
	dialog"TROOPERS: We want to test your strength![CLEAR]Won't you fight with us for a couple of minutes?\n[PROMPT] Sure\n[PROMPT] Sorry"
	return callForDialogResult(
		||do
			-- why is the timer callback set to Return? hmm...
			startTimer{duration=7200, timerIndex=0, showInMenu=true, endsBattle=true, showInMap=true, cb=0x0a5eb3}
			eventBattle{eventBattleOptionsIndex=30, background=63}
			if not battleFlagGet(64) then
				flashScreenColor(32)
				if not eventFlagGet(559) then goto _0c8a8c end
			end
			--_0c8a6e
			if not battleFlagGet(69) then
				flashScreenColor(128)
				if not eventFlagGet(559) then goto _0c8a8c end
			end
			--_0c8a7b
			if not battleFlagGet(68) then
				flashScreenColor(64)
				if not eventFlagGet(559) then goto _0c8a8c end
			end
			--_0c8a88
			eventVars[0] += 5
::_0c8a8c::
			stopTimer(0)
			fadeIn()
			waitForFade()
			eventFlagSet(567, true)
			return _0c8a92()
		end,
		assert(Return)
	)
end

local IsThereAnythingElse = require 'ff6.event.vector'!.IsThereAnythingElse

map.touch[0]=||do
	if eventFlagGet(125) then return end
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
	dialog"Shall we begin again?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			PartySetNotSolid()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			SetPartyForCharFlag()
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 4)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
				sleep(16/15)
			end}
			setScreenLocked(true)
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 5)
			end}
			PartySetSolid()
			if eventFlagGet(559) then return end
			return IsThereAnythingElse()
		end,
		assert(Return)
	)
end

return map
