local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map408_ ----------------
-- Ancient Castle: Library/Basement

local commonEvents = require 'ff6.event.common'
local _0c9ad5 = commonEvents!._0c9ad5
local _0c1f9f = commonEvents!._0c1f9f
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.start=||do
	changeMapPalette(15, 0)
	tintColors(7, 240, 255)
	objEnableCollisionEvent(19, true)
	if not eventFlagGet(734) then return end
	setMapLayer{layer=1, x=31, y=47, w=5, h=5, data={156, 110, 74, 74, 48, 30, 72, 73, 79, 48, 42, 88, 89, 73, 48, 15, 104, 15, 106, 15, 15, 1, 1, 15, 106}}
	setMapLayer{layer=2, x=31, y=46, w=4, h=4, data={218, 155, 218, 218, 218, 140, 140, 140, 195, 196, 72, 218, 140, 137, 72, 153}}
	refreshMapLayerChanges()
end

map.npc[0]=map.npc[2]:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 28, false)
	end}
	sleep(8/60)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	sleep(1/4)
	objSetVisible(18, false)
	eventFlagSet(1696, false)
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"A book,\nwith a gem-\nencrusted cover…\n“Queen's Diary”[CLEAR]I realize, now, that I am in love with Odin…\nThis…breaks every rule of our society.[CLEAR]But my heart longs for this noble, elegant man.\nHow could anyone blame me?[CLEAR]After the fighting is over I'm going to bare my soul to him…"
	sleep(1/2)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(416) then return end
	sleep(1/2)
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(0, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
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
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
		sleep(8/15)
	end}
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1)
	dialog"[TERRA]: Love between a human and an Esper…"
	sleep(1/2)
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
end
map.npc[1]=||do
	-- 200 must be set externally somewhere... not in script...
	if not eventFlagGet(200) or eventFlagGet(733) then return end
	MoveToFaceUpAtNPC()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	sleep(1/2)
	dialog("Even the Queen was turned to stone…", {bottomOfScreen=true})
	sleep(1/2)
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	objSetSolid(16, false)
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 1)
	end}
	playSound(141)
	objSetVisible(16, false)
	sleep(1/2)
	dialog("A tear comes…\nFrom the stone…?", {bottomOfScreen=true})
	sleep(1)
	playSound(103)
	_0c9ad5()	-- common
	sleep(1)
	dialog("\n   The Magicite “Odin” gains\n[TAB 14]a level…[CLEAR]\n   and becomes the Magicite\n[TAB 14]“Raiden!”[END]\n", {bottomOfScreen=true})
	takeEsper(65)
	playSound(141)
	giveEsper(66)
	eventFlagSet(733, true)
	setUserControl(true)
end

map.npc[3]=||do
	eventBattle{eventBattleOptionsIndex=137, background=63}
	PostBattle()
	objSetVisible(19, false)
	eventFlagSet(1697, false)
	fadeIn()
	waitForFade()
	_0c1f9f()	-- common
	setUserControl(true)
end

return map
