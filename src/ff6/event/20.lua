local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map20_ ----------------
-- Narshe South Exterior WoB

local commonEvents = require 'ff6.event.common'
local RestoreParty = commonEvents!.RestoreParty
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local NarsheOpenSecretCave = require 'ff6.event.narshe'!.NarsheOpenSecretCave

local _0cb37f=||do
	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
	then return end

	createObj(29)
	createObj(30)
	createObj(31)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	sortObjects()
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 3)
	end}
	dialog"Get out of here!\nIf you don't…"
	sleep(1/2)
	setScreenLocked(true)
	playSound(230)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 5)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	objSetSolid(29, true)
	objSetSolid(30, true)
	objSetSolid(31, true)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	sortObjects()
	setScreenLocked(false)
	setUserControl(true)
end

--_0c33b8:
map.npc[26]=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"This is a classroom for the beginner. Here we answer your questions about the world.\nThink of us as your advisors…"
	sleep(1/2)
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	playSound(44)
	-- open the door
	setMapLayer{layer=1, x=33, y=54, w=1, h=2, data={4, 20}, refresh=true}
	sleep(1/2)
	objScript{objIndex=42, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(42, false)
	mapFlagSet(mapFlagIndex.Narshe_GuyOutsideTutorialHouse, false)
	setUserControl(true)
end

--_0c70ab:
map.touch[9]=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(22)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(22, true)
	sortObjects()
	objSetSolid(22, false)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	sleep(1/2)
	dialog"We've been waiting for you.\nThis way, please…"
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 0, 4)
	end}
	fadeOut(8)
	waitForFade()
	mapFlagSet(mapFlagIndex.Narshe_EldersHouse_ArvisBanonElder, true)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouse_ArvisBanon, false)
	setMap{mapIndex=30, dir=0, pos={0x6e, 0x1a}, noFadeIn=true, useStartEvent=true, async=true}
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	setScreenLocked(true)
	SetPartyForCharFlag()
	setCharSwitchFlags(0xde)

	if mapFlagGet(mapFlagIndex.charSwitch_terra) then
		partySetChars(0)
		objScript{objIndex=50, cb=|objIndex|do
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
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		if mapFlagGet(559) then return end
	else
		objScript{objIndex=50, cb=|objIndex|do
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
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
	end

	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("BANON: Oh, you're here!\nThe people of Narshe have finally decided to battle the Empire.[CLEAR]How did it go at Vector…?", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1)
	end
	sleep(1/2)
	dialog("ARVIS: I see… Your plan would combine Narshe's money with Figaro's machinery to storm the Empire…[CLEAR]not enough manpower, though…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	dialog("BANON: We have to open the sealed gate…", {bottomOfScreen=true})
	sleep(1/2)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		createObj(0)
		sortObjects()
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetPos(objIndex, 110, 26)
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objSetVisible(0, true)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 8)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=38, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("[TERRA]!?", {bottomOfScreen=true})
		if not mapFlagGet(559) then goto _0c71c9 end
	end

	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}

::_0c71c9::
	sleep(6/4)
	dialog("[TERRA]: To the Esper World…?", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("ARVIS: We'll never beat the Empire without them.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog("BANON: When the gate has been opened, the Espers can attack from the east.[CLEAR]We'll storm in at the same time, from the north.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
	end

	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("No way around it.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("BANON: We MUST get the Espers to understand.[CLEAR]We have to establish a bond of trust between humans and Espers. Only one person can do this…", {bottomOfScreen=true})
	fadeOutSong(128)
	sleep(1/2)
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	setCharSwitchFlags(0xde)

	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end

	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(6/4)
	playSong(5)
	sleep(2)
	dialog("[TERRA]…", {bottomOfScreen=true})
	sleep(14/4)
	dialog("Half human, half Esper…\nMy existence is proof\nthat such a bond CAN exist…", {hideBG=true})
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	dialog("[TERRA]: I'll do it.\nI'm the only one who can!", {bottomOfScreen=true})
	sleep(6/4)
	fadeOut(2)
	waitForFade()
	mapFlagSet(mapFlagIndex.Narshe_EldersHouse_ArvisBanonElder, true)
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_terra) then
		objSetVisible(0, false)
		deleteObj(0)
		sortObjects()
	end

	PartySetNotSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetPos(objIndex, 108, 19)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	PartySetSolid()
	objScript{objIndex=40, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=39, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
	mapFlagSet(118, true)
	mapFlagSet(1118, false)
	mapFlagSet(1119, false)
	mapFlagSet(1120, false)
	mapFlagSet(1121, false)
	mapFlagSet(1122, false)
	mapFlagSet(1123, false)
	mapFlagSet(1124, false)
	mapFlagSet(1125, false)
	mapFlagSet(1126, false)
	mapFlagSet(1127, false)
	setScreenLocked(false)
	setUserControl(true)
end

--_0c7083:
map.touch[8]=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map.touch[9]() end
end

--_0c7097:
map.touch[10]=||do
	if mapFlagGet(118) or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	if not mapFlagGet(559) then map.touch[9]() end
end

--_0ca279:
map.touch[3]=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if mapFlagGet(301) then return end
	createObj(29)
	createObj(30)
	createObj(31)
	createObj(32)
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	objSetVisible(32, true)
	sortObjects()
	dialog"She's up there!"
	objScript{objIndex=32, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objSetSolid(29, false)
	objScript{objIndex=32, cb=|objIndex|do
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 6)
	end}
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(32, false)
	sortObjects()
	objSetSolid(29, true)
	mapFlagSet(301, true)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouseInside_LockedBackDoor, false)
	mapFlagSet(mapFlagIndex.Narshe_ArvisHouse_LockedFrontDoor, false)
end

--_0cb054:
map.touch[0]=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	map.touch[1]()
end

--_0cb06a:
map.touch[2]=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map.touch[1]()
end

--_0cb07b:
map.touch[1]=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end
	if not mapFlagGet(mapFlagIndex.intro_locke) then return end
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
	end}
	createObj(22)
	sortObjects()
	objSetSolid(22, false)
	PartySetNotSolid()
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 32)
	end}
	objSetVisible(22, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	dialog"Eh?……\nWho [SLEEP 1]might [SLEEP 1]you [SLEEP 1]be?[END][LOCKE]: "
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)

	if not mapFlagGet(mapFlagIndex.intro_edgar) then
		SetPartyForCharFlag()
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 2)
			sleep(6/15)
		end}
		dialog"[LOCKE]: This is the pits.\nWe'd better hightail it southward, to Figaro."
		sleep(1/2)
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 2)
			sleep(6/15)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
	end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetVisible(22, false)
	sortObjects()
	objSetSolid(22, true)
	PartySetSolid()
	setUserControl(true)
