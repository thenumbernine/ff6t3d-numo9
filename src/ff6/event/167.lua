local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map167_ ----------------
-- Crescent Mountain: Interior

local commonEvents = require 'ff6.event.common'
local _0b6a22 = commonEvents!._0b6a22
local _0b6a37 = commonEvents!._0b6a37
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local _0a8ae3 = require 'ff6.event.crescent-mountain'!._0a8ae3

map.start=||do
	spcInterrupt(0x801e10)
end
map.touch[5]=||do
	spcInterrupt(0xff0881)
end

map.touch[0]=||do
	if eventFlagGet(65) then return end
	if eventFlagGet(388) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(427) then return end
	SetPartyForCharFlag()
	partySetChars(5, 2, 11, 255)
	sortObjects()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(2/15)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(3/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		sleep(5/15)
		objMove(objIndex, 3, 1)
		sleep(5/15)
		objAction(objIndex, 9, true)
		objMoveDiag(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	eventFlagSet(1527, true)
	createObj(16)
	sortObjects()
	createObj(17)
	sortObjects()
	sleep(1/4)
	objSetVisible(16, true)
	sortObjects()
	objSetVisible(17, true)
	sleep(1/4)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sleep(1/4)
	objSetVisible(16, true)
	objSetVisible(17, true)
	sleep(1/4)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sleep(5/4)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=11, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		sleep(3/15)
		objMove(objIndex, 1, 1)
		sleep(3/15)
		objMove(objIndex, 1, 1)
		sleep(3/15)
		objMove(objIndex, 2, 1)
		sleep(3/15)
		objAction(objIndex, 9, false)
		sleep(1/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objAction(objIndex, 32, false)
	end}
	sleep(3/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	createObj(18)
	sortObjects()
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 12, 21)
	end}
	objSetVisible(18, true)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetVisible(objIndex, false)
	end}
	sleep(3/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("[SABIN]: [CYAN]!\nThe shiny thing [GAU] spoke of is in here.", {bottomOfScreen=true})
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	objWaitFor(11)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("[CYAN]: Uh, Sir [GAU],\nwhere exactly is it?", {bottomOfScreen=true})
	sleep(5/4)
	objScript{objIndex=11, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	dialog("[GAU]: [GAU]…forget!!", {bottomOfScreen=true})
	objScript{objIndex=11, cb=|objIndex|do
		repeat
			objAction(objIndex, 25, false)
			sleep(2/15)
			objAction(objIndex, 26, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 11, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 11, true)
	end}
	sleep(5/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("[SABIN]: Shall we look around?\n[CYAN]: Indeed!", {bottomOfScreen=true})
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	PartySetNotSolid()
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	eventFlagSet(388, true)
	eventFlagSet(1527, false)
end

map.touch[1]=||do
	if eventFlagGet(65) then return end
	if eventFlagGet(389) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(427) then return end
	SetPartyForCharFlag()
	partySetChars(5, 2, 11, 255)
	sortObjects()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 34, true)
		sleep(3/15)
		objAction(objIndex, 9, true)
	end}
	sleep(6/4)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 3, 1)
	end}
	sleep(3/4)
	for i=1,2 do
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 25, false)
			sleep(2/15)
			objAction(objIndex, 26, false)
			sleep(2/15)
		end}
	end
	sleep(1/4)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("[SABIN]: Not over here.", {bottomOfScreen=true})
	PartySetNotSolid()
	sleep(1/2)
	objScript{objIndex=2, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	eventFlagSet(389, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
end

map.touch[2]=||do
	if eventFlagGet(65) then return end
	if eventFlagGet(390) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(427) then return end
	SetPartyForCharFlag()
	partySetChars(5, 2, 11, 255)
	sortObjects()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 9, false)
	end}
	sleep(3/4)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objEnableAnimation(objIndex)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 15, true)
	end}
	sleep(1/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 6, false)
	end}
	sleep(3/4)
	objScript{objIndex=11, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	dialog"[SABIN]: Tonic…"
	giveItem(232)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[CYAN]: T…this is Sir [GAU]'s treasure?!"
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(3/4)
	objScript{objIndex=11, block=true, cb=|objIndex|do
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
	sleep(1/2)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	for i=1,2 do
		objScript{objIndex=2, cb=|objIndex|do
			objAction(objIndex, 25, true)
			sleep(3/15)
			objAction(objIndex, 26, true)
			sleep(3/15)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 25, false)
			sleep(3/15)
			objAction(objIndex, 26, false)
			sleep(3/15)
		end}
	end
	sleep(1/2)
	PartySetNotSolid()
	sleep(1/2)
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	eventFlagSet(390, true)
	setUserControl(true)
end

map.touch[3]=||do
	if eventFlagGet(65) then return end
	if eventFlagGet(379) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(427) then return end
	SetPartyForCharFlag()
	partySetChars(5, 2, 11, 255)
	sortObjects()
	setScreenLocked(true)
	PartySetNotSolid()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 4)
		sleep(3/15)
		objAction(objIndex, 34, false)
		sleep(8/15)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		sleep(5/15)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		repeat
			objAction(objIndex, 15, true)
			sleep(3/15)
			objSetDir(objIndex, 1)
			sleep(2/15)
		until false
	end}
	sleep(6/4)
	dialog("[SABIN]: Hey, [GAU].\nWhat's wrong?", {async=true,bottomOfScreen=true})
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	waitForDialogWindow()
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objAction(objIndex, 15, false)
	end}
	dialog("[GAU]: GAU!!", {bottomOfScreen=true})
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	playSound(186)
	sleep(5/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 13, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 12, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 13, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 12, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 13, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 12, false)
	end}
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("[SABIN]: G'uh! My pouch! There was 500 GP in it…!", {bottomOfScreen=true})
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	sleep(1/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	dialog"[SABIN]: [GAU]…YOU!"
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	takeGP(500)
	if eventFlagGet(446) then
		--_0bc5b2
		objScript{objIndex=5, cb=|objIndex|do
			sleep(5/15)
			objSetDir(objIndex, 1)
		end}
		dialog"[CYAN]: Sir [SABIN]…\nRecall that you had me hold onto your pouch. [PAUSE]Here."
		objScript{objIndex=5, block=true, cb=|objIndex|do
			sleep(8/15)
			objSetDir(objIndex, 0)
			sleep(8/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 25, false)
			sleep(2/15)
			objAction(objIndex, 26, false)
			sleep(2/15)
			objAction(objIndex, 25, false)
			sleep(2/15)
			objAction(objIndex, 26, false)
			sleep(2/15)
		end}
		sleep(3/4)
		objScript{objIndex=5, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=11, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=2, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objWaitFor(5)
		objWaitFor(2)
		objWaitFor(11)
		PartySetSolid()
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		setScreenLocked(false)
		eventFlagSet(379, true)
		setUserControl(true)
	else
		dialog("[CYAN]: Oh, dear.\nSir [SABIN], let me handle this.", {bottomOfScreen=true})
		sleep(1/4)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(4/15)
			objSetDir(objIndex, 0)
			sleep(5/15)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			objSetSpeed(objIndex, 3)
			sleep(5/15)
		end}
		objScript{objIndex=5, cb=|objIndex|do
			repeat
				objAction(objIndex, 22, false)
				sleep(2/15)
				objSetDir(objIndex, 2)
				sleep(1/15)
			until false
		end}
		dialog"[SABIN]: Urggggh!"
		sleep(1/2)
		objScript{objIndex=5, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=11, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=2, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objWaitFor(5)
		objWaitFor(2)
		objWaitFor(11)
		PartySetSolid()
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		setScreenLocked(false)
		eventFlagSet(379, true)
		setUserControl(true)
	end
end
map.touch[4]=||do
	if eventFlagGet(65) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(427) then return end
	SetPartyForCharFlag()
	partySetChars(11, 5, 2, 255)
	sortObjects()
	PartySetNotSolid()
	objScript{objIndex=11, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(5)
	objWaitFor(2)
	objWaitFor(11)
	setScreenLocked(true)
	sleep(1/2)
	createObj(18)
	sortObjects()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 24, 17)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 12, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 12, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 12, false)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 1)
		objAction(objIndex, 9, true)
	end}
	eventFlagSet(1527, true)
	createObj(19)
	sortObjects()
	playSound(27)
	objSetVisible(19, true)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=11, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 23, false)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[CYAN]: Is this it?\n[PAUSE][GAU]'s “treasure”?"
	objScript{objIndex=11, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 34, true)
	end}
	sleep(1)
	objScript{objIndex=11, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 23, false)
			sleep(2/15)
		until false
	end}
	dialog"[GAU]: Treasure…yesss…\n[CYAN]: Looks like glass…\n[SABIN]: Looks like it just might fit…"
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(5/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objSetVisible(18, true)
	objScript{objIndex=18, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objWaitFor(18)
	sleep(3/4)
	objScript{objIndex=5, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, true)
			sleep(2/15)
			objSetDir(objIndex, 1)
			sleep(2/15)
		until false
	end}
	dialog"[SABIN]: Hummm…\nIs this of any use?"
	sleep(1/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	createObj(16)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 26, 17)
	end}
	sortObjects()
	_0b6a22()
	deleteObj(16)
	sortObjects()
	dialog"[SABIN]: Will this really let us breathe underwater?"
	eventFlagSet(443, false)
	eventFlagSet(65, true)
	eventFlagSet(388, false)
	eventFlagSet(389, false)
	eventFlagSet(390, false)
	eventFlagSet(379, false)
	eventFlagSet(380, false)
	eventFlagSet(1527, false)
	sleep(1)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog"[SABIN]: Let's go!"
	sleep(1/2)
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objWaitFor(5)
	objWaitFor(2)
	objWaitFor(11)
	objSetVisible(19, false)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	setMap{mapIndex=168, dir=2, pos={0x09, 0x0a}, async=true}
	map.touch[5]()
	sleep(1/2)
	SetPartyForCharFlag()
	setScreenLocked(true)
	PartySetNotSolid()
	objScript{objIndex=2, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 32, false)
	end}
	sleep(10/60)
	dialog"[CYAN]: Current's…fast.\n[SABIN]: No kidding.[CLEAR][SABIN]: But unless we hop in, we won't see our friends again…"
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		sleep(32/15)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(10/15)
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		sleep(5/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		sleep(5/15)
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
	end}
	sleep(1)
	objScript{objIndex=2, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		sleep(5/15)
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	sleep(2)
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
		sleep(8/15)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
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
		sleep(8/15)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	dialog"[SABIN]: Let's go!"
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 8)
	end}
	playSound(206)
	sleep(1/4)
	playSound(206)
	sleep(2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(3/15)
		objAction(objIndex, 32, false)
		sleep(9/15)
		objMove(objIndex, 3, 1)
		sleep(3/15)
		objAction(objIndex, 9, false)
		sleep(10/15)
		objMove(objIndex, 1, 2)
		sleep(3/15)
		objAction(objIndex, 9, true)
		sleep(10/15)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(3/15)
		objAction(objIndex, 32, false)
		sleep(10/15)
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 8)
	end}
	sleep(1/2)
	playSound(206)
	objScript{objIndex=11, cb=|objIndex|do
		objSetPos(objIndex, 1, 5)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetPos(objIndex, 1, 5)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 1, 5)
		objEnableAnimation(objIndex)
	end}
	setScreenLocked(false)
	_0b6a37()
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	sleep(1)
	if not eventFlagGet(295) then return _0a8ae3() end
end

return map
