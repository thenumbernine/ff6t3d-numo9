local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map153_ ----------------
-- Phantom Train: Small Rooms

local commonEvents = require 'ff6.event.common'
local _0b6a4c = commonEvents!._0b6a4c
local _0b6a55 = commonEvents!._0b6a55
local PostBattle = commonEvents!.PostBattle
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.touch[4] = commonEvents!.SavePoint

map.touch[6]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=143, dir=2, pos={0x30, 0x09}, useStartEvent=true}
end

map.touch[5] = require 'ff6.event.141'.touch![0]

map.start=||do
	if eventFlagGet(164) then
		return _0b6a55()
	end
	setMapLayer{layer=1, x=20, y=6, w=2, h=2, data={113, 114, 24, 25}, refresh=true}

	--_0ba5d6
	if eventFlagGet(392) or eventFlagGet(391) then
		setMapLayer{layer=1, x=5, y=24, w=1, h=1, data={18}, refresh=true}
	end

	if eventFlagGet(164) then return _0b6a4c() end
end

map.touch[2]=||do
	setMap{mapIndex=151, dir=2, pos={0x13, 0x09}}
end
map.touch[1]=||do
	if eventFlagGet(382) then
		--_0ba832
		setMap{mapIndex=151, dir=2, pos={0x13, 0x09}}
	else
		setMap{mapIndex=151, dir=2, pos={0x09, 0x09}}
	end
end
map.touch[0]=||do
	setMap{mapIndex=151, dir=2, pos={0x09, 0x09}}
end

map.touch[3]=||do
	if not eventFlagGet(432) or eventFlagGet(391) or eventFlagGet(392) then return end
	eventFlagSet(1282, true)
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	dialog("VOICE: Stop where you are!", {async=true})
	SetPartyForCharFlag()
	partySetChars(5, 2, 255, 255)
	sortObjects()
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(3/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	waitForDialogWindow()
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	playSound(186)
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objEnableAnimation(objIndex)
	end}
	playSound(181)
	sleep(10/60)
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(18/60)
	dialog"MAN: I am Ziegfried, the world's greatest swordsman! That treasure chest is mine.[CLEAR]If I were you, Ox, I'd grab grandpa, here, and run!"
	sleep(10/60)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(1/15)
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(1/15)
		objAction(objIndex, 29, false)
		sleep(1/15)
		objAction(objIndex, 30, false)
		sleep(1/15)
	end}
	objWaitFor(5)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[SABIN]: You look more like a manicurist. Now SCRAM!!![CLEAR]ZIEGFRIED: Aha!\nThe ox bellows!\nAllow me to introduce my blade!"
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	eventBattle{eventBattleOptionsIndex=109, background=63}
	PostBattle()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 6, 25)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 25)
		objSetDir(objIndex, 3)
	end}
	objSetSolid(16, true)
	fadeIn(4)
	sleep(1)
	dialog"“What a bag of wind…”"
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"SIGFRIED: Impossible!\n[PAUSE]I…I'm the greatest…\nBut I'll still laugh last!"
	objScript{objIndex=49, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(3/60)
	playSound(166)
	setMapLayer{layer=1, x=5, y=24, w=1, h=1, data={18}, refresh=true}
	sleep(8/60)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		sleep(1/15)
		objMove(objIndex, 2, 2)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(391, true)
	eventFlagSet(1282, false)
	dialog"SIGFRIED: Uwa, ha, ha!\nThis treasure is mine!\n[PAUSE]Ta ta, cretins!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
end

return map
