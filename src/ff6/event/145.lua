local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map145_ ----------------
-- Phantom Train: Seating Cars

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

local phantomTrainEvents = require 'ff6.event.phantom-train'
local _0b8cb0 = phantomTrainEvents!._0b8cb0
local _0b69d8 = phantomTrainEvents!._0b69d8
local LookOut = phantomTrainEvents!.LookOut
local InviteGhost = phantomTrainEvents!.InviteGhost

map.start=||do
	if eventFlagGet(384) then
		--_0ba564
		setMapLayer{layer=1, x=1, y=6, w=3, h=3, data={1, 150, 139, 1, 150, 155, 1, 150, 218}}
		setMapLayer{layer=1, x=29, y=6, w=2, h=3, data={150, 1, 150, 1, 150, 1}}
		setMapLayer{layer=2, x=29, y=4, w=1, h=5, data={159, 175, 158, 174, 159}}
		setMapLayer{layer=2, x=2, y=4, w=1, h=5, data={158, 174, 159, 175, 158}}
		refreshMapLayerChanges()
	elseif eventFlagGet(382) then
		_0b8cb0()
	end
end

map.touch[1]=||do
	if eventFlagGet(384) then
		--_0ba7e2
		eventFlagSet(384, false)
		setMap{mapIndex=142, dir=2, pos={0x29, 0x09}}
	else
		dialog"[SABIN]: Won't open!"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
	end
end

map.touch[0]=||do
	if eventFlagGet(57) then return end
	SetPartyForCharFlag()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	dialog"[SABIN]: Won't open!"
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"[CYAN]: We're too late."
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[SABIN]: What's with this train?"
	objScript{objIndex=2, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CYAN]: This is the Phantom Train…\nIt carries the departed to…the other side."
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(9/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[SABIN]: Wait a sec…\nI don't want to go THERE![CLEAR][CYAN]: We all have to go sometime…"
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog"[SABIN]: I have things to do HERE.\nWe have to stop this thing. Let's make for the engine."
	PartySetNotSolid()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetPos(objIndex, 26, 9)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	PartySetSolid()
	eventFlagSet(1286, true)
	eventFlagSet(1383, true)
	createObj(24)
	createObj(25)
	createObj(26)
	sortObjects()
	objSetVisible(24, true)
	objSetVisible(25, true)
	objSetVisible(26, true)
	eventFlagSet(57, true)
	continueSong()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.touch[3]=map.touch[5]:=||do
	if not eventFlagGet(433) then return end
	if not eventFlagGet(57) then
		dialog"Can't leave the train now!"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
	--_0ba76c
	elseif eventFlagGet(384) then
		--_0ba7eb
		eventFlagSet(384, false)
		setMap{mapIndex=142, dir=1, pos={0x2b, 0x08}}
	elseif eventFlagGet(382) then
		--_0ba840
		eventFlagSet(382, false)
		setMap{mapIndex=142, dir=3, pos={0x3b, 0x08}}
	else
		setMap{mapIndex=142, dir=1, pos={0x4b, 0x08}}
	end
end

map.touch[2]=map.touch[4]:=||do
	if not eventFlagGet(435) then return end
	if not eventFlagGet(57) then
		dialog"Can't leave the train now!"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
		end}
	--_0ba77f
	elseif eventFlagGet(384) then
		--_0ba7f4
		eventFlagSet(384, false)
		setMap{mapIndex=142, dir=3, pos={0x22, 0x08}}
	elseif eventFlagGet(382) then
		--_0ba849
		eventFlagSet(382, false)
		setMap{mapIndex=142, dir=3, pos={0x32, 0x08}}
	else
		setMap{mapIndex=142, dir=3, pos={0x42, 0x08}}
	end
end

map.npc[6]=||InviteGhost(22)
map.npc[7]=||InviteGhost(23)
map.npc[8]=||InviteGhost(24)

map.npc[9]=||do
	LookOut()
	objSetVisible(25, false)
end
map.npc[10]=||do
	LookOut()
	objSetVisible(26, false)
end
map.npc[12]=||do
	LookOut()
	objSetVisible(28, false)
end
map.npc[11]=||do
	LookOut()
	objSetVisible(27, false)
end

map.npc[13]=||do
	dialog"Howdy, folks. I have some\ngreat, value-priced items!\n[PROMPT](Shop)\n[PROMPT](Don't shop)"
	return callForDialogResult(
		||openShopMenu(85),
		assert(Return)
	)
end

map.npc[0]=||do
	eventFlagSet(380, true)
	dialog("\n[TAB 7]N.o…e.s.c.a.p.e.![END]", {hideBG=true,bottomOfScreen=true})
	_0b69d8()
	eventBattle{eventBattleOptionsIndex=47, background=63}
	PostBattle()
	updateParty()
	setMap{mapIndex=142, dir=2, pos={0x29, 0x09}, async=true}
	dialog"Ha, ha ha…\nWhat ever did you think you were doing?"
	eventFlagSet(61, false)	-- PhantomTrain_enteredSeatingCar
	eventFlagSet(379, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, true)
	sortObjects()
	dialog("\n[TAB 7]N.o…e.s.c.a.p.e.![END]", {hideBG=true})
	objScript{objIndex=49, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 3)
			sleep(5/15)
			objSetDir(objIndex, 1)
			sleep(5/15)
		until false
	end}
	dialog"Huh!?"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(17, true)
	sortObjects()
	dialog("\n[TAB 7]N.o…e.s.c.a.p.e.![END]", {async=true,hideBG=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	waitForDialogWindow()
	dialog"Who's there!?"
	dialog("It came from this direction.", {async=true})
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	waitForDialogWindow()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 8)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(18, true)
	objSetVisible(19, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	sortObjects()
	dialog("\n[TAB 7]N.o…e.s.c.a.p.e.![END]", {async=true,hideBG=true})
	objScript{objIndex=49, cb=|objIndex|do
		sleep(3/15)
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	waitForDialogWindow()
	dialog"Whoa! They're coming…!"
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 8)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(20, true)
	objSetVisible(24, true)
	objSetVisible(25, true)
	sortObjects()
	dialog("\n[TAB 7]N.o…e.s.c.a.p.e.![END]", {async=true,hideBG=true})
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	waitForDialogWindow()
	dialog"This way too!"
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(23, true)
	objSetVisible(27, true)
	sortObjects()
	dialog("   You can't escape. [SLEEP 3][KEYPRESS]\n[TAB 5]Nowhere to run… [SLEEP 3][KEYPRESS]\n[TAB 7]Nowhere to hide.[END]Bloo", {async=true,hideBG=true})
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		sleep(2/15)
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	waitForDialogWindow()
	sleep(9/60)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.touch[6]=map.touch[7]:=map.touch[8]:=||do
	if not eventFlagGet(384) then return end
	if eventFlagGet(61) then return end	-- PhantomTrain_enteredSeatingCar
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 26, 11)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(16, true)
	sortObjects()
	setUserControl(true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	eventFlagSet(61, true)	-- PhantomTrain_enteredSeatingCar
end

map.npc[1]=||do
	LookOut()
	fadeIn()
	objSetVisible(17, false)
end

map.npc[2]=||do
	LookOut()
	objSetVisible(18, false)
end

map.npc[3]=||do
	LookOut()
	objSetVisible(19, false)
end

map.npc[4]=||do
	LookOut()
	objSetVisible(20, false)
end

map.npc[5]=||do
	LookOut()
	objSetVisible(21, false)
end

return map
