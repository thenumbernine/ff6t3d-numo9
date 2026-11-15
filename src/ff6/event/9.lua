local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map9_ ----------------
-- Blank Map (3 Scenarios)

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl

local Start3StoryLocke = require 'ff6.event.story-3-fork'!.Start3StoryLocke

local leteRiverEvents = require 'ff6.event.lete-river'
local LeteBattle7_5050 = leteRiverEvents!.LeteBattle7_5050
local LeteBattle8_5050 = leteRiverEvents!.LeteBattle8_5050

map.touch[0] = commonEvents!.SavePoint

-- map9 only
local _0aadd5=||do
	if not eventFlagGet(811) then return end
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(49, false)
	sortObjects()
end

-- map9 only
local _0aade5=||do
	if not eventFlagGet(810) then return end
	objSetVisible(17, false)
	objSetVisible(49, false)
	sortObjects()
end

-- map9 only
local _0aadc9=||do
	if not eventFlagGet(809) then return end
	objSetVisible(16, false)
	objSetVisible(49, false)
	sortObjects()
end

map.npc[0]=||do
	setParentMap{mapIndex=0, dir=1, pos={85, 112}}
	eventFlagSet(771, false)
	eventFlagSet(889, false)
	eventFlagSet(780, true)
	eventFlagSet(792, true)
	eventFlagSet(793, true)
	eventFlagSet(864, true)
	eventFlagSet(795, true)
	eventFlagSet(775, true)
	eventFlagSet(778, false)
	eventFlagSet(856, false)
	eventFlagSet(261, true)
	playSong(29)
	eventFlagSet(460, true)
	objSetVisible(13, false)
	objSetVisible(21, false)
	_0aadd5()
	_0aade5()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 3)
	end}
	dialog("[LOCKE] has worked hard to stymie the efforts of the Imperial troops. But now he desperately needs to escape.", {hideBG=true})
	sleep(2)
	fadeOut()
	waitForFade()
	charSetParty(1, 1)
	charSetParty(13, 0)
	createObj(1)
	deleteObj(13)
	objStatusAnd(1, 0x4008)
	objIncHP(1, math.huge)
	objIncMP(1, math.huge)
	partySetChars(1, 255, 255, 255)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	setMap{mapIndex=75, zUpper=true, dir=0, pos={0x30, 0x2b}, noFadeIn=true, async=true}
	objSetVisible(1, true)
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 52, 36)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetPos(objIndex, 52, 36)
	end}
	fadeIn()
	waitForFade()
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		changeLayerPriority(2)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 10, false)
		objSetSpeed(objIndex, 2)
		sleep(40/15)
		objSetDir(objIndex, 2)
		sleep(16/15)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(16/15)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 3, 1)
		sleep(24/15)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 6)
	end}
	setScreenLocked(false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		changeLayerPriority(0)
	end}
	Start3StoryLocke()
	dialog("[LOCKE]: Nuts!\nGotta get to Narshe on the fly…", {bottomOfScreen=true})
	setUserControl(true)
end

map.start=||do
	playSong(0)
end

map.npc[2]=map.npc[3]:=map.npc[4]:=||do
	objSetVisible(21, false)
	_0aadc9()
	_0aade5()
	objStatusAnd(0, 0x4004)
	objIncHP(0, math.huge)
	objIncMP(0, math.huge)
	objStatusAnd(4, 0x4004)
	objIncHP(4, math.huge)
	objIncMP(4, math.huge)
	objStatusAnd(14, 0x4004)
	objIncHP(14, math.huge)
	objIncMP(14, math.huge)
	setScreenLocked(true)
	objSetVisible(13, false)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	setScreenLocked(false)
	dialog("Fleeing the Empire's troops,\nBanon, [EDGAR] and [TERRA] ride the rapids toward Narshe.\nBut the going won't be easy…", {hideBG=true})
	sleep(1/2)
	createObj(0)
	charSetParty(0, 1)
	charSetParty(13, 0)
	deleteObj(13)
	createObj(14)
	charSetParty(14, 1)
	createObj(4)
	charSetParty(4, 1)
	fadeOut()
	waitForFade()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setMap{mapIndex=113, dir=0, pos={0x68, 0x3d}, useStartEvent=true, async=true}
	objSetVehicle(0, 3, true)
	objSetVehicle(4, 3, true)
	objSetVehicle(14, 3, true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objWaitFor(49)
	eventBattle{eventBattleOptionsIndex=8, background=13}
	PostBattle()
	fadeIn()
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 6)
	end}
	objWaitFor(49)
	LeteBattle8_5050()
	objScript{objIndex=49, cb=|objIndex|do
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 7)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	objWaitFor(49)
	LeteBattle7_5050()
	objScript{objIndex=49, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objWaitFor(49)
	objSetVehicle(0, 0, false)
	objSetVehicle(4, 0, false)
	objSetVehicle(14, 0, false)
	setUserControl(true)
	setMap{mapIndex=0, dir=3, pos={0x5d, 0x29}}
	endScript()
end

map.npc[1]=||do
	objSetVisible(21, false)
	_0aadc9()
	_0aadd5()
	setScreenLocked(true)
	objSetVisible(13, false)
	charSetParty(13, 0)
	deleteObj(13)
	sortObjects()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 3)
	end}
	setScreenLocked(false)
	dialog("What dire fate has befallen [SABIN], who fell from the raft after the fight with Ultros?…", {hideBG=true})
	fadeOutSong(128)
	sleep(2)
	fadeOut(8)
	waitForFade()
	createObj(5)
	charSetParty(5, 1)
	objStatusAnd(5, 0x4004)
	objIncHP(5, math.huge)
	objIncMP(5, math.huge)
	partySetChars(5, 255, 255, 255)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(460, false)
	setMap{mapIndex=0, dir=2, pos={0xa1, 0x24}, async=true}
	endScript()
end

return map
