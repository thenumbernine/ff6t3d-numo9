local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map114_ ----------------
-- Lete River: Caves

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SavePoint = commonEvents!.SavePoint

local ChooseAScenarioKupo = require 'ff6.event.story-3-fork'!.ChooseAScenarioKupo

local leteRiverEvents = require 'ff6.event.lete-river'
local LeteBattle7_5050 = leteRiverEvents!.LeteBattle7_5050
local LeteBattle8_5050 = leteRiverEvents!.LeteBattle8_5050
local LeteRiverLoop = leteRiverEvents!.LeteRiverLoop
local ClearVehicle = leteRiverEvents!.ClearVehicle
local SetVehicleRaft = leteRiverEvents!.SetVehicleRaft

map.touch[0] = SavePoint
map.touch[1] = SavePoint

map.start=||do
	playSong(0)
	spcInterrupt(0x961e10)
	changeMapPalette(15, 11)
end

map.touch[2]=||do
	if not eventFlagGet(434) then return end
	PartySetNotSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		changeLayerPriority(0)
	end}
	deleteObj(16)
	sortObjects()
	objSetVisible(16, false)
	SetVehicleRaft()
	playSound(206)
	shakeScreen(129)
	PartySetSolid()
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 49, false)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 2)
	end}
	objWaitFor(49)
	setMap{mapIndex=113, dir=1, pos={0x44, 0x38}, useStartEvent=true}
	if eventFlagGet(374) then return end
	return LeteRiverLoop()
end

map.touch[3]=||do
	if not eventFlagGet(434) then return end
	PartySetNotSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 3)
		changeLayerPriority(0)
	end}
	deleteObj(17)
	sortObjects()
	objSetVisible(17, false)
	SetVehicleRaft()
	playSound(206)
	shakeScreen(129)
	PartySetSolid()
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 49, false)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 5)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 4)
		objSetSpeed(objIndex, 3)
	end}
	objWaitFor(49)
	setMap{mapIndex=113, dir=0, pos={0x49, 0x18}, useStartEvent=true}
	if eventFlagGet(374) then return end

	--_0b0869
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	objWaitFor(49)
	LeteBattle8_5050()
	objScript{objIndex=49, cb=|objIndex|do
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 5)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 8)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objWaitFor(49)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 7)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	playSound(206)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 6)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 5)
	end}
	objWaitFor(49)
	LeteBattle7_5050()
	objScript{objIndex=49, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 1)
	end}
	objWaitFor(49)
	if eventFlagGet(374) then return end

	--_0b08db
	while eventFlagGet(599) do
		--_0b08c2
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 6)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
		end}
		ClearVehicle()
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		setMap{mapIndex=0, dir=1, pos={0xa1, 0x24}}
		endScript()
	end

	eventFlagSet(1577, true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	dialog"What? WHAT IS IT?"
	eventBattle{eventBattleOptionsIndex=103, background=13}
	PostBattle()
	deleteObj(16)
	objSetVisible(16, false)
	objSetVehicle(5, 0, false)
	objSetVisible(5, false)
	updateParty()
	charSetParty(5, 0)
	deleteObj(5)
	sortObjects()
	objSetVisible(49, true)
	createObj(5)
	objSetVisible(5, true)
	sortObjects()
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 119, 28)
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
	end}
	fadeIn(8)
	eventFlagSet(26, true)
	dialog"[SABIN]!!!"
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
		objEnableAnimation(objIndex)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
	end}
	fadeOut()
	waitForFade()
	deleteObj(5)
	sortObjects()
	objSetVehicle(0, 0, false)
	objSetVehicle(4, 0, false)
	objSetVehicle(14, 0, false)
	return ChooseAScenarioKupo()
end

return map
