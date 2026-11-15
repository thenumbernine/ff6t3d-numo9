local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map243_ ----------------
-- Vector: Lower Castle Exterior

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

-- only called by 243
local _0c9798=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("SOLDIER: Returner scum!", {bottomOfScreen=true})
	sleep(1/2)
	createObj(17)
	createObj(21)
	objSetVisible(17, true)
	objSetVisible(21, true)
	sortObjects()
	objSetVehicle(19, 2, false)
	objSetVehicle(20, 2, false)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 16, false)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 16, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	eventBattle{eventBattleOptionsIndex=75, background=63}
	PostBattle()
	setMap{mapIndex=242, dir=0, pos={0x1d, 0x00}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(false)
	fadeIn(8)
	waitForFade()
	sleep(6/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 9, false)
		objSetSpeed(objIndex, 2)
	end}
	setUserControl(true)
	eventFlagSet(311, false)
	eventFlagSet(312, true)
end

map.touch[16]=||do
	if eventFlagGet(314) then return end
	createObj(18)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 10)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"The Emperor's expecting you.\nThis way…"
	objSetSolid(18, false)
	setUserControl(true)
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	setMapLayer{layer=1, x=14, y=8, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objSetVisible(18, false)
	sortObjects()
	objSetSolid(18, true)
	eventFlagSet(314, true)
	eventFlagSet(1583, true)
end

local BanquetTalkCounter = require 'ff6.event.vector'!.BanquetTalkCounter

map.npc[3]=map.npc[7]:=||do
	dialog"I heard you're the strongest of the Returners…so just how strong are you…?"
	if eventFlagGet(555) or not eventFlagGet(124) or eventFlagGet(316) then return end
	eventBattle{eventBattleOptionsIndex=26, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not eventFlagGet(559) then goto _0c8772_2 end
	end
	--_0c8758
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not eventFlagGet(559) then goto _0c8772_2 end
	end
	--_0c8765
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not eventFlagGet(559) then goto _0c8772_2 end
	end
	--_0c8772
	eventVars[0] += 5
::_0c8772_2::
	fadeIn()
	waitForFade()
	dialog"Not bad…pretty strong!"
	BanquetTalkCounter()
	eventFlagSet(555, true)
end

map.npc[4]=map.npc[8]:=||do
	dialog"Someone outta thrash ya!"
	if eventFlagGet(556) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(556, true)
end

map.npc[6]=||do
	dialog"I've slain too many people.\nI'll never live a normal life."
	if eventFlagGet(548) then return end
	BanquetTalkCounter()
	eventFlagSet(548, true)
end

map.touch[17]=map.touch[18]:=map.touch[19]:=map.touch[20]:=map.touch[21]:=map.touch[22]:=map.touch[23]:=map.touch[24]:=map.touch[25]:=||do
	if eventFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x1d, 0x02}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x1d, 0x02}, useStartEvent=true}
	end
end

map.touch[0]=||do
	if eventFlagGet(123) then return end
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 6)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	for i=1,2 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(4/15)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
		end}
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 4)
	end}
	objSetVisible(16, false)
	sortObjects()
	setUserControl(true)
	eventFlagSet(311, true)
	setUserControl(true)
end

map.touch[1]=||do
	if eventFlagGet(312) then return map.touch[8]() end
	return map.touch[2]()
end

map.touch[2]=map.touch[3]:=map.touch[4]:=map.touch[5]:=map.touch[6]:=map.touch[7]:=||do
	if eventFlagGet(123) then return end
	if not eventFlagGet(311) then return end
	for i=1,3 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	return _0c9798()
end

map.touch[8]=map.touch[9]:=map.touch[10]:=map.touch[11]:=map.touch[12]:=map.touch[13]:=map.touch[14]:=map.touch[15]:=||do
	if not eventFlagGet(312) then return end
	if eventFlagGet(123) then return end
	return _0c9798()
end

return map
