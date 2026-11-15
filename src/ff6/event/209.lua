local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map209_ ----------------
-- Jidoor: Owzer's House

local commonEvents = require 'ff6.event.common'
local _0b2caa = commonEvents!._0b2caa
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0ad015 = commonEvents!._0ad015
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local _0ac7fe = commonEvents!._0ac7fe
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local SetCharFlagForDir = commonEvents!.SetCharFlagForDir

local jidoorEvents = require 'ff6.event.jidoor'
local InitSong = jidoorEvents!.InitSong
local _0b4928 = jidoorEvents!._0b4928
local _0b46d7 = jidoorEvents!._0b46d7

-- only called by map209
local _0b488c=||do
	setMapLayer{layer=1, x=116, y=16, w=1, h=1, data={33}, refresh=true}
end

-- only called by map209
local _0b4728=||do
	setMapLayer{layer=1, x=98, y=26, w=3, h=4, data={223, 52, 220, 239, 242, 236, 239, 5, 236, 108, 21, 104}}
	setMapLayer{layer=2, x=98, y=26, w=3, h=4, data={0, 0, 0, 0, 249, 0, 0, 188, 0, 138, 218, 138}}
	refreshMapLayerChanges()
end

map.touch[8]=||do
	if eventFlagGet(595)
	or not eventFlagGet(435)
	or not eventFlagGet(164)
	or eventFlagGet(579)
	or (not eventFlagGet(607) and not eventFlagGet(374))
	then
		return
	end

	dialog("\n\n[TAB 7]Stay…away…\n[KEYPRESS 6][KEYPRESS][END]\n", {async=true,hideBG=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objEnableAnimation(objIndex)
		objMove(objIndex, 1, 1)
	end}
	_0b488c()
	eventFlagSet(586, true)
end

map.touch[0]=||do
	if not eventFlagGet(432)
	or not eventFlagGet(436)
	or eventFlagGet(594)
	then
		return
	end
	if not eventFlagGet(164)
	or (not eventFlagGet(607) and not eventFlagGet(374))
	then
		--_0b482c
		if eventFlagGet(432) and eventFlagGet(436) then
			dialog("\n   Picture of a lovely lady.", {bottomOfScreen=true})
		end
		return
	end
	dialog("\n   Picture of a lovely lady.", {bottomOfScreen=true})
	playSound(61)
	flashScreenColor(32)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	eventBattle{eventBattleOptionsIndex=146, background=32}
	PostBattle()
	_0b4728()
	playSound(45)
	fadeIn()
	eventFlagSet(594, true)
	eventFlagSet(1197, true)
	eventFlagSet(1198, true)
	eventFlagSet(1199, true)
	eventFlagSet(1200, true)
end

map.touch[1]=||do
	if not eventFlagGet(432)
	or not eventFlagGet(436)
	then
		return
	end
	if eventFlagGet(595)
	or eventFlagGet(342)
	or not eventFlagGet(164)
	or (not eventFlagGet(607) and not eventFlagGet(374))
	then
		--_0b4838
		if eventFlagGet(432) and eventFlagGet(436) then
			dialog("\n    A still-life of flowers.[CLEAR]\n    They almost look alive…", {bottomOfScreen=true})
		end
		return
	end
	dialog("\n    A still-life of flowers.[CLEAR]\n    They almost look alive…", {bottomOfScreen=true})
	playSound(61)
	flashScreenColor(32)
	eventBattle{eventBattleOptionsIndex=147, background=32}
	PostBattle()
	eventFlagSet(342, true)
	fadeIn()
end

map.touch[2]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	dialog("\n[TAB 5]This looks ancient…[END]", {bottomOfScreen=true})
end

map.touch[3]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	dialog("\n[TAB 6]Ah! Some armor.[END]", {bottomOfScreen=true})
end

map.touch[4]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	dialog("\n[TAB 8]A lamp, maybe?[END]", {bottomOfScreen=true})
end

map.touch[6]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	dialog("\n  Looks like a treasure chest.", {bottomOfScreen=true})
end

map.touch[5]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	dialog("\n    Picture of an old urn.", {bottomOfScreen=true})
end

local _0b48b3

local _0b4907=||do
	if eventFlagGet(505) then return _0b48b3() end
	dialog"Something's happening to me.\nIt started when I had that picture painted…[CLEAR]And I've started hearing odd noises coming from downstairs."
	eventFlagSet(505, true)
	dialog"\n    The diary ends here."
	eventFlagSet(501, false)
	eventFlagSet(502, false)
	eventFlagSet(503, false)
	eventFlagSet(504, false)
	eventFlagSet(505, false)
end
local _0b48f2=||do
	if eventFlagGet(504) then return _0b4907() end
	dialog"I invited over an artist from Kohlingen. About as talented as a bucket…"
	eventFlagSet(504, true)
	dialog"[PROMPT] (Read the next page.)\n[PROMPT] (Read it later.)"
	return callForDialogResult(assert(_0b4907), assert(Return))
	-- callForDialogResult is really gotoForDialogResult, so...
	--return _0b4907()
end
local _0b48dd=||do
	if eventFlagGet(503) then return _0b48f2() end
	dialog"Bought a new stairway lamp at the Item Shop. Expensive, but one flip of the switch and everything's bright and cheery."
	eventFlagSet(503, true)
	dialog"[PROMPT] (Read the next page.)\n[PROMPT] (Read it later.)"
	return callForDialogResult(assert(_0b48f2), assert(Return))
	-- callForDialogResult is really gotoForDialogResult, so...
	--return _0b48f2()
end
local _0b48c8=||do
	if eventFlagGet(502) then return _0b48dd() end
	dialog"An artist came from Zozo today. He wanted me to see his work. What a waste of time."
	eventFlagSet(502, true)
	dialog"[PROMPT] (Read the next page.)\n[PROMPT] (Read it later.)"
	return callForDialogResult(assert(_0b48dd), assert(Return))
	-- callForDialogResult is really gotoForDialogResult, so...
	--return _0b48dd()
end

-- declared above
_0b48b3=||do
	if eventFlagGet(501) then return _0b48c8() end
	dialog"Just spent an absolute fortune. It's my largest painting yet,\nso I won't be able to put it with the others.[CLEAR]I'll decide later where to display it."
	eventFlagSet(501, true)
	dialog"[PROMPT] (Read the next page.)\n[PROMPT] (Read it later.)"
	return callForDialogResult(assert(_0b48c8), assert(Return))
	-- callForDialogResult is really gotoForDialogResult, so...
	--return _0b48c8()
end

map.touch[10]=||do
	if not eventFlagGet(432)
	or not eventFlagGet(436)
	or not eventFlagGet(586)
	then
		return
	end

	if eventFlagGet(501) then return _0b48b3() end
	stopTimer(0)
	dialog"It's Owzer's diary…[CLEAR]Read it?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(assert(_0b48b3), assert(Return))
end

map.touch[9]=||do
	if not eventFlagGet(164)
	or eventFlagGet(595)
	or not eventFlagGet(432)
	or not eventFlagGet(436)
	then
		return
	end
	playSound(150)
	if eventFlagGet(593) then
		eventFlagSet(579, false)
		sleep(1/4)
		_0b4928()
		eventFlagSet(593, false)
	else
		eventFlagSet(579, true)
		sleep(1/4)
		changeBackgroundPalette{func=7, color=7, intensity=3}
		stopTimer(0)
		eventFlagSet(593, true)
	end
end

map.touch[7]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	if not eventFlagGet(164) then
		dialog("\n   Looks awfully familiar…", {bottomOfScreen=true})
		return
	end
	--_0b4b62
	if not eventFlagGet(474) then
		if not eventFlagGet(506) then
			dialog("\n  Emperor Gestahl's portrait.", {bottomOfScreen=true})
			eventFlagSet(506, true)
			return
		--_0b4b74
		elseif eventFlagGet(164) then
			playSound(27)
			dialog("\n[TAB 10]Received the\n[TAB 6]“Emperor's Letter.”[CLEAR]\nThe letter reads as follows:[CLEAR]\nThe treasure is hidden where the mountains form a star…[END][RELM]", {bottomOfScreen=true})
			eventFlagSet(474, true)
			return
		end
	end
	--_0b4b82
	dialog("\n  Emperor Gestahl's portrait.", {bottomOfScreen=true})
end

map.start=||do
	if not eventFlagGet(164) then
		if not eventFlagGet(438) then
			objScript{objIndex=16, cb=|objIndex|do
				repeat
					objMove(objIndex, 1, 1)
					objMove(objIndex, 3, 1)
				until false
			end}
		end
		if not eventFlagGet(374) then goto _0b5f2e end
	end
	deleteObj(17)
	objSetVisible(17, false)
	sortObjects()
	if not eventFlagGet(607) and not eventFlagGet(374) then goto _0b5f40 end
	eventFlagSet(1160, true)
	if eventFlagGet(595) then goto _0b5f40 end
	changeBackgroundPalette{func=7, color=7, intensity=3}
	changeSpritePalette{func=7, color=7, intensity=3}
	_0b4928()
	eventFlagSet(1159, true)
	eventFlagSet(1167, true)
	eventFlagSet(1168, true)
	eventFlagSet(1169, true)
::_0b5f2e::
	if eventFlagGet(586) then
		_0b488c()
	end
	if eventFlagGet(593) then
		changeBackgroundPalette{func=7, color=7, intensity=3}
	end
::_0b5f40::
	if eventFlagGet(594) then
		_0b4728()
	end
	_0b2caa()
	if eventFlagGet(595) then
		eventFlagSet(1197, false)
		eventFlagSet(1198, false)
		eventFlagSet(1199, false)
		eventFlagSet(1200, false)
		_0b46d7()
	end
	InitSong()
end

map.npc[0]=||do
	dialog"IMPRESARIO: Maria!?"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetSpeed(objIndex, 2)
	end}
	SetCharFlagForDir()
	charSwitch{
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 3)
			end}
		end},
		{1, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
			end}
		end},
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 3)
			end}
		end},
	}
	SetPartyForCharFlag()
	partySetChars(6, 255, 255, 255)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	for i=1,2 do _0ac7fe() end
	dialog"[CELES]: Are you talking to me?"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog"IMPRESARIO: Sorry…my mistake.\nWow, you could pass for Maria in a heartbeat! Hoo boy, now I really am in trouble."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	dialog"[CELES] looks just like Maria…?"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	for i=1,3 do _0ac7fe() end
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 37, false)
	end}
	sleep(2)
	objSetSolid(49, false)
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(2/4)
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(815, false)
	eventFlagSet(817, true)
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
end

