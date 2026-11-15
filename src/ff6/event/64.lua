local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map64_ ----------------
-- Figaro Castle: Engine Room

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.npc[10]=||do
	setMapLayer{layer=1, x=29, y=5, w=1, h=2, data={6, 22}, refresh=true}
	MoveToFaceUpAtNPC()
	SetPartyForCharFlag()
	partySetChars(6, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
	end}
	dialog("GERAD: Here's the problem…\nWhat a mess…[CLEAR]Boss! What're we gonna do? Our treasure's stored in the room back there!", {bottomOfScreen=true})
	objScript{objIndex=27, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objAction(objIndex, 10, false)
	end}
	dialog"GERAD: You guys get in there while I keep this thing busy!\n“But boss! That's dangerous!”[CLEAR]GERAD: Get going!"
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objSetVisible(objIndex, false)
	end}
	sleep(1)
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
	end}
	dialog"[CELES]: [EDGAR]!"
	sleep(10/4)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		sleep(2/15)
		objAction(objIndex, 36, false)
	end}
	dialog"[EDGAR]: What're ya waiting for, [CELES]?[CLEAR]Give me a hand!![CLEAR][CELES]: [EDGAR]!\nIt IS you!"
	deleteObj(16)
	deleteObj(17)
	deleteObj(18)
	deleteObj(19)
	deleteObj(20)
	deleteObj(21)
	deleteObj(22)
	deleteObj(23)
	deleteObj(24)
	deleteObj(25)
	createObj(4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 8)
	end}
	objSetFullHPMP(4)
	objIncHP(4, math.huge)
	objIncMP(4, math.huge)
	objStatusAnd(4, 0x0000)
	eventFlagSet(756, true)	-- charAvail_edgar
	charSetParty(4, 1)
	objOptEquip(4)
	eventBattle{eventBattleOptionsIndex=84, background=55}
	PostBattle()
	charSwitch{
		{5, ||do
			partySetChars(6, 5, 255, 255)
		end},
	}
	fadeIn()
	waitForFade()
	sleep(3/4)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	dialog"[CELES]: Why the stupid farce?[CLEAR][EDGAR]: Well, I heard that Figaro had had an accident.\nI wanted to help, but didn't know where to look.[CLEAR]Then I heard that those idiots had escaped from the prison.[CLEAR][CELES]: You needed to use them…[CLEAR][EDGAR]: Bingo.\nI had to wait until they led me to their secret cave.[CLEAR][CELES]: Amazing, considering that you threw most of 'em in jail to begin with!"
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	setCharSwitchFlags(0xde)
	charSwitch{
		{5, ||do
			dialog"[SABIN]: Don't treat us like strangers anymore!"
		end},
	}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
		objAction(objIndex, 27, false)
		sleep(10/15)
		objAction(objIndex, 31, false)
		sleep(4/15)
		objAction(objIndex, 35, false)
	end}
	dialog("[EDGAR]: Uh, oh…!\nLet's hide!", {bottomOfScreen=true})
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 3, 2)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 9, false)
	end}
	sleep(6/4)
	setMapLayer{layer=1, x=29, y=5, w=1, h=2, data={6, 22}, refresh=true}
	playSound(44)
	createObj(27)
	objSetVisible(27, true)
	createObj(28)
	objSetVisible(28, true)
	createObj(29)
	objSetVisible(29, true)
	createObj(30)
	objSetVisible(30, true)
	sortObjects()
	objScript{objIndex=27, cb=|objIndex|do
		objSetPos(objIndex, 29, 5)
		objMove(objIndex, 2, 7)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	objScript{objIndex=28, cb=|objIndex|do
		objSetPos(objIndex, 29, 5)
		objMove(objIndex, 2, 6)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 29, 5)
		objMove(objIndex, 2, 5)
	end}
	sleep(1/4)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 5)
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 0)
	end}
	dialog("Boss! ……?\nBoss?", {bottomOfScreen=true})
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	dialog("Must have been eaten by that thing…", {bottomOfScreen=true})
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	dialog"It wasn't even much of a monster…[CLEAR]Well, let's go…"
	local _0a6b88=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end
	objScript{objIndex=27, cb=_0a6b88}
	objScript{objIndex=28, cb=_0a6b88}
	objScript{objIndex=29, cb=_0a6b88}
	objScript{objIndex=30, cb=_0a6b88}
	sleep(3/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	setScreenLocked(false)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	sleep(6/4)
	dialog"“You don't want that treasure back…?”\n[EDGAR]: It's completely worthless.[CLEAR]Besides, Kefka's the one we need to worry about.\nThose guys haven't committed any serious crimes…[CLEAR][CELES]: Come on, let's go…"
	charSwitch{
		{5, ||do
			objScript{objIndex=50, cb=|objIndex|do
				objAction(objIndex, 9, true)
				sleep(2/15)
				objAction(objIndex, 15, true)
				sleep(2/15)
				objAction(objIndex, 9, true)
				sleep(2/15)
				objAction(objIndex, 15, true)
				sleep(6/15)
				objAction(objIndex, 10, true)
			end}
			sleep(1/2)
			dialog"[SABIN]: There's only one little problem, eh, brother!"
		end},
	}
	playSong(10)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(6/4)
	PartySetNotSolid()
	objSetSolid(26, false)
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	eventFlagSet(1008, false)
	eventFlagSet(1009, false)
	eventFlagSet(1010, false)
	eventFlagSet(898, false)
	eventFlagSet(919, false)
	eventFlagSet(897, true)
	eventFlagSet(198, true)
	eventFlagSet(460, true)
	deleteObj(26)
	PartyHideAllExceptLeaderAndGiveUserControl()
end

map.start=||do
	if eventFlagGet(438) then return end
	if not eventFlagGet(1008) then return end

	local cb=|addr||objIndex|do
		if addr == '_0aeaf8' then goto _0aeaf8 end
::_0aeafe::
		while math.random() < .5 do
			sleep(4/15)
		end
::_0aeaf8::
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 4)
		goto _0aeafe
	end
	objScript{objIndex=16, cb=cb'_0aeaf8'}
	objScript{objIndex=21, cb=cb'_0aeafe'}

	local cb=|addr||objIndex|do
		if addr == '_0aeb0c' then goto _0aeb0c end
