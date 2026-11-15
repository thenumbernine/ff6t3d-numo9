local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map123_ ----------------
-- Doma Castle: Interior

local commonEvents = require 'ff6.event.common'
local _0b6a09 = commonEvents!._0b6a09
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfbd = commonEvents!._0acfbd
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local _0ac7fe = commonEvents!._0ac7fe
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty

-- used by map.touch[2] only
local _0b8294=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 4)
		objSetDir(objIndex, 2)
	end}
	InnNormal()
	setMap{mapIndex=123, zUpper=true, dir=2, pos={0x08, 0x08}, noFadeIn=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 6)
		objSetDir(objIndex, 2)
	end}
	InnFadeIn()
end -- return

map.touch[2]=||do
	if not eventFlagGet(432) or eventFlagGet(496) or not eventFlagGet(50) then return end
	eventFlagSet(496, true)
	dialog"Need a rest?\n[PROMPT](Yes)\n[PROMPT](No)"
	return callForDialogResult(
		||do
			setCharSwitchFlags(0xde)
			sortObjects()

			if eventFlagGet(218) or not eventFlagGet(164) or not eventFlagGet(418) then
				return _0b8294()
			end

			CountParty()

			if not eventFlagGet(419) then
				return _0b8294()
			end

			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 1, 4)
				objMove(objIndex, 0, 4)
				objSetDir(objIndex, 2)
			end}
			SetPartyForCharFlag()
			partySetChars(2, 255, 255, 255)
			sortObjects()
			PartySetNotSolid()
			setScreenLocked(true)
			objScript{objIndex=2, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 8)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 11)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 7)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 1, 1)
			end}
			sleep(1)
			fadeOut()
			waitForFade()
			charSetParty(2, 0)
			deleteObj(2)
			eventFlagSet(1315, true)
			createObj(19)
			sortObjects()
			objSetVisible(19, true)
			sleep(4/4)
			_0acfbd()
			playSong(184)
			waitForSPC(3)
			fadeIn()
			sleep(2)
			objScript{objIndex=49, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objMoveDiag(objIndex, 7)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMoveDiag(objIndex, 11)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMoveDiag(objIndex, 8)
			end}
			sleep(1)
			PartySetSolid()
			objSetSolid(2, true)
			PartyHideAllExceptLeaderAndGiveUserControl()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			sleep(1)
			for i=1,3 do _0ac7fe() end
			sleep(5/4)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
				sleep(2/15)
				objAction(objIndex, 34, false)
			end}
			sleep(1)
			for i=1,2 do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 13, false)
				sleep(1/15)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 12, false)
				sleep(1/15)
			end}
			end--for
			fadeOutSong(6)
			sleep(2)
			playSong(43)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
				sleep(4/15)
				objSetDir(objIndex, 1)
				sleep(4/15)
				objSetDir(objIndex, 0)
				sleep(4/15)
				objSetDir(objIndex, 2)
			end}
			sleep(3/4)
			eventFlagSet(1527, true)
			createObj(20)
			sortObjects()
			objSetVisible(20, true)
			objScript{objIndex=49, cb=|objIndex|do
				sleep(5/15)
				objDisableAnimation(objIndex)
				objAction(objIndex, 10, false)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			for i=1,5 do
			playSound(106)
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objJump(objIndex)
				objMove(objIndex, 0, 1)
			end}
			end--for
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=20, cb=|objIndex|do
				repeat
					objJump(objIndex)
					sleep(2/15)
				until false
			end}
			createObj(21)
			sortObjects()
			objSetVisible(21, true)
			for i=1,4 do
			playSound(106)
			objScript{objIndex=21, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objJump(objIndex)
				objMove(objIndex, 0, 1)
			end}
			end--for
			objScript{objIndex=21, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=21, cb=|objIndex|do
				repeat
					objJump(objIndex)
					sleep(2/15)
				until false
			end}
			createObj(22)
			sortObjects()
			objSetVisible(22, true)
			for i=1,3 do
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objJump(objIndex)
				objMove(objIndex, 0, 1)
			end}
			end--for
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=22, cb=|objIndex|do
				repeat
					objJump(objIndex)
					sleep(2/15)
				until false
			end}
			sleep(5/4)
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(2/15)
			end}
			objScript{objIndex=21, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(2/15)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(4/15)
			end}
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			dialog"I'm Curley!"
			objScript{objIndex=21, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			dialog"I'm Larry."
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			dialog"I'm Moe!"
			sleep(5/4)
			objScript{objIndex=20, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objJumpHigh(objIndex)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=21, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objJumpHigh(objIndex)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objJumpHigh(objIndex)
				objMove(objIndex, 3, 1)
			end}
			dialog"We're the 3 Dream Stooges!"
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			dialog"This man's soul is ours!"
			objScript{objIndex=20, cb=|objIndex|do
				objJump(objIndex)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=21, block=true, cb=|objIndex|do
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			dialog"This man's soul is ours!"
			objScript{objIndex=21, cb=|objIndex|do
				objJump(objIndex)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			dialog"This man's soul is ours!"
			objScript{objIndex=22, cb=|objIndex|do
				objJump(objIndex)
				objMove(objIndex, 3, 1)
			end}
			sleep(3/4)
			objSetSolid(20, false)
			objSetSolid(21, false)
			objSetSolid(22, false)
			objScript{objIndex=20, cb=|objIndex|do
				objJumpHigh(objIndex)
				objMove(objIndex, 1, 2)
				objEnableAnimation(objIndex)
				objSetVisible(objIndex, false)
			end}
			dialog"Today we dine well!!!"
			objWaitFor(20)
			objScript{objIndex=21, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objEnableAnimation(objIndex)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objJumpHigh(objIndex)
				objMove(objIndex, 1, 2)
				objEnableAnimation(objIndex)
				objSetVisible(objIndex, false)
			end}
			dialog"Today we dine well!!!"
			objWaitFor(21)
			objScript{objIndex=22, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objEnableAnimation(objIndex)
				objMove(objIndex, 0, 2)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objJumpHigh(objIndex)
				objMove(objIndex, 1, 2)
				objEnableAnimation(objIndex)
				objSetVisible(objIndex, false)
			end}
			dialog"Today we dine well!!!"
			objWaitFor(22)
			sleep(1/2)
			dialog"“WAIT!!!”"
			objSetSolid(49, false)
			pixelateScreen(1)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objDisableAnimation(objIndex)
				objJumpHigh(objIndex)
				objMove(objIndex, 3, 2)
				objEnableAnimation(objIndex)
			end}
			fadeOutSong(32)
			fadeOut(2)
			waitForFade()
			eventFlagSet(1527, false)
			setScreenLocked(false)
			objSetSolid(49, true)

			--_0b84ff
			setCharSwitchFlags(0xe2)
			if eventFlagGet(416) then
				--_0b859f
				charSetParty(0, 0)
				deleteObj(0)
				eventFlagSet(1316, true)
			elseif eventFlagGet(417) then
				--_0b85a7
				charSetParty(1, 0)
				deleteObj(1)
				eventFlagSet(1317, true)
			elseif eventFlagGet(419) then
				--_0b85af
				charSetParty(3, 0)
				deleteObj(3)
				eventFlagSet(1318, true)
			elseif eventFlagGet(420) then
				--_0b85b7
				charSetParty(4, 0)
				deleteObj(4)
				eventFlagSet(1319, true)
			elseif eventFlagGet(421) then
				--_0b85bf
				charSetParty(5, 0)
				deleteObj(5)
				eventFlagSet(1320, true)
			elseif eventFlagGet(422) then
				--_0b85c7
				charSetParty(6, 0)
				deleteObj(6)
				eventFlagSet(1321, true)
			elseif eventFlagGet(423) then
				--_0b85cf
				charSetParty(7, 0)
				deleteObj(7)
				eventFlagSet(1322, true)
			elseif eventFlagGet(424) then
				--_0b85d7
				charSetParty(8, 0)
				deleteObj(8)
				eventFlagSet(1323, true)
			elseif eventFlagGet(425) then
				--_0b85df
				charSetParty(9, 0)
				deleteObj(9)
				eventFlagSet(1324, true)
			elseif eventFlagGet(426) then
				--_0b85e7
				charSetParty(10, 0)
				deleteObj(10)
				eventFlagSet(1325, true)
			elseif eventFlagGet(427) then
				--_0b85ef
				charSetParty(11, 0)
				deleteObj(11)
				eventFlagSet(1326, true)
			elseif eventFlagGet(428) then
				--_0b85f7
				charSetParty(12, 0)
				deleteObj(12)
				eventFlagSet(1327, true)
			elseif eventFlagGet(429) then
				--_0b85ff
				charSetParty(13, 0)
				deleteObj(13)
				eventFlagSet(1328, true)
			end

			--_0b854f
			setCharSwitchFlags(0xe2)
			if eventFlagGet(416) then
				--_0b8607
				charSetParty(0, 0)
				deleteObj(0)
				eventFlagSet(1329, true)
			elseif eventFlagGet(417) then
				--_0b860f
				charSetParty(1, 0)
				deleteObj(1)
				eventFlagSet(1330, true)
			elseif eventFlagGet(419) then
				--_0b8617
				charSetParty(3, 0)
				deleteObj(3)
				eventFlagSet(1331, true)
			elseif eventFlagGet(420) then
				--_0b861f
				charSetParty(4, 0)
				deleteObj(4)
				eventFlagSet(1332, true)
			elseif eventFlagGet(421) then
				--_0b8627
				charSetParty(5, 0)
				deleteObj(5)
				eventFlagSet(1333, true)
			elseif eventFlagGet(422) then
				--_0b862f
				charSetParty(6, 0)
				deleteObj(6)
				eventFlagSet(1334, true)
			elseif eventFlagGet(423) then
				--_0b8637
				charSetParty(7, 0)
				deleteObj(7)
				eventFlagSet(1335, true)
			elseif eventFlagGet(424) then
				--_0b863f
				charSetParty(8, 0)
				deleteObj(8)
				eventFlagSet(1336, true)
			elseif eventFlagGet(425) then
				--_0b8647
				charSetParty(9, 0)
				deleteObj(9)
				eventFlagSet(1337, true)
			elseif eventFlagGet(426) then
				--_0b864f
				charSetParty(10, 0)
				deleteObj(10)
				eventFlagSet(1338, true)
			elseif eventFlagGet(427) then
				--_0b8657
				charSetParty(11, 0)
				deleteObj(11)
				eventFlagSet(1339, true)
			elseif eventFlagGet(428) then
				--_0b865f
				charSetParty(12, 0)
				deleteObj(12)
				eventFlagSet(1340, true)
			elseif eventFlagGet(429) then
				--_0b8667
				charSetParty(13, 0)
				deleteObj(13)
				eventFlagSet(1341, true)
			end

			updateParty()
			setMap{mapIndex=317, dir=2, pos={0x14, 0x36}, noFadeIn=true, useStartEvent=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 40, false)
			end}
			fadeIn(4)
			waitForFade()
			_0b6a09()
		end,
		assert(Return)
	)
