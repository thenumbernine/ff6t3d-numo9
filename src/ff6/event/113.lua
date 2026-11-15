local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map113_ ----------------
-- Lete River: Exterior

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local Return = commonEvents!.Return

local leteRiverEvents = require 'ff6.event.lete-river'
local LeteBattle7 = leteRiverEvents!.LeteBattle7
local LeteBattle7_5050 = leteRiverEvents!.LeteBattle7_5050
local LeteBattle8 = leteRiverEvents!.LeteBattle8
local LeteBattle8_5050 = leteRiverEvents!.LeteBattle8_5050
local LeteRiverLoop = leteRiverEvents!.LeteRiverLoop
local ClearVehicle = leteRiverEvents!.ClearVehicle
local SetVehicleRaft = leteRiverEvents!.SetVehicleRaft

-- called by map113 only: _0b05f0 (called by map.touch[0], map.npc[0], map.npc[1])
local _0b04b7=||do
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 49, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objWaitFor(49)
	ClearVehicle()
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeLayerPriority(2)
	end}
	shakeScreen(129)
	playSound(206)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
		changeLayerPriority(0)
	end}
	eventFlagSet(1276, true)
end

map.start=||do
	if eventFlagGet(25) then
		createObj(17)
		sortObjects()
		objSetVisible(17, true)
	end
	spcInterrupt(0xff0081)
	changeMapPalette(15, 11)
end

