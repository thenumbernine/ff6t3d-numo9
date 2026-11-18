local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map332_ ----------------
-- Albrook: Docks

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local DogBark = commonEvents!.DogBark
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local ShadowJoined = commonEvents!.ShadowJoined

local AlbrookStat = require 'ff6.event.albrook'!.Start

map.npc[6] = DogBark
map.npc[8] = DogBark

-- called by map.start, map.npc[3], map.npc[17]
local _0b6a77=||do
	changeBackgroundPalette{func=1, color=7, intensity=3, 1, 15}
	for i=1,5 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 1, 15}
	end
end

-- only map332
local _0bcc80=||do
	dialog"Rumor has it that the power of magic still exists on Crescent Island."
end

-- only map.npc[17]
local _0bcfce=||do
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(2)
	dialog("[TERRA]: Funny, isn't it…\nI was used by the Empire…\neven had my thoughts ripped from me.[CLEAR]But here I am cooperating with the “enemy”…", {async=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	waitForDialogWindow()
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	dialog"LEO: People are people.\nNot all of us are like Kefka."
	objWaitFor(49)
	sleep(6/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(11/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[TERRA]: What…\n[PAUSE]what's with you?"
	sleep(5/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(3/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(6/15)
		objAction(objIndex, 33, false)
		sleep(6/15)
	end}
	dialog"LEO: I knew you were being used as a kind of biological weapon…[CLEAR]And because I didn't do anything about it, I'm no different than Kefka…"
	sleep(10/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(3/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(3/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objAction(objIndex, 34, true)
	end}
	sleep(1/2)
	dialog"[TERRA]: I'm the product of a human and an Esper…\n[PAUSE]Will I ever be able to love someone?"
	sleep(3/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: Of course!"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		sleep(5/15)
		objAction(objIndex, 32, false)
	end}
	dialog"[TERRA]: But…\n[PAUSE]I haven't felt that way yet…"
	objScript{objIndex=33, cb=|objIndex|do
		sleep(6/15)
		objAction(objIndex, 34, false)
	end}
	sleep(5/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(6/4)
	objScript{objIndex=33, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: You're just young.\n[PAUSE]…but I understand what you mean. [PAUSE]I understand only too well…"
	sleep(2)
	objSetSolid(33, false)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
		sleep(15/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objSetSolid(33, true)
	objSetVisible(33, false)
	deleteObj(33)
	sortObjects()
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(6/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	dialog"[TERRA]: But…\n[PAUSE]I want to know what love is…\nnow!"
	eventFlagSet(1288, true)
	createObj(30)
	sortObjects()
	objSetVisible(30, true)
	sleep(15/4)
	playSound(44)
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog"[TERRA]: Who is it?"
	sleep(6/4)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objAction(objIndex, 35, false)
	end}
	dialog"[SHADOW]: Thought I'd sleep out under the stars."
	sleep(1)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(6/15)
		objAction(objIndex, 35, false)
	end}
	dialog"[TERRA]: Did you hear…\n[PAUSE]…what we were just talking about?"
	objWaitFor(49)
	sleep(1)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	dialog"[SHADOW]: I didn't mean to overhear anything."
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog"[TERRA]: Umm…"
	objScript{objIndex=30, block=true, cb=|objIndex|do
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
	sleep(1/2)
	dialog"[SHADOW]: I can't help you.\nYou must look within for answers."
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
	end}
	dialog"[SHADOW]: [TERRA]."
	sleep(2)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog"[SHADOW]: In this world are many like me who've killed their emotions. Don't forget that."
	sleep(2)
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 6)
	end}
	objSetSolid(49, true)
	eventFlagSet(1286, true)
	createObj(29)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 13)
	end}
	objSetVisible(29, true)
	sortObjects()
	sleep(1)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
		sleep(21/15)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	sleep(2)
	playSong(43)
	sleep(5/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
	end}
	dialog("[LOCKE]: Urgh… [PAUSE]Uooh… [PAUSE]Argh…", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
		objAction(objIndex, 40, false)
	end}
	sleep(5/4)
	dialog("[LOCKE]: Ooh… [PAUSE]Ohhhhhhh…", {bottomOfScreen=true})
	sleep(6/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(3/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 23, false)
		sleep(2/15)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
	end}
	dialog("[LOCKE]: I think I'm gonna…", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	sleep(10/4)
	objSetSolid(30, false)
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 5)
	end}
	sleep(5/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	dialog("[LOCKE]: Not a word of this to anyone else, o shrouded one.", {bottomOfScreen=true})
	sleep(6/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(3/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 23, false)
		sleep(2/15)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
	end}
	dialog("[LOCKE]: I think I'm gonna…", {bottomOfScreen=true})
	fadeOut(2)
	waitForFade()
	eventFlagSet(1286, false)
	eventFlagSet(1297, true)
	eventFlagSet(1288, false)
	eventFlagSet(1287, true)
	eventFlagSet(1314, true)
	eventFlagSet(1299, false)
	eventFlagSet(1346, true)
	eventFlagSet(1381, true)
	setScreenLocked(false)
	sleep(1)
	playSong(58)
	sleep(1/2)
	setMap{mapIndex=0, dir=2, pos={0xc1, 0x9d}, async=true}
	worldScript{cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeToShip()
		objMove(objIndex, 1, 7)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 1, 7)
	end}
	setMap{mapIndex=332, zUpper=true, dir=2, pos={0x0e, 0x10}, noFadeIn=true, useStartEvent=true}
	objSetVisible(19, false)
	objSetVisible(33, false)
	deleteObj(33)
	deleteObj(19)
	sortObjects()
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 16)
		objSetDir(objIndex, 1)
	end}
	createObj(29)
	sortObjects()
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 14)
		objSetDir(objIndex, 1)
	end}
	objSetVisible(29, true)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 13)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetPos(objIndex, 11, 13)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 16)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 12)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 11, 15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetPos(objIndex, 13, 13)
		objSetDir(objIndex, 2)
	end}
	eventFlagSet(134, true)
	changeBackgroundPalette{func=7, color=6, intensity=3}
	_0b6a77()
	fadeIn(8)
	waitForFade()