local map200_npc0 = require 'ff6.event.200'.npc![0]

map.npc[1]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(422) then return map200_npc0() end
	dialog"You're the spittin' image of Maria! Huh? Haven't heard of her? She's a famous opera singer!"
end


map.npc[2]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
	end}
	MoveToFaceUpAtNPC()
	dialog"That PERSON dropped it off."
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 2)
	end}
	dialog("MASTER: He's the director of the operas here. Everyone just calls him “Impresario.”[CLEAR]He's been in a tizzy ever since that letter arrived.", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
		sleep(4/15)
		objAction(objIndex, 28, false)
	end}
	objSetVisible(18, false)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	SetPartyForCharFlag()
	partySetChars(1, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 0)
			sleep(4/15)
			objAction(objIndex, 33, false)
			sleep(4/15)
		until false
	end}
	fadeOutSong(128)
	dialog"My Dear Maria,\nI want you for my wife.\nI'm coming for you…\n[TAB 6]The Wandering Gambler[END]"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	dialog("[LOCKE]: Who's this “Wandering…”? what's-his-name?[CLEAR]MASTER: You born on a farm, son?", {bottomOfScreen=true})
	playSong(16)
	eventFlagSet(460, true)
	charSetName(9, 9)
	objSetSprite(9, 9)
	objSetPal(9, 4)
	objStatusAnd(9, 0x4008)
	objIncHP(9, math.huge)
	setMap{mapIndex=10, zUpper=true, dir=2, pos={0x12, 0x06}, noFadeIn=true}
	setScreenLocked(true)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	createObj(9)
	objSetVisible(9, true)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 6)
		objSetDir(objIndex, 3)
	end}
	fadeIn()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
	end}
	_0ad00f()
	sleep(1)
	dialog("A blackjack-playing, world-traveling, casino-dwelling free spirit…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	charNameChange(9)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn()
	sleep(1)
	_0ad015()
	sleep(1)
	eventFlagSet(817, false)
	setMap{mapIndex=209, zUpper=true, dir=0, pos={0x76, 0x18}, noFadeIn=true}
	eventFlagSet(460, false)
	setScreenLocked(false)
	deleteObj(9)
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
	objScript{objIndex=50, cb=|objIndex|do
		objSetPos(objIndex, 119, 25)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 117, 25)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetPos(objIndex, 118, 25)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 118, 22)
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
	dialog("That's [SETZER], owner of the world's only airship.", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[CELES]: If we could get that airship, we'd make the Empire in no time.[CLEAR][LOCKE]: Let's set up a meeting…with [SETZER]…"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	PartyHideAllExceptLeaderAndGiveUserControl()
	PartySetSolid()
	eventFlagSet(832, true)
	eventFlagSet(833, false)
	eventFlagSet(270, true)
end

return map
