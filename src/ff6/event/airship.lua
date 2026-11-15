local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- blackjack / falcon common

local commonEvents = require 'ff6.event.common'
local _0af61a = commonEvents!._0af61a
local _0b0e1c = commonEvents!._0b0e1c
local _0acca4 = commonEvents!._0acca4
local RestorePartyHP = commonEvents!.RestorePartyHP
local _0acb9f = commonEvents!._0acb9f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty
local _0a5e01 = commonEvents!._0a5e01
local _0a5de7 = commonEvents!._0a5de7
local _0a5dcc = commonEvents!._0a5dcc
local _0ac8e1 = commonEvents!._0ac8e1
local _0ac7fe = commonEvents!._0ac7fe
local _0ac810 = commonEvents!._0ac810

local ImperialAirForce = require 'ff6.event.floating-continent'!.ImperialAirForce

-- call this when entering the airship on the ground?
-- seems like it always just goes to the floating continent cutscene in the WoR
-- seems like it is only for the Blackjack in the WoB
M.BlackjackGround=||do	-- worldScript
	--_0a0059

	if eventFlagGet(157)			-- Thamasa_Completed
	and not eventFlagGet(158)		-- FloatingIsland_CanAccess
	then
		-- only tested in map3_start to hide the party leader
		eventFlagSet(701, true)
		-- this seems to auto-run map3_touch1 aka "FloatingIslandCinematic", which does the jump onto floating island.
		-- should 158 be set?
		-- map3_touch1 sets it at the end (and skips this)
		-- but 301 daryls tomb clears it again (thus hitting this?)
		-- then maybe 157 needs to be cleared?
		-- maybe BlackjackGround just shouldn't be called except from WoB?
		setMap{mapIndex=3, zUpper=true, dir=0, pos={0x08, 0x09}, noFadeIn=true, useStartEvent=true}
	else
		-- enter from the bottom
		setMap{mapIndex=7, setParentMap=true, dir=0, pos={0x08, 0x23}}
	end
end

-- when to call this?
-- if I call then when you switch from flying the airship back to the deck
--   then it just no longer lets me use airship controls, and i can't get out the bottom cuz it's flying...
M.AirshipDeck=||do	-- worldScript
	--_0a0068

	eventFlagSet(582, true)	-- 582 = on airship deck?

	if eventFlagGet(164) then	-- inWoR
		--_0a0078
		--FalconDeck
		setMap{mapIndex=11, setParentMap=true, dir=3, pos={0x10, 0x08}, useStartEvent=true}
	else
		--BlackjackDeck
		setMap{mapIndex=6, setParentMap=true, dir=2, pos={0x10, 0x06}, useStartEvent=true}
	end
end

