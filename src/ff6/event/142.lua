local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map142_ ----------------
-- Phantom Train: Exterior (Rear Cars)

local commonEvents = require 'ff6.event.common'
local _0b6a9f = commonEvents!._0b6a9f
local _0b6a37 = commonEvents!._0b6a37
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.start=||do
	if not eventFlagGet(511) then return end
	setMapLayer{layer=1, x=56, y=4, w=1, h=2, data={9, 25}, refresh=true}
end

map.touch[7]=||do
	if eventFlagGet(511) then return end
	eventFlagSet(511, true)
	playSound(44)
	setMapLayer{layer=1, x=56, y=4, w=1, h=4, data={9, 25, 18, 4}, refresh=true}
end
map.touch[0]=||do
	if not eventFlagGet(432) then return end
	eventFlagSet(1286, true)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=145, dir=0, pos={0x1a, 0x0a}}
end
map.touch[1]=||do
	if not eventFlagGet(435) then return end
	eventFlagSet(1286, true)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=145, dir=3, pos={0x1d, 0x07}}
end
map.touch[2]=||do
	if not eventFlagGet(433) then return end
	eventFlagSet(1286, true)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=145, dir=1, pos={0x02, 0x07}}
end
map.touch[3]=||do
	setMap{mapIndex=149, dir=3, pos={0x1e, 0x07}, useStartEvent=true}
end

map.touch[4]=||do
	if not eventFlagGet(432) then return end
	eventFlagSet(384, true)
	eventFlagSet(1286, false)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, true)
	setMap{mapIndex=145, dir=0, pos={0x1a, 0x0a}, useStartEvent=true}
end

map.touch[5]=||do
	eventFlagSet(382, true)
	eventFlagSet(1286, false)
	eventFlagSet(1287, true)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=145, dir=3, pos={0x1d, 0x07}, noFadeIn=true, useStartEvent=true}
	fadeIn()
end
map.touch[6]=||do
	eventFlagSet(382, true)
	eventFlagSet(1286, false)
	eventFlagSet(1287, true)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=145, dir=1, pos={0x02, 0x07}, noFadeIn=true, useStartEvent=true}
	fadeIn()
end
map.touch[8]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		sleep(3/15)
	end}
	objSetSolid(49, false)
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		sleep(2/15)
	end}
	fadeOut(4)
	eventFlagSet(382, true)
	eventFlagSet(1286, false)
	eventFlagSet(1287, true)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	waitForFade()
	setMap{mapIndex=145, dir=2, pos={0x11, 0x00}, noFadeIn=true, async=true}
	setMapLayer{layer=1, x=25, y=9, w=3, h=2, data={133, 139, 132, 1, 1, 1}}
	setMapLayer{layer=2, x=25, y=7, w=3, h=4, data={101, 144, 100, 117, 144, 116, 93, 92, 93, 43, 43, 44}}
	refreshMapLayerChanges()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	fadeIn()
	_0b6a9f()
	_0b6a37()
	objSetSolid(49, true)
end

map.npc[0]=map.npc[1]:=map.npc[2]:=map.npc[3]:=map.npc[4]:=map.npc[5]:=map.npc[6]:=map.npc[7]:=map.npc[8]:=map.npc[9]:=map.npc[10]:=map.npc[11]:=map.npc[12]:=map.npc[13]:=map.npc[14]:=||do
	dialog("\n[TAB 7]N.o…e.s.c.a.p.e.![END]", {hideBG=true})
end
map.touch[9]=||do
	if not eventFlagGet(380) then return end
	if eventFlagGet(381) then return end
	eventFlagSet(381, true)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(26, true)
	objSetVisible(28, true)
	sortObjects()
	dialog("   You can't escape. [SLEEP 3][KEYPRESS]\n[TAB 5]Nowhere to run… [SLEEP 3][KEYPRESS]\n[TAB 7]Nowhere to hide.[END]Bloo", {async=true,hideBG=true})
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	waitForDialogWindow()
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 8)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(29, true)
	objSetVisible(30, true)
	sortObjects()
	dialog("   You can't escape. [SLEEP 3][KEYPRESS]\n[TAB 5]Nowhere to run… [SLEEP 3][KEYPRESS]\n[TAB 7]Nowhere to hide.[END]Bloo", {async=true,hideBG=true})
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	waitForDialogWindow()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	dialog("Bloody persistent…!", {bottomOfScreen=true})
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetDir(objIndex, 2)
	end}
end
map.touch[10]=||do
	if not eventFlagGet(380) then return end
	setMapLayer{layer=1, x=11, y=5, w=1, h=1, data={144}, refresh=true}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objSetVisible(49, false)
	objSetVisible(2, true)
	objSetVisible(5, true)
	sortObjects()
	partySetChars(5, 255, 255, 255)
	sortObjects()
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	dialog("[CYAN]: I believe we're stuck!", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=2, cb=|objIndex|do
		sleep(10/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		sleep(6/15)
		objSetDir(objIndex, 2)
		sleep(9/15)
		objSetDir(objIndex, 0)
		objAction(objIndex, 33, false)
		sleep(10/15)
		objSetDir(objIndex, 2)
		sleep(5/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(5)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("[SABIN]: I know!\n[CYAN]: You have an idea?", {bottomOfScreen=true})
	dialog("[SABIN]: Okay…\n[PAUSE]The time has come to see if all my training has paid off. Come, [CYAN]!", {bottomOfScreen=true})
	objSetSolid(2, false)
	objSetSolid(5, false)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 5)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	objSetSolid(2, true)
	objSetSolid(5, true)
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	dialog("[SABIN]: Yahoooo!!", {bottomOfScreen=true})
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 7)
	end}
	playSound(106)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 15, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 7)
	end}
	playSound(106)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 15, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
		sleep(5/15)
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(380, false)
	eventFlagSet(381, false)
	setMapLayer{layer=1, x=11, y=5, w=1, h=1, data={152}, refresh=true}
	playSound(169)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objEnableAnimation(objIndex)
		objAction(objIndex, 40, false)
		sleep(15/15)
		objAction(objIndex, 9, false)
		sleep(3/15)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	updateParty()
	setUserControl(true)
end
map.touch[11]=||do
	if eventFlagGet(386) then return end
	SetPartyForCharFlag()
	partySetChars(5, 2, 255, 255)
	sortObjects()
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(15/60)
	dialog("\n[TAB 7]N.o…e.s.c.a.p.e.![END]", {hideBG=true})
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	dialog"Hey… [PAUSE]\nUh, oh…?"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 20, 5)
	end}
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 31, true)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 31, true)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 31, true)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 31, true)
		sleep(3/15)
	end}
	sleep(5/4)
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"Bloody persistent…!"
	PartySetNotSolid()
	dialog"We have to detach the rear train cars!"
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(3/15)
		objMove(objIndex, 3, 1)
	end}
	eventFlagSet(386, true)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
end

return map