end

map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(164) then
		setMap{mapIndex=324, dir=0, pos={0x2c, 0x1c}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=0, pos={0x2c, 0x1c}, useStartEvent=true}
	end
end

map.start=||do
	AlbrookStart()

	--_0bc88e
	if not eventFlagGet(164) and eventFlagGet(158) then
		for i=1,6 do
			changeBackgroundPalette{func=4, color=7, intensity=3}
		end
	end

	if eventFlagGet(155) then return end
	if not eventFlagGet(131) then
		objScript{objIndex=25, cb=|objIndex|do
			repeat
				sleep(15/15)
				objAction(objIndex, 34, false)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(2/15)
				objAction(objIndex, 34, false)
				sleep(2/15)
				objSetDir(objIndex, 3)
			until false
		end}
		if not eventFlagGet(135) then return end
		objScript{objIndex=23, cb=|objIndex|do
			objAction(objIndex, 9, true)
		end}
		return
	end
	--_0bc8d0
	playSong(58)
	setMapLayer{layer=1, x=1, y=5, w=24, h=5, data={30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30}}
	setMapLayer{layer=1, x=7, y=10, w=13, h=1, data={30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30}}
	setMapLayer{layer=1, x=10, y=11, w=2, h=2, data={206, 207, 222, 223}}
	setMapLayer{layer=1, x=10, y=17, w=2, h=2, data={135, 135, 30, 30}}
	setMapLayer{layer=1, x=16, y=17, w=2, h=2, data={135, 135, 30, 30}}
	setMapLayer{layer=1, x=20, y=17, w=2, h=2, data={135, 135, 30, 30}}
	setMapLayer{layer=1, x=9, y=19, w=16, h=4, data={30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30, 30}}
	setMapLayer{layer=2, x=10, y=16, w=12, h=1, data={9, 8, 92, 117, 118, 121, 9, 8, 92, 121, 9, 8}}
	setMapLayer{layer=2, x=12, y=9, w=2, h=2, data={244, 244, 244, 244}}
	setMapLayer{layer=2, x=2, y=10, w=5, h=3, data={244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244}}
	setMapLayer{layer=2, x=11, y=19, w=2, h=3, data={244, 244, 244, 244, 244, 244}}
	setMapLayer{layer=2, x=2, y=5, w=4, h=3, data={244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244, 244}}
	setMapLayer{layer=2, x=6, y=5, w=3, h=1, data={244, 244, 244}}
	setMapLayer{layer=2, x=13, y=5, w=2, h=1, data={244, 244}}
	setMapLayer{layer=2, x=17, y=5, w=2, h=3, data={244, 244, 244, 244, 244, 244}}
	setMapLayer{layer=2, x=8, y=9, w=1, h=1, data={244}}
	setMapLayer{layer=2, x=22, y=8, w=1, h=1, data={244}}
	setMapLayer{layer=2, x=17, y=9, w=1, h=1, data={244}}
	setMapLayer{layer=2, x=20, y=10, w=5, h=1, data={244, 244, 244, 244, 244}}
	setMapLayer{layer=2, x=9, y=21, w=1, h=2, data={244, 244}}
	setMapLayer{layer=2, x=16, y=22, w=1, h=1, data={244}}
	setMapLayer{layer=2, x=21, y=21, w=4, h=2, data={244, 244, 244, 244, 244, 244, 244, 244}}
	setMapLayer{layer=3, x=2, y=5, w=23, h=5, data={7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7}}
	setMapLayer{layer=3, x=6, y=10, w=19, h=2, data={7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15, 15}}
	setMapLayer{layer=3, x=9, y=18, w=16, h=5, data={4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7, 7}}
	refreshMapLayerChanges()
	if not eventFlagGet(134) then
		for i=1,8 do
			changeBackgroundPalette{func=4, color=6, intensity=3, 16, 119}
		end
		return
	end
	--_0bcb6b

	_0b6a77()

	objScript{objIndex=30, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
end

map.touch[2]=||do
	setCharSwitchFlags(0xde)
	if eventFlagGet(157) or not eventFlagGet(427) then return end
	partySetChars(0, 1, 11, 255)
	sortObjects()
	SetPartyForCharFlag()
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(2/15)
		objAction(objIndex, 26, false)
		sleep(2/15)
		objAction(objIndex, 25, false)
		sleep(2/15)
		objAction(objIndex, 26, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 8)
	end}
	objSetVisible(11, false)
	charSetParty(11, 0)
	eventFlagSet(763, false)
	sleep(1/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	dialog"[TERRA]: …\nWhere's [GAU]…? [PAUSE]\n[LOCKE]: He hates ships.\n[PAUSE]We must…leave him behind!"
	objSetSolid(0, false)
	objSetSolid(1, false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(1591, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.touch[3]=||do
	setCharSwitchFlags(0xde)
	if eventFlagGet(157) or not eventFlagGet(427) then return end
	partySetChars(0, 1, 11, 255)
	sortObjects()
	SetPartyForCharFlag()
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(2/15)
		objAction(objIndex, 26, false)
		sleep(2/15)
		objAction(objIndex, 25, false)
		sleep(2/15)
		objAction(objIndex, 26, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 8)
	end}
	objSetVisible(11, false)
	charSetParty(11, 0)
	eventFlagSet(763, false)
	sleep(1/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	dialog"[TERRA]: …\nWhere's [GAU]…? [PAUSE]\n[LOCKE]: He hates ships.\n[PAUSE]We must…leave him behind!"
	objSetSolid(0, false)
	objSetSolid(1, false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(1591, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end
map.npc[10]=||do
	dialog"Stay clear of the engine room. It's dangerous."
end
map.npc[9]=||do
	dialog"General Leo's holding a meeting."
end
map.npc[0]=||do
	if eventFlagGet(134) then return _0bcc80() end
	dialog"The Magitek Armor's being refurbished."
end
map.npc[2]=||do
	dialog"Once we find an Esper, we'll be able to restore peace!"
end

map.npc[1]=||do
	if eventFlagGet(134) then
		dialog"We're almost to Crescent Island."
	else
		dialog("General Leo's waiting for you.", {bottomOfScreen=true})
	end
end
map.npc[16]=||do
	if eventFlagGet(134) then return map.npc[2]() end
	dialog"Stay clear of the engine room. It's dangerous."
end
map.npc[15]=||do
	if eventFlagGet(134) then return _0bcc80() end
	dialog"Stay clear of the engine room. It's dangerous."
end

map.npc[3]=||do
	if eventFlagGet(135) then
		--_0bce36
		dialog"LEO: Right…let's go."
		eventFlagSet(131, true)
		eventFlagSet(1346, false)
		eventFlagSet(1299, false)
		eventFlagSet(1286, true)
		fadeOut(4)
		fadeOutSong(10)
		waitForFade()
		sleep(3/4)
		playSong(58)
		eventFlagSet(460, true)
		sleep(1/2)
		setMap{mapIndex=0, dir=2, pos={0x8a, 0xce}, async=true}
		worldScript{cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			changeToShip()
			objMove(objIndex, 2, 7)
			objMove(objIndex, 1, 6)
			objMove(objIndex, 2, 7)
			objMove(objIndex, 1, 7)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 7)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 7)
			objMove(objIndex, 1, 6)
		end}
		setMap{mapIndex=332, zUpper=true, dir=0, pos={0x0a, 0x0e}, noFadeIn=true, useStartEvent=true}
		objSetVisible(49, false)
		sortObjects()
		changeBackgroundPalette{func=7, color=6, intensity=3}
		_0b6a77()
		setScreenLocked(true)
		sleep(2)
		eventFlagSet(1346, true)
		createObj(16)
		createObj(18)
		sortObjects()
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetPos(objIndex, 13, 12)
			objSetDir(objIndex, 2)
		end}
		objSetVisible(16, true)
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetPos(objIndex, 9, 13)
			objSetDir(objIndex, 3)
		end}
		objSetVisible(18, true)
		fadeIn(8)
		waitForFade()
		objScript{objIndex=18, block=true, cb=|objIndex|do
			sleep(10/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 25, false)
			sleep(1/15)
			objAction(objIndex, 26, false)
			sleep(8/15)
			objSetDir(objIndex, 2)
		end}
		dialog"SOLDIER: All systems A-O-K."
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(3/15)
			objAction(objIndex, 34, true)
			sleep(3/15)
			objSetDir(objIndex, 1)
			sleep(9/15)
			objSetDir(objIndex, 2)
		end}
		dialog"LEO: We should arrive tomorrow morning. Why not rest until then?"
		for i=1,2 do
			objScript{objIndex=27, cb=|objIndex|do
				objAction(objIndex, 33, false)
				sleep(1/15)
				objSetDir(objIndex, 0)
				sleep(1/15)
			end}
			objScript{objIndex=29, block=true, cb=|objIndex|do
				objAction(objIndex, 33, false)
				sleep(1/15)
				objSetDir(objIndex, 0)
				sleep(1/15)
			end}
		end
		objSetSolid(29, false)
		objSetSolid(27, false)
		objScript{objIndex=29, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 8)
		end}
		objScript{objIndex=27, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 8)
		end}
		sleep(5/4)
		fadeOut(4)
		waitForFade()
		objWaitFor(29)
		objWaitFor(27)
		sleep(3/4)
		eventFlagSet(1286, false)
		eventFlagSet(1287, true)
		eventFlagSet(1346, false)
		charSetParty(1, 0)
		sortObjects()
		objSetSolid(29, true)
		objSetSolid(27, true)
		objSetVisible(49, true)
		partySetChars(0, 255, 255, 255)
		sortObjects()
		updateParty()
		setMap{mapIndex=332, dir=2, pos={0x0c, 0x10}, noFadeIn=true, useStartEvent=true, async=true}
		sleep(2)
		fadeIn(8)
		waitForFade()
		setScreenLocked(false)
		return
	end

	if eventFlagGet(133) then
		--_0bce32
		dialog("LEO: Please, get some rest.", {bottomOfScreen=true})
		return
	end

	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(1314, true)
	createObj(20)
	sortObjects()
	createObj(21)
	sortObjects()
	createObj(22)
	sortObjects()
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	sortObjects()
	dialog("LEO: There you are. Another of the Empire's generals, and a person I hired in town will be traveling with us.", {bottomOfScreen=true})

	if eventFlagGet(434) then
		--_0bccbc
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 2)
			objSetDir(objIndex, 0)
		end}
	elseif eventFlagGet(432) then
		--_0bccc8
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
	elseif eventFlagGet(433) then
		--_0bccd3
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
	end

	--_0bcce1
	SetPartyForCharFlag()
	partySetChars(1, 0, 255, 255)
	sortObjects()
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		sleep(3/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	if not eventFlagGet(11) then
		--_0bcd24
		fadeOutSong(16)
		waitForSPC(3)
		playSong(135)
		eventFlagSet(154, true)
		sleep(1)
		dialog("I've forsaken the world.\nSome people call me.", {bottomOfScreen=true})
		objSetVisible(16, false)
		objSetVisible(18, false)
		objSetVisible(25, false)
		objSetVisible(19, false)
		objSetVisible(20, false)
		objSetVisible(22, false)
		objSetVisible(0, false)
		objSetVisible(1, false)
		sortObjects()
		_0ad00f()
		setScreenLocked(true)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objDisableAnimation(objIndex)
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 1)
		end}
		sleep(1)
		dialog("He owes allegiance to no one, \nand will do anything for money.\nHe comes and goes like the wind…", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		charResetStats(3, 3)
		createObj(3)
		objSetSprite(3, 3)
		objSetPal(3, 4)
		sortObjects()
		charSetName(3, 3)
		charNameChange(3)
		playSong(7)
		eventFlagSet(11, true)
		changeBackgroundPalette{func=5, color=7, intensity=0}
		fadeIn(16)
		sleep(2)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 0, 1)
			objEnableAnimation(objIndex)
		end}
		_0ad015()
		objSetVisible(16, true)
		objSetVisible(18, true)
		objSetVisible(25, true)
		objSetVisible(19, true)
		objSetVisible(22, true)
		objSetVisible(20, true)
		objSetVisible(0, true)
		objSetVisible(1, true)
		sortObjects()
		setScreenLocked(false)
		fadeOutSong(21)
		waitForSPC(3)
		deleteObj(3)
		sortObjects()
		fadeInPrevSong(32)
		eventFlagSet(154, false)
	end
	if eventFlagGet(295) then return end
	--_0bcd99
	dialog("LEO: Let me introduce.\nGeneral [CELES]…and [SHADOW].", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	dialog("LEO: Is something wrong? [PAUSE]\n[LOCKE]: No…", {bottomOfScreen=true})
	sleep(3/4)
	dialog("LEO: Our departure isn't till tomorrow. I've arranged some lodging for you.", {bottomOfScreen=true})
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("LEO: Please, get some rest.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			sleep(15/15)
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
		until false
	end}
	sleep(3/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("[TERRA]: [CELES]… [PAUSE]\n[CELES]: ……", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
	end}
	objSetVisible(20, false)
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(8/15)
	end}
	dialog("[LOCKE]: [CELES]…", {bottomOfScreen=true})
	objSetSolid(0, false)
	objSetSolid(1, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	eventFlagSet(132, true)
	eventFlagSet(133, true)
	eventFlagSet(1314, false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
end

map.npc[5]=||do
	dialog"[SHADOW]: I'm working for the Empire. But don't worry…\nI'm not going to garrote you!"
end
map.npc[7]=map.npc[14]:=||do
	dialog"[SHADOW]: You kids stay out of trouble now, you hear?"
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
end

map.npc[17]=||do
	playSong(5)
	setScreenLocked(true)
	dialog"LEO: You all right?"
	sleep(1/2)
	if eventFlagGet(433) then
		--_0bcf1c
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(2/15)
			objSetDir(objIndex, 1)
			sleep(2/15)
			objAction(objIndex, 34, true)
			sleep(2/15)
			objSetDir(objIndex, 1)
		end}
		sleep(1)
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			sleep(3/15)
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
		end}
		dialog"LEO: Looks like you're feeling better…"
		sleep(3/4)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
	elseif eventFlagGet(432) then
		--_0bcf4a
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
		end}
		sleep(1)
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			sleep(3/15)
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 0)
		end}
		dialog"LEO: Looks like you're feeling better…"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
	elseif eventFlagGet(435) then
		--_0bcf77
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
		end}
		sleep(1)
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			sleep(3/15)
			objAction(objIndex, 35, false)
		end}
		dialog"LEO: Looks like you're feeling better…"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 1)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
	elseif eventFlagGet(434) then
		--_0bcfa0
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1)
		objScript{objIndex=33, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			sleep(3/15)
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 1)
		end}
		dialog"LEO: Looks like you're feeling better…"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
	end
	if not eventFlagGet(295) then return _0bcfce() end