map.touch[0]=map.npc[0]:=map.npc[1]:=||do
	if eventFlagGet(437) then return end
	if not eventFlagGet(24) then return end
	if not eventFlagGet(26) then
		objStatusAnd(4, 0xfff7)
		objStatusAnd(0, 0xfff7)
		objStatusAnd(5, 0xfff7)
		objStatusAnd(14, 0xfff7)
		objIncHP(4, math.huge)
		objIncMP(4, math.huge)
		objIncHP(0, math.huge)
		objIncMP(0, math.huge)
		objIncHP(5, math.huge)
		objIncMP(5, math.huge)
		objIncHP(14, math.huge)
		objIncMP(14, math.huge)
		dialog"Here we go!\nThis raft'll take us to Narshe!"
	end
	if eventFlagGet(26) then
		eventFlagSet(599, true)
	end
	eventFlagSet(437, true)
	dialog"Hop aboard the raft?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			--_0b05f0
			eventFlagSet(1276, false)
			eventFlagSet(1277, false)
			PartyHideAllExceptLeaderAndGiveUserControl()
			setUserControl(false)
			objSetSolid(49, false)
			if not eventFlagGet(599) then
				fadeOut(8)
			end
			--_0b0603
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objDisableAnimation(objIndex)
				objMove(objIndex, 2, 3)
				objEnableAnimation(objIndex)
			end}
			SetVehicleRaft()
			deleteObj(17)
			sortObjects()
			objSetVisible(17, false)
			objSetVisible(49, true)
			if not eventFlagGet(25) then
				setMap{mapIndex=5, dir=2, pos={0x14, 0x15}, noFadeIn=true, async=true}
				objSetVisible(49, false)
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetPos(objIndex, 32, 32)
				end}
				fadeIn()
				waitForFade()
				dialog"Head toward Narshe, but protect Banon at all costs.[CLEAR]If Banon is put out of commission, your journey's over."
				setMap{mapIndex=113, dir=1, pos={0x1f, 0x38}, noFadeIn=true, useStartEvent=true}
				deleteObj(17)
				sortObjects()
				objSetVisible(17, false)
				objSetVisible(49, true)
			end
			--_0b063d
			PartyHideAllExceptLeaderAndGiveUserControl()
			setUserControl(false)
			objSetSolid(49, true)
			if not eventFlagGet(599) then
				fadeIn()
				waitForFade()
			end
			--_0b064c
			if eventFlagGet(599) then
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMove(objIndex, 2, 1)
				end}
			end
			--_0b0657
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 1, 2)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 1, 3)
				objMoveDiag(objIndex, 6)
				objMove(objIndex, 1, 1)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 1, 2)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 1, 1)
				objMove(objIndex, 1, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
			end}
			objWaitFor(49)
			LeteBattle7()
			eventFlagSet(25, true)
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 7)
			end}
			objWaitFor(49)
			dialog"Which way?\n    [PROMPT] (Straight)\n\n [PROMPT] (Left)[TAB 6][PROMPT] (Right)[END]"
			return callForDialogResult(
				||do
					objScript{objIndex=49, cb=|objIndex|do
						objSetSpeed(objIndex, 3)
						objMove(objIndex, 0, 6)
						objMoveDiag(objIndex, 11)
						objMove(objIndex, 0, 1)
						objMoveDiag(objIndex, 11)
					end}
					objWaitFor(49)
					LeteBattle7_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 0, 8)
						objMoveDiag(objIndex, 11)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 2)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMove(objIndex, 3, 1)
						objMoveDiag(objIndex, 2)
						objMove(objIndex, 3, 1)
					end}
					objWaitFor(49)
					LeteBattle8()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 3, 1)
						objMoveDiag(objIndex, 2)
						objMoveDiag(objIndex, 9)
						objMoveDiag(objIndex, 9)
						objMove(objIndex, 3, 3)
						objMoveDiag(objIndex, 10)
						objMove(objIndex, 0, 6)
					end}
					objWaitFor(49)
					LeteBattle7_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 0, 4)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 4)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 5)
						objMove(objIndex, 1, 2)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 1)
						objMoveDiag(objIndex, 5)
						objMoveDiag(objIndex, 5)
						objMove(objIndex, 1, 3)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 1)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 3)
						objMoveDiag(objIndex, 5)
					end}
					objWaitFor(49)
					LeteBattle7_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 1, 7)
						objMoveDiag(objIndex, 1)
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 1, 1)
						objMoveDiag(objIndex, 0)
						objMove(objIndex, 0, 1)
						objSetSpeed(objIndex, 3)
						objMove(objIndex, 0, 5)
					end}
					objWaitFor(49)
					LeteBattle7()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 0, 8)
					end}
					objWaitFor(49)
					setMap{mapIndex=114, dir=0, pos={0x0d, 0x24}, useStartEvent=true}
					if not eventFlagGet(374) then return _0b04b7() end
					return _0b06f7(objIndex)
				end,
				||do
					objScript{objIndex=49, cb=|objIndex|do
						objSetSpeed(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMove(objIndex, 3, 1)
						objMoveDiag(objIndex, 2)
					end}
					objWaitFor(49)
					LeteBattle8()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 3, 1)
						objMoveDiag(objIndex, 10)
						objMove(objIndex, 3, 1)
						objMoveDiag(objIndex, 2)
						objMove(objIndex, 3, 1)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 11)
						objMove(objIndex, 0, 4)
						objMove(objIndex, 0, 8)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 10)
						objMove(objIndex, 3, 2)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 11)
					end}
					objWaitFor(49)
					LeteBattle7_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 0, 8)
						objMoveDiag(objIndex, 4)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 5)
						objMoveDiag(objIndex, 5)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 3)
						objMoveDiag(objIndex, 5)
						objMove(objIndex, 1, 3)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 1)
						objMoveDiag(objIndex, 1)
					end}
					objWaitFor(49)
					LeteBattle7_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 1, 3)
						objMoveDiag(objIndex, 5)
						objMove(objIndex, 1, 7)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 1)
						objMoveDiag(objIndex, 0)
						objMove(objIndex, 0, 2)
					end}
					objWaitFor(49)
					LeteBattle8_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 0, 8)
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 0, 4)
					end}
					objWaitFor(49)
					setMap{mapIndex=114, dir=0, pos={0x0d, 0x24}, useStartEvent=true}
					if not eventFlagGet(374) then return _0b04b7() end
					return _0b075c(objIndex)
				end,
				||do
					objScript{objIndex=49, cb=|objIndex|do
						objSetSpeed(objIndex, 3)
						objMove(objIndex, 0, 4)
						objMoveDiag(objIndex, 4)
						objMove(objIndex, 1, 2)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 4)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 4)
					end}
					objWaitFor(49)
					LeteBattle8_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMoveDiag(objIndex, 4)
						objMove(objIndex, 0, 3)
						objMoveDiag(objIndex, 11)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMove(objIndex, 3, 7)
						objMoveDiag(objIndex, 10)
						objMove(objIndex, 3, 2)
						objMoveDiag(objIndex, 2)
					end}
					objWaitFor(49)
					LeteBattle7()
					objScript{objIndex=49, cb=|objIndex|do
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMove(objIndex, 3, 1)
						objMoveDiag(objIndex, 2)
						objMove(objIndex, 3, 2)
						objMoveDiag(objIndex, 2)
						objMoveDiag(objIndex, 9)
						objMove(objIndex, 3, 4)
						objMoveDiag(objIndex, 10)
					end}
					objWaitFor(49)
					objScript{objIndex=49, cb=|objIndex|do
						objMoveDiag(objIndex, 11)
						objMove(objIndex, 0, 8)
						objMoveDiag(objIndex, 4)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 0)
						objMoveDiag(objIndex, 5)
						objMove(objIndex, 1, 2)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 2)
					end}
					objWaitFor(49)
					LeteBattle7_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMoveDiag(objIndex, 5)
						objMoveDiag(objIndex, 0)
						objMove(objIndex, 1, 2)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 2)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 8)
						objMove(objIndex, 1, 4)
						objMoveDiag(objIndex, 1)
						objMove(objIndex, 1, 1)
						objMoveDiag(objIndex, 0)
						objMove(objIndex, 0, 8)
					end}
					objWaitFor(49)
					LeteBattle7_5050()
					objScript{objIndex=49, cb=|objIndex|do
						objMove(objIndex, 0, 7)
					end}
					objWaitFor(49)
					setMap{mapIndex=114, dir=0, pos={0x0d, 0x24}, useStartEvent=true}
					if not eventFlagGet(374) then return _0b04b7() end
					return LeteRiverLoop()
				end
			)
		end,
		assert(Return)
	)
end

return map