end


--_0cb133:
map.touch[4]=||do
	if mapFlagGet(mapFlagIndex.localControl)
	or not mapFlagGet(mapFlagIndex.pressedA)
	or not mapFlagGet(mapFlagIndex.partyDirUp)
	or not mapFlagGet(mapFlagIndex.Narshe_SecretEntrance)
	then
--_0cb154:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or mapFlagGet(mapFlagIndex.localControl)
		or not mapFlagGet(mapFlagIndex.pressedA)
		or not mapFlagGet(mapFlagIndex.partyDirUp)
		then return end

		objScript{objIndex=4, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		partySetChars(4, 0, 14)
		objSetVisible(0, true)
		objSetVisible(4, true)
		objSetVisible(14, true)
		sortObjects()
		objSetSolid(0, false)
		objSetSolid(14, false)
		objScript{objIndex=4, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			changeLayerPriority(2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		dialog"[TERRA]: When [LOCKE] first helped me, he fiddled with somethihg right around here."
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		dialog"[EDGAR]: Knowing him there's probably some secret switch in this rock wall…"
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objAction(objIndex, 27, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objAction(objIndex, 27, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		NarsheOpenSecretCave()
		shakeScreen(243)
		playSound(187)
		sleep(1/2)
		objScript{objIndex=0, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=14, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			changeLayerPriority(0)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		objSetSolid(0, true)
		objSetSolid(14, true)
		mapFlagSet(mapFlagIndex.localControl, true)
		mapFlagSet(mapFlagIndex.Narshe_SecretEntrance, true)
		mapFlagSet(mapFlagIndex.Narshe_ArvisHouseOutside_LockedBackDoor, false)

	elseif mapFlagGet(118)
	or not mapFlagGet(mapFlagIndex.MagitekResearchLab_CraneBattle)
	then
--_0cb148:
		NarsheOpenSecretCave()
		shakeScreen(243)
		playSound(187)
		sleep(1/2)
		mapFlagSet(mapFlagIndex.localControl, true)
	end
end

--_0cb205:
map.touch[5]=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then
--_0cb35c:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
		or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
		then return end

		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		_0cb37f()

	else
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		map.touch[6]()
	end
end


--_0cb21d:
map.touch[7]=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then
		--_0cb370:
		if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
		or not mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
		or mapFlagGet(mapFlagIndex.Narshe_BanonElder)
		then return end

		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		_0cb37f()
	else
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		map.touch[6]()
	end
end

--_0cb230:
map.touch[6]=||do
	if mapFlagGet(mapFlagIndex.FigaroCastle_SabinWandering) then return end

	if not mapFlagGet(mapFlagIndex.LeteRiver_FirstBattle)
	or mapFlagGet(mapFlagIndex.Narshe_BanonGuard)
	then return _0cb37f() end

	createObj(29)
	createObj(30)
	createObj(31)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 46)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(29, true)
	objSetVisible(30, true)
	objSetVisible(31, true)
	sortObjects()
	objSetSolid(29, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("Hey, lady…didn't you just bust in here wearing Magitek armor?", {bottomOfScreen=true})
	updateParty()
	objSetVisible(49, false)
	objSetVisible(0, true)
	objSetVisible(4, true)
	objSetVisible(14, true)
	sortObjects()
	setScreenLocked(true)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objSetSolid(14, false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog("BANON: Wait a sec!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("Get out of here!\nIf you don't…", {bottomOfScreen=true})
	sleep(1/2)
	playSound(230)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 6)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog("[EDGAR]: Hold on.\nI'm King [EDGAR] of Figaro…\nGUARD: Liar!!!", {bottomOfScreen=true})
	sleep(1/2)
	playSound(230)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 5)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"BANON: Aye yai yai…\n[EDGAR]: That kind of attitude is deadly!\nHe won't even listen![CLEAR][TERRA]: It's all my fault…"
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/2)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	sortObjects()
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
			sleep(1/15)
		end}
	end
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	partySetChars(4)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
	objSetSolid(29, true)
	objSetSolid(30, true)
	objSetSolid(31, true)
	objSetSolid(0, true)
	objSetSolid(4, true)
	objSetSolid(14, true)
	mapFlagSet(mapFlagIndex.Narshe_BanonGuard, true)
end

map.start=||do
	if mapFlagGet(mapFlagIndex.localControl) then
		setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}, refresh=true}
		setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}, refresh=true}
	end

	if mapFlagGet(438) then return end

	objScript{objIndex=16, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(32/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=17, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(32/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 3, 3)
			sleep(32/15)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 4)
			objMove(objIndex, 1, 4)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 2)
			sleep(4/15)
		end
	end}
	objScript{objIndex=18, cb=|objIndex|do
		while true do
			sleep(48/15)
			objSetDir(objIndex, 1)
			sleep(48/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 2)
			sleep(16/15)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objSetDir(objIndex, 1)
			sleep(16/15)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objSetDir(objIndex, 1)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 2)
		end
	end}
	objScript{objIndex=19, cb=|objIndex|do
		while true do
			objAction(objIndex, 44, false)
			sleep(48/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 2, 1)
			sleep(32/15)
			objAction(objIndex, 44, false)
			sleep(48/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 0, 1)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=20, cb=|objIndex|do
		while true do
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 1)
			sleep(64/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 5)
			sleep(48/15)
		end
	end}
	objScript{objIndex=21, cb=|objIndex|do
		while true do
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
			objSetDir(objIndex, 0)
			sleep(16/15)
			objSetDir(objIndex, 2)
			sleep(16/15)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 2)
			sleep(47/15)
		end
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		while true do
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 6)
			objSetDir(objIndex, 0)
			sleep(8/15)
			objSetDir(objIndex, 1)
			sleep(8/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objAction(objIndex, 44, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 44, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objMove(objIndex, 3, 6)
			objMove(objIndex, 2, 1)
			sleep(8/15)
		end
	end}
	objScript{objIndex=38, cb=|objIndex|do
		while true do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 7)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
			sleep(32/15)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 7)
			objMove(objIndex, 1, 2)
			sleep(16/15)
		end
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		while true do
			sleep(16/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 5)
			objMove(objIndex, 2, 4)
			sleep(16/15)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 2)
		end
	end}
