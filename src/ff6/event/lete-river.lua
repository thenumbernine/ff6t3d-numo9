local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- lete river common scripts

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

--_0b0498
M.LeteBattle7=||do
	eventBattle{eventBattleOptionsIndex=7, background=13}
	PostBattle()
	fadeIn()
end

-- called by map9 & map113
--_0b0486
M.LeteBattle7_5050=||do
	if math.random() < .5 then return M.LeteBattle7() end
end

--_0b04a1
M.LeteBattle8=||do
	eventBattle{eventBattleOptionsIndex=8, background=13}
	PostBattle()
	fadeIn()
end

-- called by:
--	WhichWay
-- 		(called LeteRiverLoop
--			(map114_touch2, _0b05f0
--				(called by map113_touch0, map113_npc0, map113_npc1))
--	map9_npc2, map9_npc3, map9_npc4
--	map113_touch0, map113_npc0, map113_npc1
M.LeteBattle8_5050=||do
	if math.random() < .5 then return M.LeteBattle8() end
end

--_0b04aa
M.ClearVehicle=||do
	objSetVehicle(49, 0, false)
	objSetVehicle(50, 0, false)
	objSetVehicle(51, 0, false)
	objSetVehicle(52, 0, false)
end

-- defined below
local WhichWay

-- called by map114_touch2, _0b05f0 (called by map113_touch0, map113_npc0, map113_npc1)
--_0b07cc
M.LeteRiverLoop=||do
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 8)
	end}
	objWaitFor(49)
	M.LeteBattle7_5050()
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 1)
	end}
	objWaitFor(49)
	if eventFlagGet(374) then return end
	return WhichWay()
end

-- called by itself, LeteRiverLoop (map114_touch2, _0b05f0 (called by map113_touch0, map113_npc0, map113_npc1))
--_0b07f2
WhichWay=||do
	dialog"Hey, which way?\n[TAB 9][PROMPT]  (Up)\n\n [PROMPT] (Left)[END]"
	return callForDialogResult(
		||do
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 4)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 1, 8)
				objMove(objIndex, 1, 2)
			end}
			objWaitFor(49)
			M.LeteBattle8_5050()
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 7)
				objMoveDiag(objIndex, 7)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 2, 8)
				objMove(objIndex, 2, 3)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 3, 2)
			end}
			objWaitFor(49)
			M.LeteBattle7_5050()
			objScript{objIndex=49, cb=|objIndex|do
				objMove(objIndex, 3, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 8)
				objMoveDiag(objIndex, 11)
			end}
			objWaitFor(49)
			M.LeteBattle7_5050()
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 11)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
			end}
			objWaitFor(49)
			if eventFlagGet(374) then return end
			return WhichWay()
		end,
		||do
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 9)
				objMoveDiag(objIndex, 9)
				objMove(objIndex, 3, 2)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 3, 4)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 3)
				objMoveDiag(objIndex, 4)
			end}
			objWaitFor(49)
			M.LeteBattle8_5050()
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
			end}
			objWaitFor(49)
			setMap{mapIndex=114, dir=0, pos={0x06, 0x17}, useStartEvent=true}
			if eventFlagGet(374) then return end
			--b04e6
			objScript{objIndex=49, cb=|objIndex|do
				objAction(objIndex, 49, false)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 3)
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 2)
			end}
			objWaitFor(49)
			M.ClearVehicle()
			createObj(17)
			sortObjects()
			objSetVisible(17, true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				changeLayerPriority(2)
			end}
			shakeScreen(129)
			playSound(206)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objJumpHigh(objIndex)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 0, 3)
				objSetDir(objIndex, 2)
				changeLayerPriority(0)
			end}
			eventFlagSet(1277, true)
		end
	)
end

-- called from map113 & map114
-- set party vehicle to the raft sprite...
--_0b050f
M.SetVehicleRaft=||do
	objSetVehicle(49, 3, true)
	objSetVehicle(50, 3, true)
	objSetVehicle(51, 3, true)
	objSetVehicle(52, 3, true)
end

return M
