local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map237_ ----------------
-- Opera House: Lobby

local commonEvents = require 'ff6.event.common'
local _0acfe6 = commonEvents!._0acfe6
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local _0ac7fe = commonEvents!._0ac7fe
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local operaHouseEvents = require 'ff6.event.opera-house'
local _0ad0c2 = operaHouseEvents!._0ad0c2
local _0ad1d8 = operaHouseEvents!._0ad1d8

-- oonly map237
local _0ab316=||do
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	sleep(2/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	SetPartyForCharFlag()
	partySetChars(1, 6, 255, 255)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
end

-- only map237
local _0ab342=||do
	objSetVisible(50, false)
	objSetVisible(51, false)
	setCharSwitchFlags(0xde)
	if eventFlagGet(420) then
		charSetParty(4, 0)
		eventFlagSet(849, true)
		createObj(23)
		objSetVisible(23, true)
	end
	if eventFlagGet(421) then
		charSetParty(5, 0)
		eventFlagSet(850, true)
		createObj(24)
		objSetVisible(24, true)
	end
	if eventFlagGet(418) then
		charSetParty(2, 0)
		eventFlagSet(851, true)
		createObj(25)
		objSetVisible(25, true)
	end
	if eventFlagGet(427) then
		charSetParty(11, 0)
		eventFlagSet(852, true)
		createObj(26)
		objSetVisible(26, true)
	end
	if eventFlagGet(419) then
		charSetParty(3, 0)
		deleteObj(3)
		eventFlagSet(755, false)
		eventFlagSet(281, true)
	end
	createObj(6)
	objSetSprite(6, 26)
	objSetPal(6, 0)
	partySetMap(7, 238)
	_0acfbd()
end

-- only map237
local _0ab3bb=||do
	fadeOutSong(128)
	_0ab316()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"IMPRESARIO: We're all in this together!"
	if eventFlagGet(273) then
		playSong(38)
		eventFlagSet(86, true)
		eventFlagSet(87, true)
		eventFlagSet(88, false)
		eventFlagSet(272, false)
		eventFlagSet(838, false)
		if not eventFlagGet(295) then goto _0ab3e0_2 end
	end
	--_0ab3e0
	playSong(67)
::_0ab3e0_2::
	objScript{objIndex=6, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 6)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
	end}
	sleep(1/4)
	objScript{objIndex=1, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 1, 8)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 5)
	end}
	sleep(1/4)
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 7)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 3)
	end}
	sleep(18/4)
	fadeOut()
	waitForFade()
	objWaitFor(6)
	objWaitFor(1)
	sleep(1)
	objUnequipAll(6)
	deleteObj(6)
	objSetVisible(6, false)
	charSetParty(6, 7)
	_0acfe6()
	eventFlagSet(460, true)
	partySetChars(1, 255, 255, 255)
	_0ab342()
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(832, false)
	eventFlagSet(833, true)
	if not eventFlagGet(273) then
		setMap{mapIndex=234, zUpper=true, dir=0, pos={0x10, 0x2d}, useStartEvent=true, async=true}
	else
		--_0ab44c
		setMap{mapIndex=233, zUpper=true, dir=0, pos={0x10, 0x2d}, useStartEvent=true, async=true}
		eventFlagSet(870, true)
	end
end

map.touch[0]=||do
	if eventFlagGet(272) then
		setMap{mapIndex=231, zUpper=true, dir=0, pos={0x19, 0x30}, useStartEvent=true}
	elseif eventFlagGet(87) then
		setMap{mapIndex=233, zUpper=true, dir=0, pos={0x19, 0x30}, useStartEvent=true}
	else
		setMap{mapIndex=234, zUpper=true, dir=0, pos={0x19, 0x30}, useStartEvent=true}
	end
end

map.touch[1]=||do
	if eventFlagGet(272) then
		setMap{mapIndex=231, zUpper=true, dir=0, pos={0x07, 0x30}, useStartEvent=true}
	elseif eventFlagGet(87) then
		setMap{mapIndex=233, zUpper=true, dir=0, pos={0x07, 0x30}, useStartEvent=true}
	else
		setMap{mapIndex=234, zUpper=true, dir=0, pos={0x07, 0x30}, useStartEvent=true}
	end