end

--_0cd1ef:
map.npc[0]=map.npc[6]:=||do
	dialog"I saw some Moogles walkin' with a sasquatch."
end

--_0cd1f3:
map.npc[1]=||do
	dialog"Geothermal devices keep this town warm!"
end

--_0cd1f7:
map.npc[2]=||do
	dialog"Moogles live deep within the mines!"
end

--_0cd1fb:
map.npc[3]=||do
	dialog"We follow our Elder's advice!"
end

--_0cd1ff:
map.npc[4]=||do
	dialog"So…magic really DOES exist!?"
end

--_0cd203:
map.npc[5]=||do
	dialog"Magic?!\nPshaw! What nonsense!"
end

--_0cd207:
map.npc[18]=||do
	if mapFlagGet(118) then
--_0cd211:
		dialog"Looks like war's a'comin'!"
	else
		dialog"Narshe is a neutral city.\nWe want no war here.\nBut that #@%!* Empire won't\nlisten…"
	end
end

--_0cd215:
map.npc[19]=||do
	if mapFlagGet(118) then
		dialog"There's a sasquatch that lives inside the mine…or so I heard."
	else
		dialog"Figaro Castle can burrow under the desert, and take you to Kohlingen!"
	end
end

--_0cd223:
map.npc[20]=||do
	if mapFlagGet(118) then
		dialog"Lone Wolf, the infamous thief, has been sighted here.\nAre my treasures safe?"
	else
		dialog"The house to the far right contains the treasures I've collected! Take them, before the Empire does!"
		dialog"Only one of them is locked. Now what do ya suppose is inside…?!"
	end