-- called below by AirshipLiftOffPrompt AirshipLiftOffPrompt, AirshipLiftOffPromptFloatingContinent
-- _0af58d
local AirshipLiftOff=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}

	eventFlagSet(582, false)	-- 582 = on airship deck?

	-- here we are setting to vehicle and ending script
	-- this is probably what actually sets us on the airship
	-- (I'm trying to find where to refresh the view)
	-- (Maybe I'll do it upon changemap)
	setMap{mapIndex=511, zUpper=true, dir=2, pos={0x00, 0x00}, vehicle=1}
	endScript()
end

-- _0af56e
local AirshipLiftOffPrompt=||do
	dialog("[PROMPT](Lift-off)\n[PROMPT](Not just yet)", {bottomOfScreen=true})
	return callForDialogResult(
		assert(AirshipLiftOff),
		assert(Return)
	)
end

-- this is used by map3, map6, map11
-- map3 is empty, map6 is the blackjack, map11 is the falcon
-- so this goes in blackjack/falcon,
-- and maybe all map3 does too?
--_0af579
M.AirshipLiftOffPromptFloatingContinent=||do
	if eventFlagGet(159) then		-- FloatingIsland_CannotAccess
		return AirshipLiftOffPrompt()
	end
	dialog("[PROMPT] (Find the Floating Continent)\n[PROMPT] (Lift-off)\n[PROMPT] (Not just yet)", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			dialog("[SETZER]: Quick!\nLet's jump onto that thing![CLEAR]Only 3 allowed in your party.\nThe others must stay on board.", {bottomOfScreen=true})
			_0acb9f()
			setUserControl(false)
			M.SetAirshipCharFlags()
			setMap{mapIndex=6, zUpper=true, dir=3, pos={0x0f, 0x06}, noFadeIn=true, async=true}
			updateParty()
			CountParty()
			if eventFlagGet(418) then		-- partyCount == 3
				return ImperialAirForce()
			end
			fadeIn()
			waitForFade()
			dialog("Only 3 allowed in your party.\nThe others must stay on board.", {bottomOfScreen=true})
		end,
		assert(AirshipLiftOff),
		assert(Return)
	)
end

-- only called by SetAirshipCharFlags (map3, map6, map7, map11)
--_0b4188
local ClearAllBlackjackCharFlags=||do
	for i=0,13 do
		eventFlagSet(eventFlagIndex.blackjackFlags+i, false)
	end
end


-- blackjack / falcon
-- called by map3, map6, map7, map11
M.SetAirshipCharFlags=||do
	if not eventFlagGet(112) then	-- Esperville_done
		return ClearAllBlackjackCharFlags()
	end

	if eventFlagGet(125)		-- Vector_AfterBanquet
	and not eventFlagGet(157)	-- Thamasa_Completed
	and not eventFlagGet(374)	-- Airship_IdlePartyVisible
	then
		return ClearAllBlackjackCharFlags()
	end

	ClearAllBlackjackCharFlags()
	setCharSwitchFlags(0xde)
	if not eventFlagGet(416) then eventFlagSet(1143, true) end
	if not eventFlagGet(417) then eventFlagSet(1144, true) end
	if not eventFlagGet(418) then eventFlagSet(1145, true) end
	if not eventFlagGet(419) then eventFlagSet(1146, true) end
	if not eventFlagGet(420) then eventFlagSet(1147, true) end
	if not eventFlagGet(421) then eventFlagSet(1148, true) end
	if not eventFlagGet(422) then eventFlagSet(1149, true) end
	if not eventFlagGet(423) then eventFlagSet(1150, true) end
	if not eventFlagGet(424) then eventFlagSet(1151, true) end
	if not eventFlagGet(425) then eventFlagSet(1152, true) end
	if not eventFlagGet(426) then eventFlagSet(1153, true) end
	if not eventFlagGet(427) then eventFlagSet(1154, true) end
	if not eventFlagGet(428) then eventFlagSet(1155, true) end
	if not eventFlagGet(429) then eventFlagSet(1156, true) end

	setCharSwitchFlags(0xe1)
	-- 416 = charSwitch_terra
	if not eventFlagGet(416) then eventFlagSet(1143, false) end
	-- 753 = charAvail_locke
	if not eventFlagGet(753) then eventFlagSet(1144, false) end
	if not eventFlagGet(418) then eventFlagSet(1145, false) end
	if not eventFlagGet(419) then eventFlagSet(1146, false) end
	if not eventFlagGet(420) then eventFlagSet(1147, false) end
	if not eventFlagGet(421) then eventFlagSet(1148, false) end
	if not eventFlagGet(422) then eventFlagSet(1149, false) end
	if not eventFlagGet(423) then eventFlagSet(1150, false) end
	if not eventFlagGet(424) then eventFlagSet(1151, false) end
	if not eventFlagGet(425) then eventFlagSet(1152, false) end
	if not eventFlagGet(426) then eventFlagSet(1153, false) end
	if not eventFlagGet(427) then eventFlagSet(1154, false) end
	if not eventFlagGet(428) then eventFlagSet(1155, false) end
	if not eventFlagGet(429) then eventFlagSet(1156, false) end

	if eventFlagGet(92)
	and not eventFlagGet(106)	-- MagitekFactory_TrainRideEnd
	then
		eventFlagSet(1152, false)
	end

	if eventFlagGet(125)		-- Vector_AfterBanquet
	and not eventFlagGet(157)	-- Thamasa_Completed
	then
		eventFlagSet(1152, false)
	end
end

-- (maybe this goes in common since narshe can also call it...)
-- called from map7, map12
--_0af59d
M.ChangePartyPrompt=||do
	dialog"Change party members?\n[PROMPT] No\n[PROMPT] Yes"
	return callForDialogResult(
		assert(Return),
		||do
			if eventFlagGet(164) then	-- inWoR
				--_0a047d
				_0acb9f()
				setUserControl(false)
				updateParty()
				setMap{mapIndex=11, dir=3, pos={0x10, 0x08}, useStartEvent=true, async=true}
				return
			end
			_0b0e1c()
			if eventFlagGet(106) then	-- MagitekFactory_TrainRideEnd
				_0acb9f()
			end
			--_0af5bc
			if not eventFlagGet(106) then	-- MagitekFactory_TrainRideEnd
				--_0af601
				RestorePartyHP()
				_0af61a()
				charSetParty(1, 1)
				charSetParty(6, 1)
				openSelectPartyMenu(1, 66)
				partySetActive(1)
				_0acca4()
			end
			--_0af5c6
			updateParty()
			for i=0,13 do
				eventFlagSet(eventFlagIndex.blackjackFlags+i, false)
			end
			if not eventFlagGet(582) then
				setMap{mapIndex=7, dir=2, pos={0x0a, 0x1e}, noFadeIn=true, useStartEvent=true, async=true}
			end
			if eventFlagGet(582) then
				setMap{mapIndex=7, dir=0, pos={0x28, 0x10}, noFadeIn=true, useStartEvent=true, async=true}
			end
			playSound(44)
			fadeIn(4)
			setUserControl(true)
		end
	)
end

-- map6_touch0, map11_touch0
--_0af532
M.AirshipControls=||do

	if not eventFlagGet(435)	-- partyDirLeft
	or not eventFlagGet(436)	-- pressedA
	then return end

	if eventFlagGet(122)		-- CaveToSealedGate_AirshipCrashed
	and not eventFlagGet(157)	-- Thamasa_Completed
	and not eventFlagGet(374)	-- Airship_IdlePartyVisible
	then return end

	if not eventFlagGet(367) then return end	-- Airship_learnedControls

	if eventFlagGet(158) then	-- FloatingIsland_CanAccess
		return M.AirshipLiftOffPromptFloatingContinent()
	end

	if eventFlagGet(368) then	-- Airship_ready
		return AirshipLiftOffPrompt()
	end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}

	eventFlagSet(368, true)	-- Airship_ready
	eventFlagSet(582, false)	-- on airship deck?
	eventFlagSet(460, false)	-- songOverride

	setMap{mapIndex=511, dir=2, pos={0x00, 0x00}, vehicle=1}
	endScript()
end

-- only below
local _0aa747=||do
	objSetSolid(9, false)
	objSetSolid(1, false)
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	objSetSolid(50, false)
	objScript{objIndex=50, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
	end}
	if eventFlagGet(427) then		-- charSwitch_gau
		objSetSolid(52, false)
		objScript{objIndex=52, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
	end
	if not eventFlagGet(427)		-- charSwitch_gau
	and eventFlagGet(419)			-- charSwitch_shadow
	then
		objSetSolid(51, false)
		objScript{objIndex=51, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
	end
	sleep(1)
	setUserControl(false)
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
	eventFlagSet(367, true)	-- Airship_learnedControls
	eventFlagSet(1116, false)	-- hide map6_npc1 / blackjack instruction book
	deleteObj(17)
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(442, false)	-- airshipIsOnGround
	eventFlagSet(450, false)	-- disableMainMenu
end

-- only below
local _0aa72d
_0aa72d=||do
	dialog("Control Pad:\nL/R = direction\nUp/down = Altitude[CLEAR]Press the A Button to move forward. Press the X Button to go amidships. There you can change your party,[CLEAR]or purchase items.\nPress the B Button to land.\nPress the A Button to lift off.", {bottomOfScreen=true})
	dialog("All right?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			--_0aa73a
			dialog("Shall I teach you a technique, too?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
			return callForDialogResult(
				||do
					--_0aa744
					dialog("Press the Start Button to view the world map.[CLEAR]Hold the Y Button down and use the Control Pad to move in all directions.[CLEAR]Use the L and R Buttons with the Control Pad for high speed turns.", {bottomOfScreen=true})
					_0aa747()
				end,
				assert(_0aa747)
			)
		end,
		assert(_0aa72d)
	)
end

-- 6 and 218
M.BlackjackManual=||do
	--_0aa6c0
	setMap{mapIndex=6, dir=3, pos={0x10, 0x06}, noFadeIn=true}
	setScreenLocked(true)
	CountParty()
	SetPartyForCharFlag()
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	-- setzer needs to be in the map...
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 6)
		objSetDir(objIndex, 3)
	end}
	-- but how can it show on trigger this script if this script can't get triggered until it is shown?
	eventFlagSet(1116, true)	-- show map6_npc1 / blackjack instruction book (but what if it's already hidden?)
	createObj(17)
	fadeIn(8)
	objSetVisible(9, true)
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	setCharSwitchFlags(0xde)
	objSetVisible(50, true)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	if eventFlagGet(427) then		-- charSwitch_gau
		objSetVisible(52, true)
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
	end
	if not eventFlagGet(427)		-- charSwitch_gau
	and eventFlagGet(419)			-- charSwitch_shadow
	then
		objSetVisible(51, true)
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
	end
	sleep(2)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 35, true)
	end}
	dialog("[SETZER]: By all means! [PAUSE]\nTake a turn at the wheel!", {bottomOfScreen=true})
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	dialog("Operating instructions:", {bottomOfScreen=true})
	objScript{objIndex=9, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}

	return _0aa72d()
end

-- only used by map3_touch1 aka FloatingIslandCinematic
local _0a5d94=||do
	createObj(6)
	createObj(9)
	createObj(7)
	createObj(8)
	createObj(0)
	objSetVisible(6, true)
	objSetVisible(7, true)
	objSetVisible(8, true)
	objSetVisible(9, true)
	objSetVisible(0, true)
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 16, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 17, 5)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 18, 7)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		objSetPos(objIndex, 19, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 6)
		objSetDir(objIndex, 3)
	end}
