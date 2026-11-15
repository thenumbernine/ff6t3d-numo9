local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map208_ ----------------
-- Jidoor: Chadarnook's Room

local commonEvents = require 'ff6.event.common'
local _0b2dfa = commonEvents!._0b2dfa
local _0b2caa = commonEvents!._0b2caa
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local CountParty = commonEvents!.CountParty

local _0b4928 = require 'ff6.event.jidoor'!._0b4928

map.start=||do
	if not eventFlagGet(595) then
		playSong(55)
		objScript{objIndex=19, cb=|objIndex|do
			repeat
				repeat
					objAction(objIndex, 27, false)
					sleep(3/15)
					objAction(objIndex, 28, false)
					sleep(3/15)
				until math.random() < .5
				objAction(objIndex, 33, false)
				sleep(12/15)
			until false
		end}
		_0b4928()
	end
	changeMapPalette(14, 18)
	if eventFlagGet(595) then
		playSong(15)
		changeBackgroundPalette{func=7, color=7, intensity=3}
	end
	_0b2caa()
	_0b2dfa()
end

map.touch[1]=||do
	if not eventFlagGet(595) or eventFlagGet(576) then return end
	dialog("[RELM]: The stone.!\nWon't you take the stone?!", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
end

map.npc[4]=||do
	if not eventFlagGet(432) then return end
	if eventFlagGet(595) then
		if not eventFlagGet(576) then
			dialog("Where is the stone…?[CLEAR]OWZER: The stone? [PAUSE]\nOver on that bookshelf.", {bottomOfScreen=true})
		else
			dialog"OWZER: [RELM]…\nPlease, come back soon…\ncough…wheeze."
		end
		return
	end
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 2)
	end}
	sleep(1)
	dialog("OWZER: P…please. [PAUSE]\nHelp that painting!![CLEAR]“The painting!?”[CLEAR]OWZER: It's…there's a monster hiding in my prized painting of a goddess…\n“A monster?!”[CLEAR]OWZER: Yes…\nAnd now it's nearly impossible to get it to show itself…", {bottomOfScreen=true})
	flashScreenColor(224)
	dialog("[RELM]: Ahhhhh!![CLEAR]OWZER: [RELM]!\nWe can't attack this masterpiece! It would be inexcusable!", {bottomOfScreen=true})
	dialog("CHADARNOOK: G'fu, fu, fu… [PAUSE]\nWho're these numbskulls?[CLEAR]No one…NO ONE…is going to remove me from this fine new painting!!", {bottomOfScreen=true})
	eventBattle{eventBattleOptionsIndex=86, background=32, noSound=true}
	PostBattle()
	playSong(15)
	changeBackgroundPalette{func=7, color=7, intensity=3}
	fadeIn(8)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	setScreenLocked(false)
	sleep(3/4)
	SetPartyForCharFlag()
	partySetChars(255, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(12/15)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objAction(objIndex, 25, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[RELM]: Hey!\nRelax! The monster croaked!", {bottomOfScreen=true})
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	dialog("OWZER: Thanks for saving the day! This picture's more precious to me than my own life![CLEAR][RELM]: Huh?!\nWhat are you talking about?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(10/15)
	end}
	dialog("“Now…what was a monster doing in that picture?!”[CLEAR]OWZER: It all started when I bought a stone at the Auction House.[CLEAR]I took one look at it and suddenly felt I needed a portrait of Starlet.[CLEAR]I asked several artists, but none could muster enough skill.[CLEAR]It was then that I heard about [RELM]'s amazing ability.\nI brought her here, and put her to work.[CLEAR]But while she was painting, that thing came along… [PAUSE]\nIt must have been enticed here by that stone.", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	dialog("Where is the stone…?[CLEAR]OWZER: The stone? [PAUSE]\nOver on that bookshelf.", {bottomOfScreen=true})
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(8/15)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(595, true)
end

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	if not eventFlagGet(595) then return end
	if eventFlagGet(576) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	dialog"“This is Magicite.”[CLEAR]OWZER: Phew. I don't need any more bad luck. Just take it and go!"
	playSound(141)
	giveEsper(79)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Starlet.”[END]C"
	eventFlagSet(576, true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 32, false)
	end}
	dialog("[RELM]: I have to go!\nBut fear not, I'll be back to finish this painting![CLEAR]OWZER: I'll be waiting for you!", {bottomOfScreen=true})
	fadeOut(8)
	waitForFade()
	eventFlagSet(1159, false)
	sleep(1)
	CountParty()
	if not eventFlagGet(419) then
		createObj(8)
		charSetParty(8, 1)
		sortObjects()
	end
	objSetFullHPMP(8)
	objIncHP(8, math.huge)
	objIncMP(8, math.huge)
	objStatusAnd(8, 0x0000)
	eventFlagSet(760, true)
	updateParty()
	eventFlagSet(217, true)
	setMap{mapIndex=198, dir=2, pos={0x10, 0x0e}, useStartEvent=true, async=true}
	PartyHideAllExceptLeaderAndGiveUserControl()
end

return map