end

map.npc[8]=||do
	playSound(141)
	giveEsper(68)
	objSetVisible(23, false)
	objSetVisible(24, false)
	deleteObj(23)
	deleteObj(24)
	eventFlagSet(1353, false)
	sortObjects()
	dialog("\n[TAB 5]Received the Magicite\n[TAB 14]“Alexandr.”[END]M", {bottomOfScreen=true})
end

local map120_npc12 = require 'ff6.event.120'.npc![12]

map.npc[9] = map120_npc12
map.npc[10] = map120_npc12

map.start=||do
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 40, true)
	end}
end

map.touch[3]=||do
	if not eventFlagGet(50) then return end
	setMap{mapIndex=285, dir=2, pos={0x1c, 0x0e}, useStartEvent=true}
end
map.touch[4]=||do
	if not eventFlagGet(50) then return end
	setMap{mapIndex=285, dir=2, pos={0x25, 0x0d}, useStartEvent=true}
end
map.touch[5]=||do
	if not eventFlagGet(50) then return end
	setMap{mapIndex=285, dir=2, pos={0x1c, 0x21}, useStartEvent=true}
end

map.touch[0]=||do
	if eventFlagGet(49) then return end
	eventFlagSet(1292, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 3, 26)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 6)
	end}
	dialog("DOMA SENTRY: To the King, on the double!", {bottomOfScreen=true})
	dialog("[CYAN]: Right!\nThe King's room is near!", {bottomOfScreen=true})
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
		objSetDir(objIndex, 0)
	end}
	setMapLayer{layer=1, x=9, y=34, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	playSound(44)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
	end}
	setMap{mapIndex=123, dir=3, pos={0x19, 0x11}}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objAction(objIndex, 31, false)
	end}
	sleep(3/4)
	setScreenLocked(true)
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
		sleep(2/15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	objWaitFor(2)
	dialog"[CYAN]: Your Highness!\nFear not!\nKING DOMA: Who's there?"
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objAction(objIndex, 34, false)
		sleep(6/15)
		objAction(objIndex, 9, false)
	end}
	dialog"[CYAN]: [CYAN], Excellency.[CLEAR]KING DOMA: Indeed!\nMy sight is going fast…\nCan't see a thing…[CLEAR][CYAN]: Excellency!\nHang on!\nKING DOMA: [CYAN]…[CLEAR]You have defended the realm since my father's days…hack, cough…\nThank you…[CLEAR]It's over…\nOur kingdom is through."
	objWaitFor(2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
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
		objAction(objIndex, 9, false)
	end}
	dialog"[CYAN]: Not yet, Highness!\nKING DOMA: I fear for your family. [PAUSE]Uhh…chest is on f…fire…[CLEAR][CYAN]: Save your strength!\nDon't talk!\nKING DOMA: Go…run to your family…hack… [PAUSE]gasp… [PAUSE]……[CLEAR][CYAN]: Highness!!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 25, 17)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(10/15)
		objAction(objIndex, 34, false)
	end}
	sleep(2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 4)
		sleep(4/15)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	dialog"DOMA SENTRY: Sir [CYAN]!"
	sleep(1)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
		sleep(2/15)
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(11/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(13/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog"[CYAN]: There have to be some survivors in the castle!\nDOMA SENTRY: Let's split up…"
	fadeOutSong(8)
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objSetPos(objIndex, 40, 9)
	end}
	sleep(3/4)
	eventFlagSet(460, false)
	eventFlagSet(49, true)
	playSong(12)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	setScreenLocked(false)
	setUserControl(true)
end
map.npc[1]=||do
	dialog"[CYAN]: Highness…"
end

map.npc[0]=||do
	dialog("DOMA SENTRY: Sir [CYAN]!", {bottomOfScreen=true})
	objScript{objIndex=16, cb=|objIndex|do
		sleep(10/15)
		objAction(objIndex, 34, false)
	end}
	dialog("DOMA SENTRY: We're through.", {bottomOfScreen=true})
	objWaitFor(16)
end
map.touch[1]=||do
	if eventFlagGet(125) then return end
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	sleep(16/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		sleep(3/15)
		objMove(objIndex, 2, 1)
		sleep(3/15)
		objAction(objIndex, 32, false)
		sleep(10/15)
	end}
	dialog"[CYAN]: Here, too…"
	sleep(3/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
end

return map
