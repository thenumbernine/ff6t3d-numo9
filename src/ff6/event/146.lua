local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map146_ ----------------
-- Phantom Train: Caboose Room and Engine Room

local commonEvents = require 'ff6.event.common'
local _0b6ac3 = commonEvents!._0b6ac3
local _0b6a4c = commonEvents!._0b6a4c
local _0b6a55 = commonEvents!._0b6a55
local _0b6a22 = commonEvents!._0b6a22
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local _0b6a4c = commonEvents!._0b6a4c

map.touch[10] = commonEvents!.SavePoint

local map151_npc0 = require 'ff6.event.151'.npc![0]

map.npc[0]=||do
	dialog"IMPRESARIO: I manage this train! What business have you here?[CLEAR]Hmmm…\n[PROMPT](Tell us about the train.)\n[PROMPT](How do we stop it?)\n[PROMPT](Leave us in peace.)"
	return callForDialogResult(
		||do
			dialog"IMPRESARIO: This train ferries\nthe dear departed to the\n“other side.” There they can take their eternal rest."
		end,
		map151_npc0,
		assert(Return)
	)
end

map.touch[0]=||do
	if not eventFlagGet(432) then return end
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
	dialog"[CYAN]: Be these time schedules?\n[SABIN]: Hmmm…\nThey're all blank!"
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"IMPRESARIO: The Phantom Train\nguides “the departed ones” to\nthe spirit world. They have no need of schedules!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.touch[1]=||do
	if not eventFlagGet(432) or eventFlagGet(496) then return end
	eventFlagSet(496, true)
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(5, 2, 255, 255)
	sortObjects()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	dialog"[SABIN]: What's this?\nLet me just give it a…"
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 27, false)
	end}
	dialog"[CYAN]: Sir [SABIN]!\nMaybe we shouldn't fumble with that!"
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(1/15)
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(1/15)
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
	end}
	objWaitFor(5)
	playSound(150)
	setMapLayer{layer=1, x=25, y=5, w=1, h=1, data={46}, refresh=true}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[SABIN]: Gave it my best shot."
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objEnableAnimation(objIndex)
	end}
	dialog"[CYAN]: How can you…!?"
	dialog("[CYAN]: How could you…", {async=true})
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objAction(objIndex, 27, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	playSound(150)
	setMapLayer{layer=1, x=25, y=5, w=1, h=1, data={61}, refresh=true}
	waitForDialogWindow()
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(3/15)
			objAction(objIndex, 28, false)
			sleep(3/15)
		until false
	end}
	dialog"[SABIN]: [CYAN]…\nYou're not…scared, are you!?"
	objScript{objIndex=5, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[CYAN]: How dare you?![CLEAR]Just because I respect other beings' property doesn't mean I'm not mechanically minded!"
	objWaitFor(2)
	sleep(3/4)
	dialog"[SABIN]: [CYAN]…\nYou're a total klutz when it comes to machines."
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog"[CYAN]: SILENCE…!\nH…how could you tell?"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(5/15)
		objAction(objIndex, 33, false)
		sleep(8/15)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(4/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(4/15)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
end

map.touch[3]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0b6ac3()
	if eventFlagGet(388) then
		--_0bb967
		setMapLayer{layer=1, x=7, y=5, w=1, h=1, data={61}, refresh=true}
		eventFlagSet(388, false)
		setUserControl(true)
		sleep(1/2)
		return
	end
	setMapLayer{layer=1, x=7, y=5, w=1, h=1, data={46}, refresh=true}
	eventFlagSet(388, true)
	setUserControl(true)
	sleep(1/2)
end

map.touch[4]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0b6ac3()
	if eventFlagGet(389) then
		--_0bb98f
		setMapLayer{layer=1, x=8, y=5, w=1, h=1, data={61}, refresh=true}
		eventFlagSet(389, false)
		setUserControl(true)
		sleep(1/2)
		return
	end
	setMapLayer{layer=1, x=8, y=5, w=1, h=1, data={46}, refresh=true}
	eventFlagSet(389, true)
	setUserControl(true)
	sleep(1/2)
end

map.touch[5]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0b6ac3()
	if eventFlagGet(390) then
		--_0bb9b7
		setMapLayer{layer=1, x=9, y=5, w=1, h=1, data={61}, refresh=true}
		eventFlagSet(390, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=9, y=5, w=1, h=1, data={46}, refresh=true}
		eventFlagSet(390, true)
		setUserControl(true)
		sleep(1/2)
	end
end

map.touch[6]=map.touch[7]:=map.touch[8]:=||do
	if eventFlagGet(164) or not eventFlagGet(436) or not eventFlagGet(435) then return end
	dialog"Something's written here![CLEAR]What? What? [PAUSE][CLEAR]To stop the train, shut the first and third pressure valves, and operate the switch outside, near the smoke stack."
end

map.touch[9] = require 'ff6.event.141'.touch![0]

map.start=||do
	--_0bb90e
	if not eventFlagGet(388) then
		--_0bb91b
		setMapLayer{layer=1, x=7, y=5, w=1, h=1, data={61}, refresh=true}
	else
		setMapLayer{layer=1, x=7, y=5, w=1, h=1, data={46}, refresh=true}
	end

	--_0bb922
	if not eventFlagGet(389) then
		--_0bb92f
		setMapLayer{layer=1, x=8, y=5, w=1, h=1, data={61}, refresh=true}
	else
		setMapLayer{layer=1, x=8, y=5, w=1, h=1, data={46}, refresh=true}
	end

	--_0bb936
	if not eventFlagGet(390) then
		--_0bb943
		setMapLayer{layer=1, x=9, y=5, w=1, h=1, data={61}, refresh=true}
	else
		setMapLayer{layer=1, x=9, y=5, w=1, h=1, data={46}, refresh=true}
	end

	if eventFlagGet(164) then
		return _0b6a55()
	end
end

map.touch[2]=||do
	if not eventFlagGet(164) then
		setMap{mapIndex=141, dir=2, pos={0x26, 0x09}}
		return
	end
	--_0b93bf
	eventFlagSet(388, false)
	eventFlagSet(389, false)
	eventFlagSet(390, false)
	pixelateScreen(5)
	fadeOut(5)
	waitForFade()
	setMap{mapIndex=320, dir=2, pos={0x06, 0x0a}, noFadeIn=true, useStartEvent=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 6, 4)
	end}
	objSetVehicle(49, 2, true)
	objStatusXor(49, 0x0008)
	objStatusXor(50, 0x0008)
	objStatusXor(51, 0x0008)
	sleep(2)
	pixelateScreen(8)
	fadeIn(4)
	waitForFade()
	sleep(2)
	for i=1,6 do
		playSound(152)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
	end
	sleep(1)
	playSound(152)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(6/15)
	end}
	playSound(152)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(6/15)
	end}
	playSound(152)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(6/15)
	end}
	playSound(152)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	eventFlagSet(1527, true)
	createObj(16)
	sortObjects()
	changeMapPalette(14, 6)
	_0b6a22()
	deleteObj(16)
	sortObjects()
	eventFlagSet(1527, false)
	setUserControl(true)
	setScreenLocked(false)
	sleep(3/4)
	eventFlagSet(1348, true)
	changeMapPalette(14, 4)
	createObj(17)
	_0b6a4c()
	sortObjects()
	objSetVisible(17, true)
	objSetSolid(17, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
		sleep(5/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, true)
		sleep(7/15)
		objMove(objIndex, 3, 2)
		objAction(objIndex, 34, false)
		sleep(8/15)
		objSetDir(objIndex, 0)
		sleep(5/15)
		objAction(objIndex, 31, false)
		sleep(7/15)
	end}
	createObj(18)
	createObj(19)
	createObj(20)
	sortObjects()
	objSetVisible(18, true)
	objSetVisible(19, true)
	objSetVisible(20, true)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		sleep(1/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 7)
	end}
	eventFlagSet(1348, false)
	objSetSolid(17, true)
	objSetSolid(18, true)
	objSetSolid(19, true)
	objSetSolid(20, true)
end

return map