end

map.npc[4]=||do
	if eventFlagGet(85) then
		dialog"Performance underway."
	else
		dialog"The Opera House's closed."
	end
end

map.npc[10]=||do
	if not eventFlagGet(903) then
		dialog"Thank goodness!"
	else
		dialog"Shriek!!!\nHelp…HELP!!!\nTalk to the Impresario!"
	end
end

map.npc[3]=||do
	dialog"Looks like we're gonna have to save the day once again!"
end

map.npc[2]=||do
	_0acfbd()
	if eventFlagGet(277) then
		--_0ab3b3
		dialog"IMPRESARIO: You have 1 more chance."
		_0ab3bb()
		return
	end
	if eventFlagGet(276) then
		--_0ab3ab
		dialog"IMPRESARIO: You have 2 more chances."
		_0ab3bb()
		return
	end
	if eventFlagGet(275) then
		--_0ab3a3
		dialog"IMPRESARIO: Sorry,\nbut yesterday's performance was awful! I'll give you just 3 more chances!"
		_0ab3bb()
		return
	end
	dialog"IMPRESARIO: Ah! You again!"
	_0ab316()
	dialog("[LOCKE]: I read that letter.\n[SETZER]'s coming to steal her…[CLEAR]IMPRESARIO: He'll probably appear right at the climax of Scene 1. He loves an entrance…", {bottomOfScreen=true})
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 4)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		sleep(4/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[LOCKE]: Right!\nIf we could only grab him then…!"
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 45, false)
	end}
	dialog"IMPRESARIO: Dear me, NO!\nYou'll ruin the performance!\nI'll lose my job!"
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 24, true)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("[CELES]: Then you're history![CLEAR]IMPRESARIO: This is simply horrid! I want the performance to be a success![CLEAR]But I don't want Maria to be abducted…!", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(8/60)
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 45, false)
		end}
		sleep(8/60)
	end
	sleep(1)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 5)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 1, 8)
	end}
	sleep(1)
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 5)
	end}
	objWaitFor(6)
	dialog("[LOCKE]: We'll let him grab her…", {bottomOfScreen=true})
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	createObj(21)
	objSetVisible(21, true)
	sortObjects()
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	objSetVisible(21, false)
	sortObjects()
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 35, false)
		sleep(8/15)
		objAction(objIndex, 37, false)
	end}
	dialog"[LOCKE]: We'll use [CELES] as a decoy. After she's abducted, I'll follow 'em right to his airship!"
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	for i=1,2 do _0ac7fe() end
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objJump(objIndex)
			objSetDir(objIndex, 2)
			sleep(3/15)
		until false
	end}
	dialog("IMPRESARIO: Are you mad?!!\nIf something should happen to Maria…", {bottomOfScreen=true})
	objSetSolid(6, false)
	objSetSolid(18, false)
	objSetSolid(1, false)
	objScript{objIndex=18, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 4)
		sleep(2/15)
		objMove(objIndex, 0, 2)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
	sleep(1)
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 31, false)
		sleep(10/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 22, false)
	end}
	sleep(6/4)
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 6)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	shakeScreen(243)
	dialog"[LOCKE]: That's why the decoy! We'll hide Maria somewhere safe![CLEAR]IMPRESARIO: Come again?"
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/4)
	for i=1,4 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
		end}
		sleep(1/4)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 37, false)
		end}
		sleep(1/4)
	end
	sleep(1)
	dialog"[LOCKE]: You said SHE looks like Maria, right?"
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	dialog"[CELES]: Now just a minute."
	sleep(5/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: [CELES] will be our Maria! She'll lead us to the airship!"
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objJump(objIndex)
			objSetDir(objIndex, 2)
			sleep(3/15)
		until false
	end}
	dialog"IMPRESARIO: Brilliant!"
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	for i=1,4 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	for i=1,6 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 22, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
	end
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 1, 1)
		sleep(2/15)
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 24, false)
	end}
	sleep(3/4)
	dialog"[CELES]: W…wait!\nI'm a GENERAL, not some opera floozy!"
	objScript{objIndex=6, cb=|objIndex|do
		changeLayerPriority(2)
		objMove(objIndex, 0, 5)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 40, false)
		changeLayerPriority(0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/4)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
		objAction(objIndex, 40, false)
	end}
	sleep(1/2)
	playSound(219)
	shakeScreen(243)
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objSetSolid(6, true)
	objSetSolid(1, true)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 36, false)
		sleep(10/15)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 27, false)
	end}
	playSound(44)
	setMapLayer{layer=1, x=82, y=32, w=1, h=2, data={6, 22}, refresh=true}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	setMapLayer{layer=1, x=82, y=32, w=1, h=2, data={7, 23}, refresh=true}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(8/15)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		sleep(6/15)
		objAction(objIndex, 27, false)
		sleep(8/15)
		objAction(objIndex, 21, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	sleep(8/4)
	dialog("Mii… [PAUSE]Mii… [PAUSE]\nDo, re, mi…\nFaa…hack, cough…[CLEAR]\n\nMaa… [PAUSE]rii [PAUSE]aaaa", {hideBG=true})
	sleep(1)
	for i=1,10 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 10, false)
		sleep(2/15)
		objAction(objIndex, 36, false)
	end}
	sleep(3/4)
	dialog"[LOCKE]: Not bad, [CELES]!"
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	dialog("ULTROS: Mwa, ha, ha!\nI'll pretend to be [SETZER] and foil their little plan!", {bottomOfScreen=true})
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	createObj(23)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetPos(objIndex, 71, 32)
	end}
	objSetVisible(23, true)
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objWaitFor(23)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(2/15)
		objAction(objIndex, 26, false)
	end}
	dialog("[LOCKE]: Let's get ready!\n[CELES], it's show time!", {bottomOfScreen=true})
	setMapLayer{layer=1, x=82, y=32, w=1, h=2, data={6, 22}, refresh=true}
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 6)
		objSetVisible(objIndex, false)
	end}
	sleep(1/4)
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 7)
		objSetVisible(objIndex, false)
	end}
	sleep(2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
	end}
	sleep(1)
	dialog("ULTROS: D'haaaaa!\nCome on! Read it…!", {bottomOfScreen=true})
	fadeOut(4)
	waitForFade()
	eventFlagSet(460, true)
	objUnequipAll(6)
	deleteObj(6)
	charSetParty(6, 7)
	setMap{mapIndex=234, zUpper=true, dir=0, pos={0x10, 0x1c}, noFadeIn=true, async=true}
	playSong(65)
	setScreenLocked(true)
	partySetChars(1, 255, 255, 255)
	sleep(32/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 25, 48)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 25, 48)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 25, 48)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 25, 48)
	end}
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	fadeIn(4)
	sleep(2)
	for i=1,8 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 80, 110}
		sleep(4/60)
	end
	for i=1,8 do
		changeBackgroundPalette{func=3, color=1, intensity=3, 80, 110}
		sleep(4/60)
	end
	sleep(2)
	for i=1,8 do
		changeBackgroundPalette{func=1, color=2, intensity=3, 80, 110}
		sleep(4/60)
	end
	for i=1,8 do
		changeBackgroundPalette{func=3, color=2, intensity=3, 80, 110}
		sleep(4/60)
	end
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	sleep(1)
	for i=1,8 do
		changeBackgroundPalette{func=1, color=5, intensity=3, 80, 110}
		sleep(4/60)
	end
	for i=1,8 do
		changeBackgroundPalette{func=3, color=5, intensity=3, 80, 110}
		sleep(4/60)
	end
	sleep(1/2)
	for i=1,8 do
		changeBackgroundPalette{func=1, color=6, intensity=3, 80, 110}
		sleep(4/60)
	end
	for i=1,8 do
		changeBackgroundPalette{func=3, color=6, intensity=3, 80, 110}
		sleep(4/60)
	end
	objWaitFor(48)
	objScript{objIndex=16, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 7)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		sleep(4/15)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 5)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		sleep(8/15)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 6)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	sleep(2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
	end}
	sleep(3/4)
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3}
		changeBackgroundPalette{func=4, color=7, intensity=3, 80, 111}
		sleep(6/60)
	end
	_0ad1d8()
	_0ad0c2()
	sleep(7/4)
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	for i=1,31 do
		changeSpritePalette{func=6, color=7, intensity=3}
	end
	sleep(5/4)
	dialog("The West and East [SLEEP 24][KEYPRESS]\nwere waging war… [SLEEP 24][KEYPRESS][CLEAR]\nDraco, the West's great hero, [SLEEP 24][KEYPRESS]\nthinks of his love, Maria. [SLEEP 24][KEYPRESS]\nIs she safe? Is she waiting? [SLEEP 24][KEYPRESS][END]♬ Oh", {hideBG=true})
	sleep(1)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 6)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objSetVisible(objIndex, false)
	end}
	sleep(5/4)
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 80, 111}
		sleep(7/60)
	end
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 5)
		sleep(3/15)
		objMove(objIndex, 3, 2)
		sleep(3/15)
		objMove(objIndex, 3, 1)
	end}
	sleep(6/4)
	createObj(20)
	objSetVisible(20, true)
	sortObjects()
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 7)
		objSetVisible(objIndex, false)
	end}
	sleep(1/4)
	createObj(21)
	objSetVisible(21, true)
	sortObjects()
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 7)
		objSetVisible(objIndex, false)
	end}
	sleep(1/4)
	createObj(19)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
		objSetVisible(objIndex, false)
	end}
	sleep(1/4)
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 45, false)
		sleep(100/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	sleep(22/4)
	for i=1,8 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 4, 79}
		sleep(3/60)
	end
	waitForSPC(3)
	playSong(66)
	dialog("♬ Oh [SLEEP 10]Maria [SLEEP 16][KEYPRESS]\n   Oh [SLEEP 10]Maria [SLEEP 14][KEYPRESS]\n   Please, [SLEEP 13]hear my [SLEEP 13]voice! [SLEEP 23][KEYPRESS]\n   How I long to [SLEEP 19]be with you! ♬ [SLEEP 29][KEYPRESS][END][LOCKE]: I'm going to", {async=true,hideBG=true,bottomOfScreen=true})
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 54, false)
	end}
	sleep(136/60)
	for i=1,3 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(18/60)
	end
	sleep(64/60)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(54/60)
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 54, false)
	end}
	sleep(150/60)
	for i=1,3 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(18/60)
	end
	sleep(144/60)
	for i=1,3 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(16/60)
	end
	sleep(24/60)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 55, false)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 54, false)
	end}
	sleep(96/60)
	for i=1,3 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(16/60)
	end
	sleep(136/60)
	for i=1,2 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(16/60)
	end
	for i=1,3 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(44/60)
	end
	sleep(40/60)
	for i=1,2 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(10/60)
	end
	sleep(112/60)
	for i=1,4 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(18/60)
	end
	sleep(192/60)
	for i=1,3 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 55, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 54, false)
		end}
		sleep(6/4)
	end
	waitForSPC(3)
	playSong(67)
	_0ab342()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	sleep(2)
	for i=1,10 do
		changeBackgroundPalette{func=6, color=6, intensity=3, 4, 79}
		sleep(3/60)
	end
	objWaitFor(48)
	eventFlagSet(85, true)
	eventFlagSet(89, true)
	eventFlagSet(90, true)
	eventFlagSet(832, false)
	eventFlagSet(834, false)
	eventFlagSet(833, true)
	eventFlagSet(835, false)
	eventFlagSet(836, true)
	eventFlagSet(1617, false)
	eventFlagSet(398, true)
	setScreenLocked(false)
	_0acfe6()
	setUserControl(true)
end

map.npc[1] = require 'ff6.event.232'.npc![1]

-- also map189_npc7
map.npc[7]=||do
	dialog"I owe you one, so I'm gonna jam up your opera!\n[TAB 21]Ultros[END]"
	objSetVisible(23, false)
	dialog"[LOCKE]: Again!"
	eventFlagSet(870, false)
	eventFlagSet(88, true)
end

map.start=||do
	spcInterrupt(0x601081)
end

return map