::_0aeb16::
		while math.random() < .5 do
			sleep(2/15)
		end
::_0aeb0c::
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 1)
		sleep(4/15)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		goto _0aeb16
	end
	objScript{objIndex=17, cb=cb'_0aeb0c'}
	objScript{objIndex=22, cb=cb'_0aeb16'}

	local cb=|addr||objIndex|do
		if addr == '_0aeb24' then goto _0aeb24 end
::_0aeb2f::
		while math.random() < .5 do
			sleep(1/15)
		end
::_0aeb24::
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 3)
		goto _0aeb2f
	end
	objScript{objIndex=18, cb=cb'_0aeb24'}
	objScript{objIndex=23, cb=cb'_0aeb2f'}

	local cb=|addr||objIndex|do
		if addr == '_0aeb3d' then goto _0aeb3d end
::_0aeb4b::
		while math.random() < .5 do
			sleep(4/15)
		end
::_0aeb3d::
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		goto _0aeb4b
	end
	objScript{objIndex=19, cb=cb'_0aeb3d'}
	objScript{objIndex=24, cb=cb'_0aeb4b'}

	local cb=|addr||objIndex|do
		if addr == '_0aeb59' then goto _0aeb59 end
::_0aeb66::
		while math.random() < .5 do
			sleep(4/15)
		end
::_0aeb59::
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 6)
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		goto _0aeb66
	end
	objScript{objIndex=20, cb=cb'_0aeb59'}
	objScript{objIndex=25, cb=cb'_0aeb66'}
end

return map