end

--_0cd231:
map.npc[21]=||do
	if mapFlagGet(118) then
		dialog"Weapon and Armor shops are selling some new stuff for the coming war."
	else
		dialog"A glowing form soared off toward Figaro Castle.\nIt seemed almost…human."
	end
end

--_0cd23f:
map.npc[22]=||do
	if mapFlagGet(118) then
		dialog"Can we harness the Esper's power? I think not…!"
	else
		dialog"Curse the day we dug up that Esper! That's what brought the Empire here!"
	end
end

--_0cd331:
map.touch[11]=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	if not mapFlagGet(559) then map.touch[12]() end
end

--_0cd34a:
map.touch[13]=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	map.touch[12]()
end

--_0cd35c:
map.touch[12]=map.touch[14]:=||do
	setCharSwitchFlags(0xde)
	if not mapFlagGet(mapFlagIndex.charSwitch_shadow) then return end
	if mapFlagGet(93) then return end
	updateParty()
	SetPartyForCharFlag()
	partySetChars(255, 3)
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[SHADOW]: I've worn out my welcome…"
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 7)
	end}
	objSetVisible(3, false)
	sortObjects()
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	charSetParty(3, 0)
	deleteObj(3)
	sortObjects()
	mapFlagSet(mapFlagIndex.charAvail_shadow, false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	RestoreParty()
	setScreenLocked(false)
end

--_0cd424:
map.touch[15]=||do
	if not mapFlagGet(569) or mapFlagGet(570) then return end
	objSetSolid(41, false)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog("G'heh!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
	end}
	setUserControl(true)
	sleep(1)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
	end}
	objSetVisible(41, false)
	sortObjects()
	mapFlagSet(mapFlagIndex.WoB_Narshe_LoneWolf, false)
	mapFlagSet(570, true)
	objSetSolid(41, true)
end

--_0cd456:
map.touch[16]=map.touch[17]:=map.touch[18]:=||do
	if not mapFlagGet(570) or mapFlagGet(571) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(41)
	objSetSolid(41, false)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 13)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(41, true)
	sortObjects()
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	objScript{objIndex=41, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 3)
	end}
	objSetVisible(41, false)
	objSetSolid(41, true)
	mapFlagSet(571, true)
	sortObjects()
	setUserControl(true)
end

return map