end

-- does anything outside the event-script call this?
M.FloatingIslandCinematic = ||do
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x10, 0x06}, noFadeIn=true}
	playSong(6)
	eventFlagSet(460, true)				-- songOverride
	if eventFlagGet(158) then return end	-- FloatingIsland_CanAccess
	_0a5d94()
	sleep(1/2)
	fadeIn()
	sleep(1)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog("[SETZER]: The Empire's after the sealed gate! They're looking for some statues or something.[CLEAR][STRAGO]: No!!!", {bottomOfScreen=true})
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		sleep(8/15)
		objAction(objIndex, 34, false)
	end}
	sleep(1/2)
	fadeOutSong(32)
	eventFlagSet(1128, false)
	setMap{mapIndex=391, zUpper=true, dir=2, pos={0x08, 0x0a}, noFadeIn=true, useStartEvent=true}
	playSong(57)
	objSetVisible(0, false)
	objSetVisible(6, false)
	objSetVisible(7, false)
	objSetVisible(8, false)
	objSetVisible(9, false)
	createObj(25)
	objSetVisible(25, true)
	createObj(22)
	objSetVisible(22, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 17)
		objSetDir(objIndex, 0)
		changeLayerPriority(2)
	end}
	fadeIn()
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 5)
	end}
	sleep(1)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	dialog"GESTAHL: Oh, those silly Espers! To think they opened the gate themselves! The Statues should be just ahead.[CLEAR]If we can just get our hands on them, we'll have everything we ever dreamed of!"
	objWaitFor(48)
	playSound(205)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(12/15)
		objMove(objIndex, 2, 1)
	end}
	dialog"GESTAHL: Come quickly!"
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objAction(objIndex, 24, true)
	end}
	sleep(3/4)
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 6)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	_0ac8e1()
	setMap{mapIndex=6, zUpper=true, dir=2, pos={0x10, 0x08}, noFadeIn=true, async=true}
	_0a5d94()
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 15, 7)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(0, true)
	sleep(1/4)
	fadeIn()
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(16/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		sleep(10/15)
		objAction(objIndex, 19, false)
	end}
	sleep(12/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 35, false)
	end}
	sleep(3/4)
	fadeOutSong(128)
	dialog("[CELES]: What's wrong, [TERRA]?[CLEAR][TERRA]: The island…\nThe world is groaning in pain…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1/2)
	playSound(165)
	spcInterrupt(0x000082)
	spcInterrupt(0x70c082)
	sleep(10/4)
	for i=1,3 do _0ac7fe() end
	sleep(6/4)
	fadeOut()
	waitForFade()
	objSetVisible(0, false)
	deleteObj(6)
	deleteObj(7)
	deleteObj(8)
	deleteObj(9)
	spcInterrupt(0xa03082)
	setMap{mapIndex=0, dir=0, pos={0xb4, 0xd8}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		objSetVisible(objIndex, false)
		miniMapVisible = true
		airshipSetAlt(32256)
		unknown_c0(32)
		changeCameraDir(20)
		airshipMoveFwd(120)
		sleep(112/60)
	end}
	setMap{mapIndex=395, zUpper=true, dir=2, pos={0x08, 0x07}, noFadeIn=true}
	spcInterrupt(0x003082)
	fadeIn()
	sleep(1/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 2, 1)
	end}
	sleep(3/4)
	playSong(54)
	shakeScreen(243)
	flashScreenColor(224)
	playSound(18)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	_0a5dcc()
	sleep(1)
	objScript{objIndex=20, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 40, false)
	end}
	shakeScreen(243)
	playSound(18)
	_0a5de7()
	sleep(1)
	shakeScreen(243)
	playSound(18)
	flashScreenColor(224)
	_0a5e01()
	objScript{objIndex=17, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 45, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 45, false)
		sleep(10/15)
		objSetDir(objIndex, 2)
		sleep(16/15)
		objSetDir(objIndex, 1)
		sleep(16/15)
		objAction(objIndex, 45, false)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		changeLayerPriority(3)
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(3/15)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 45, false)
		sleep(8/15)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objMove(objIndex, 0, 1)
	end}
	spcInterrupt(0xa00182)
	playSound(165)
	shakeScreen(250)
	setLayerVel(2, -5, 8, true)
	sleep(2)
	objScript{objIndex=20, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		sleep(24/15)
		objAction(objIndex, 11, false)
		changeLayerPriority(3)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 5)
		objSetVisible(objIndex, false)
	end}
	setLayerVel(2, -2, -2, true)
	sleep(1)
	setLayerVel(2, -1, 14, true)
	sleep(12/4)
	shakeScreen(249)
	setMap{mapIndex=392, zUpper=true, dir=2, pos={0x0e, 0x28}, noFadeIn=true}
	spcInterrupt(0x704082)
	setScreenLocked(true)
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	for i=1,4 do
		changeBackgroundPalette{func=6, color=7, intensity=0, 5, 7}
	end
	fadeIn()
	setLayerVel(3, 0, -12, true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
		sleep(26/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
		sleep(16/15)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 0)
		sleep(8/15)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(16/15)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 0, 1)
		sleep(48/15)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(5/4)
	for i=1,6 do
		changeSpritePalette{func=4, color=7, intensity=3, 0, 15}
	end
	sleep(5/4)
	for i=1,6 do
		changeSpritePalette{func=4, color=7, intensity=3, 48, 63}
	end
	sleep(7/4)
	for i=1,6 do
		changeSpritePalette{func=4, color=7, intensity=3, 16, 31}
	end
	objWaitFor(48)
	fadeOut()
	waitForFade()
	setLayerVel(3, 0, 0, true)
	cutscene'floating island'
	setMap{mapIndex=394, zUpper=true, dir=2, pos={0x34, 0x14}, noFadeIn=true, useStartEvent=true, async=true}
	spcInterrupt(0x00f082)
	shakeScreen(248)
	objSetVisible(49, false)
	objSetVisible(16, false)
	fadeIn()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 8)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	sleep(1)
	dialog"GESTAHL: Fuwa, ha, ha!\nNow THIS is power!\nThis, and my Magicite.\nnow nothing can stop me!"
	sleep(1)
	spcInterrupt(0x008082)
	setMap{mapIndex=6, zUpper=true, dir=2, pos={0x10, 0x08}, noFadeIn=true}
	_0a5d94()
	objSetVisible(0, true)
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 16, 8)
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	objScript{objIndex=7, cb=|objIndex|do
		objSetPos(objIndex, 15, 7)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 17, 7)
		objAction(objIndex, 35, false)
	end}
	fadeIn()
	sleep(2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(10/15)
		objAction(objIndex, 35, true)
	end}
	dialog("[STRAGO]: The beginning of all magic…\n[TERRA]: Those?[CLEAR][STRAGO]: It is said that they somehow neutralized each other's power, then sealed themselves away…[CLEAR][STRAGO]: If the 3 statues should ever be moved out of alignment, the resulting inbalance of power would…[CLEAR]…rearrange the face of our planet…\n[TERRA]: What?!", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,2 do _0ac7fe() end
	fadeOut(8)
	waitForFade()
	deleteObj(6)
	deleteObj(9)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(582, true)
	setMap{mapIndex=0, dir=0, pos={0xf9, 0x7e}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleMove(48, 64)
		vehicleMove(32, 16)
		sleep(8/60)
		vehicleMove(4, 1)
		sleep(1/60)
		vehicleMove(4, 1)
		sleep(1/60)
		vehicleMove(4, 1)
		sleep(8/60)
	end}
	setMap{mapIndex=6, setParentMap=true, zUpper=true, dir=2, pos={0x10, 0x06}, useStartEvent=true}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	eventFlagSet(158, true)	-- FloatingIsland_CanAccess
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(442, false)	-- airshipIsOnGround

	--_0ce4c2
	eventFlagSet(1590, false)
	eventFlagSet(1579, false)
	eventFlagSet(1583, false)
	eventFlagSet(1584, false)
	eventFlagSet(1588, false)
	eventFlagSet(1618, false)
	eventFlagSet(1631, false)
	eventFlagSet(1633, false)
	eventFlagSet(1596, false)
	eventFlagSet(1591, false)
	eventFlagSet(1592, false)

	M.AirshipLiftOffPromptFloatingContinent()
end

-- not sure where to put these right now...
M.DoomGazeDefeated=||do	-- worldScript
	setMap{mapIndex=17, setParentMap=true, zUpper=true, dir=3, pos={0x11, 0x08}, vehicle=1}
end

M.DoomGaze = ||do
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	for i=1,3 do _0ac810() end
	sleep(3/4)
	dialog"A piece of Magicite popped out of Doom Gaze's mouth!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	objSetSolid(49, false)
	objSetSolid(18, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	playSound(141)
	flashScreenColor(224)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 16, false)
	end}
	objSetSolid(49, true)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Bahamut.”[END][EDGAR]"
	giveEsper(67)
	setMap{mapIndex=511, zUpper=true, dir=2, pos={0x00, 0x00}, vehicle=1}
	endScript()
end

return M
