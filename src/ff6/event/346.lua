local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map346_ ----------------
-- Thamasa: Inn

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfbd = commonEvents!._0acfbd
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local InnNoDream = commonEvents!.InnNoDream
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local Return = commonEvents!.Return
local DogBark = commonEvents!.DogBark
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local thamasaEvents = require 'ff6.event.thamasa'
local SetNightPal = thamasaEvents!.SetNightPal

map.start = require 'ff6.event.thamasa'!.Start

local _0bd7ac=||do
	takeGP(1)
	if eventFlagGet(446) then return NotEnoughGP() end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 2)
	end}
	if eventFlagGet(144) then return InnNoDream() end
	if eventFlagGet(141) then
		--_0bdcc7
		eventFlagSet(1287, true)
		SetPartyForCharFlag()
		partySetChars(1, 3, 0, 255)
		sortObjects()
		createObj(18)
		objSetVisible(18, true)
		PartySetNotSolid()
		objSetSolid(18, false)
		setScreenLocked(true)
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 4)
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=3, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 11)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 3)
			objMove(objIndex, 0, 2)
		end}
		fadeOut()
		waitForFade()
		sleep(4/4)
		_0acfbd()
		playSong(184)
		waitForSPC(3)
		playSong(0)
		charSetParty(3, 0)
		sortObjects()
		createObj(17)
		objSetVisible(17, true)
		SetNightPal()
		fadeIn()
		sleep(5/4)
		playSound(44)
		sleep(5/4)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 2)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 13, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 12, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 13, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 12, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 13, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 12, false)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			changeLayerPriority(2)
			objDisableAnimation(objIndex)
			objAction(objIndex, 31, false)
			sleep(1/15)
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 1)
			objAction(objIndex, 40, false)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			objEnableAnimation(objIndex)
		end}
		sleep(3/4)
		playSound(199)
		sleep(1/2)
		objWaitFor(1)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			changeLayerPriority(0)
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
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			repeat
				objAction(objIndex, 23, false)
				sleep(1/15)
				objSetDir(objIndex, 0)
				sleep(1/15)
			until false
		end}
		dialog"[STRAGO]: This is awful!\n[RELM]…she's…"
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 1)
		end}
		sleep(3/4)
		objScript{objIndex=17, cb=|objIndex|do
			repeat
				objAction(objIndex, 22, false)
				sleep(1/15)
				objSetDir(objIndex, 2)
				sleep(1/15)
			until false
		end}
		dialog"[TERRA]: [RELM]'s in danger?\n[STRAGO]: Yes![CLEAR]She was at a neighbor's house when a fire broke out. I won't be able to stand it if something happens to her!"
		sleep(1/4)
		objScript{objIndex=17, cb=|objIndex|do
			repeat
				objAction(objIndex, 23, false)
				sleep(1/15)
				objSetDir(objIndex, 0)
				sleep(1/15)
			until false
		end}
		dialog"[STRAGO]: Please!\nWon't you help?!"
		sleep(1/2)
		objScript{objIndex=17, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 5)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			sleep(3/15)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 5)
		end}
		objScript{objIndex=18, cb=|objIndex|do
			sleep(4/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 7)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 3)
			sleep(2/15)
			objSetDir(objIndex, 3)
			objMove(objIndex, 3, 3)
			objMove(objIndex, 0, 2)
			objSetDir(objIndex, 3)
		end}
		dialog("[LOCKE]: [SHADOW]!", {bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(10/4)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 4)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		playSound(44)
		sleep(2)
		eventFlagSet(400, true)
		eventFlagSet(142, true)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objAction(objIndex, 32, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
		end}
		dialog("[SHADOW]: Interceptor…\n[PAUSE]Where are you?!", {bottomOfScreen=true})
		sleep(1)
		fadeOut(8)
		waitForFade()
		objSetVisible(3, false)
		deleteObj(3)
		sortObjects()
		eventFlagSet(755, false)
		setScreenLocked(false)
		PartySetSolid()
		objSetSolid(18, true)
		eventFlagSet(1304, false)
		eventFlagSet(1287, false)
		eventFlagSet(1288, true)
		eventFlagSet(1379, false)
		eventFlagSet(1289, true)
		setMap{mapIndex=343, dir=2, pos={0x0c, 0x15}, noFadeIn=true, useStartEvent=true, async=true}
		objSetVisible(17, false)
		sortObjects()
		fadeIn(8)
		setUserControl(true)
		return
	end
	InnNormal()
	setMap{mapIndex=346, zUpper=true, dir=2, pos={0x0d, 0x10}, noFadeIn=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 14)
		objSetDir(objIndex, 2)
	end}
	InnFadeIn()
end

map.npc[2] = DogBark

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x0c, 0x15}, useStartEvent=true}
	elseif eventFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x0c, 0x15}, useStartEvent=true}
	elseif eventFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x0c, 0x15}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if not eventFlagGet(141) or not eventFlagGet(125) then
		dialog("You're strangers…[CLEAR]1500 GP if you wanna stay.\n[PROMPT] (Well, okay.)\n[PROMPT] (No way!)", {bottomOfScreen=true})
		return callForDialogResult(
			||do
				takeGP(1500)
				if eventFlagGet(446) then return NotEnoughGP() end
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMove(objIndex, 3, 3)
					objMove(objIndex, 0, 2)
					objMove(objIndex, 3, 5)
					objMove(objIndex, 2, 1)
					objMove(objIndex, 3, 3)
					objSetDir(objIndex, 2)
				end}
				InnNormal()
				setMap{mapIndex=346, zUpper=true, dir=2, pos={0x0d, 0x10}, noFadeIn=true, async=true}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetPos(objIndex, 15, 14)
					objSetDir(objIndex, 2)
				end}
				InnFadeIn()
			end,
			assert(Return)
		)
	elseif eventFlagGet(144) then
		dialog("1 GP per night.\nWhy not relax for a spell?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
		return callForDialogResult(assert(_0bd7ac), assert(Return))
	elseif eventFlagGet(142) then
		dialog("FIRE!!", {bottomOfScreen=true})
	else
		dialog("1 GP per night.\nWhy not relax for a spell?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
		return callForDialogResult(assert(_0bd7ac), assert(Return))
	end
end

map.npc[1]=||do
	dialog"[STRAGO]: What a beautiful day."
end

return map