end

map.npc[18]=||do
	if eventFlagGet(137) then
		dialog"LEO: [TERRA], we'll continue yesterday's conversation later…"
	else
		dialog"LEO: We're almost at Crescent Island. When we disembark, we'll split into two groups.[CLEAR][CELES] and I will form one group. [TERRA], you go with [LOCKE] and [SHADOW].[CLEAR]If you spot the Espers, report at once!"
		eventFlagSet(137, true)
		objScript{objIndex=34, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
	end
end

map.npc[13]=||do
	objScript{objIndex=32, cb=|objIndex|do
		sleep(64/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
	end}
	dialog"[LOCKE]: Let's go."
	sleep(3/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[LOCKE]: [SHADOW]!"
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	DogBark()
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	dialog"[CELES]: Hey…[LOCKE]…"
	dialog("[CELES]: Um, I…", {async=true})
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 3, false)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	waitForDialogWindow()
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(6/4)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("[LOCKE]: Come on.", {bottomOfScreen=true})
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	objSetSolid(29, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 8)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 8)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 8)
	end}
	sleep(1/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 9, true)
	end}
	sleep(1)
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		sleep(6/15)
		objAction(objIndex, 35, false)
		sleep(10/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 8)
	end}
	sleep(1)
	fadeOut(3)
	waitForFade()
	objSetSolid(49, true)
	charSetParty(1, 1)
	createObj(3)
	charSetParty(3, 1)
	sortObjects()
	eventFlagSet(739, true)	-- charInit_shadow
	objSetFullHPMP(3)

	ShadowJoined()

	objStatusAnd(3, 0x4000)
	objIncHP(3, math.huge)
	objIncMP(3, math.huge)
	_0acfbd()
	setScreenLocked(false)
	objSetSolid(29, true)
	objSetSolid(21, true)
	objSetSolid(22, true)
	eventFlagSet(1286, false)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1297, false)
	eventFlagSet(1299, false)
	eventFlagSet(1314, false)
	eventFlagSet(1346, false)
	eventFlagSet(1381, false)
	battleFlagSet(75, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	setMap{mapIndex=0, dir=2, pos={0xe1, 0xa1}, async=true}
	worldScript{cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeToShip()
		objMove(objIndex, 1, 6)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 0, 1)
		eventFlagSet(460, false)
		setMap{mapIndex=0, dir=0, pos={0xe8, 0x96}, async=true}
		endScript()
	end}
end

return map
