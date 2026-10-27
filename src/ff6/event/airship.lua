local env = require 'ff6.events-env'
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

local ImperialAirForce = require 'ff6.event.floating-continent'!.ImperialAirForce

-- call this when entering the airship on the ground?
-- seems like it always just goes to the floating continent cutscene in the WoR
-- seems like it is only for the Blackjack in the WoB
M.BlackjackGround=||do	-- worldScript
	--_0a0059

	if mapFlagGet(157)			-- 157 == Thamasa / Events Completed
	and not mapFlagGet(158)		-- 158 == Floating Island is Accessible
	then
		-- only tested in map3_start to hide the party leader
		mapFlagSet(701, true)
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

	-- 582 = on airship deck?
	mapFlagSet(582, true)

	-- 164 == inWoR
	if mapFlagGet(164) then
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

	-- 582 = on airship deck?
	-- or airship on ground?
	mapFlagSet(582, false)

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
	if mapFlagGet(159) then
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
			if mapFlagGet(418) then return ImperialAirForce() end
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
		mapFlagSet(mapFlagIndex.blackjackFlags+i, false)
	end
end


-- blackjack / falcon
-- called by map3, map6, map7, map11
M.SetAirshipCharFlags=||do
	if not mapFlagGet(112) then return ClearAllBlackjackCharFlags() end

	-- 125 == Vector / After Banquet
	-- 157 == Thamasa / Events Completed
	if mapFlagGet(125)
	and not mapFlagGet(157)
	and not mapFlagGet(374)
	then
		return ClearAllBlackjackCharFlags()
	end

	ClearAllBlackjackCharFlags()
	setCharSwitchFlags(0xde)
	if not mapFlagGet(416) then mapFlagSet(1143, true) end
	if not mapFlagGet(417) then mapFlagSet(1144, true) end
	if not mapFlagGet(418) then mapFlagSet(1145, true) end
	if not mapFlagGet(419) then mapFlagSet(1146, true) end
	if not mapFlagGet(420) then mapFlagSet(1147, true) end
	if not mapFlagGet(421) then mapFlagSet(1148, true) end
	if not mapFlagGet(422) then mapFlagSet(1149, true) end
	if not mapFlagGet(423) then mapFlagSet(1150, true) end
	if not mapFlagGet(424) then mapFlagSet(1151, true) end
	if not mapFlagGet(425) then mapFlagSet(1152, true) end
	if not mapFlagGet(426) then mapFlagSet(1153, true) end
	if not mapFlagGet(427) then mapFlagSet(1154, true) end
	if not mapFlagGet(428) then mapFlagSet(1155, true) end
	if not mapFlagGet(429) then mapFlagSet(1156, true) end

	setCharSwitchFlags(0xe1)
	-- 416 = charSwitch_terra
	if not mapFlagGet(416) then mapFlagSet(1143, false) end
	-- 753 = charAvail_locke
	if not mapFlagGet(753) then mapFlagSet(1144, false) end
	if not mapFlagGet(418) then mapFlagSet(1145, false) end
	if not mapFlagGet(419) then mapFlagSet(1146, false) end
	if not mapFlagGet(420) then mapFlagSet(1147, false) end
	if not mapFlagGet(421) then mapFlagSet(1148, false) end
	if not mapFlagGet(422) then mapFlagSet(1149, false) end
	if not mapFlagGet(423) then mapFlagSet(1150, false) end
	if not mapFlagGet(424) then mapFlagSet(1151, false) end
	if not mapFlagGet(425) then mapFlagSet(1152, false) end
	if not mapFlagGet(426) then mapFlagSet(1153, false) end
	if not mapFlagGet(427) then mapFlagSet(1154, false) end
	if not mapFlagGet(428) then mapFlagSet(1155, false) end
	if not mapFlagGet(429) then mapFlagSet(1156, false) end

	if mapFlagGet(92) and not mapFlagGet(106) then
		mapFlagSet(1152, false)
	end

	-- 125 == Vector / After Banquet
	-- 157 == Thamasa / Events Completed
	if mapFlagGet(125) and not mapFlagGet(157) then
		mapFlagSet(1152, false)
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
			if mapFlagGet(164) then
				--_0a047d
				_0acb9f()
				setUserControl(false)
				updateParty()
				setMap{mapIndex=11, dir=3, pos={0x10, 0x08}, useStartEvent=true, async=true}
				return
			end
			_0b0e1c()
			if mapFlagGet(106) then
				_0acb9f()
			end
			--_0af5bc
			if not mapFlagGet(106) then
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
				mapFlagSet(mapFlagIndex.blackjackFlags+i, false)
			end
			if not mapFlagGet(582) then
				setMap{mapIndex=7, dir=2, pos={0x0a, 0x1e}, noFadeIn=true, useStartEvent=true, async=true}
			end
			if mapFlagGet(582) then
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

	-- 435 == partyDirLeft, 436 == pressedA
	if not mapFlagGet(435) or not mapFlagGet(436) then return end

	-- 122 == Cave to the Sealed Gate / Airship Crashed
	-- 157 == Thamasa / Events Completed
	-- 374 == ???
	if mapFlagGet(122)
	and not mapFlagGet(157)
	and not mapFlagGet(374)
	then
		return
	end

	-- 367 == Airship_earnedControls
	if not mapFlagGet(367) then return end

	-- 158 == Floating Island is Accessible
	if mapFlagGet(158) then return M.AirshipLiftOffPromptFloatingContinent() end

	-- 368 == Airship_ready
	if mapFlagGet(368) then return AirshipLiftOffPrompt() end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}

	mapFlagSet(368, true)	-- Airship_ready
	mapFlagSet(582, false)	-- on airship deck?
	mapFlagSet(460, false)	-- songOverride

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
	if mapFlagGet(427) then
		objSetSolid(52, false)
		objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		end}
	end
	if not mapFlagGet(427) and mapFlagGet(419) then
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
	mapFlagSet(367, true)
	mapFlagSet(1116, false)	-- hide map6_npc1 / blackjack instruction book
	deleteObj(17)
	mapFlagSet(460, false)
	mapFlagSet(442, false)
	mapFlagSet(450, false)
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
	mapFlagSet(1116, true)	-- show map6_npc1 / blackjack instruction book (but what if it's already hidden?)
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
	if mapFlagGet(427) then
		objSetVisible(52, true)
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
	end
	if not mapFlagGet(427) and mapFlagGet(419) then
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

return M
