local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map263_ ----------------
-- Magitek Factory: Lower Room

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

local _0c79a4=||do
	sleep(1/2)
	dialog"We will follow Ramuh's lead, and give to you our power…"
	flashScreenColor(224)
	playSound(80)
	createObj(22)
	objSetVisible(20, false)
	objSetVisible(22, true)
	sortObjects()
	sleep(1)
	flashScreenColor(224)
	playSound(80)
	createObj(23)
	objSetVisible(23, true)
	objSetVisible(21, false)
	sortObjects()
	sleep(1)
	dialog("Our friends are all gone…\nWe haven't much time left…\nNo choice but to entrust you with our essences…", {hideBG=true})
	eventFlagSet(1606, false)
	eventFlagSet(1607, true)
	eventFlagSet(1608, true)
	eventFlagSet(627, false)
	setUserControl(true)
end

-- only called by map263
local _0c7451=||do
	sleep(1)
	createObj(23)
	objSetVisible(23, true)
	sortObjects()
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	sleep(2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	dialog("KEFKA: I'm all-powerful!\nHee, hee, haw!\nI'm collecting Espers!\nI'm extracting magic![CLEAR]And… [PAUSE]… [PAUSE]… [PAUSE]\nI'll restore the…Statues!", {async=true})
	playSound(205)
	for i=1,12 do
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	waitForDialogWindow()
	playSound(205)
	for i=1,6 do
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	playSound(205)
	for i=1,12 do
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	createObj(24)
	createObj(25)
	objSetVisible(24, true)
	objSetVisible(25, true)
	sortObjects()
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
	end}
	setScreenLocked(true)
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 7)
	end}
	sleep(1/2)
	dialog"KEFKA: You've been completely drained of your powers!\nNow you're useless to me!"
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 14, false)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
	end}
	shakeScreen(242)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 2, 7)
	end}
	objSetVisible(25, false)
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog"KEFKA: And you! Take a hike!"
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	sleep(1/2)
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	playSound(186)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 1)
	end}
	objSetVisible(24, false)
	sortObjects()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
	end}
	playSound(205)
	for i=1,12 do
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
	end}
	sleep(2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	objSetVisible(23, false)
	sortObjects()
	eventFlagSet(95, true)
	setScreenLocked(false)
	setUserControl(true)
end

local _0c7588=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 1)
	end}
	objSetVisible(49, false)
	sortObjects()
	sleep(6/4)
	setMap{mapIndex=264, dir=2, pos={0x0e, 0x00}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, true)
	sortObjects()
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 9, false)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
	end}
	setUserControl(true)
end

local _0c75d0=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 7)
	end}
	objSetVisible(49, false)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 40, 26)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, true)
	end}
	setScreenLocked(false)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, true)
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.start=||do
	changeMapPalette(14, 12)
	changeMapPalette(15, 10)
	if eventFlagGet(438) then return end
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 0, 3)
			sleep(4/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 2)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 6)
			objSetPos(objIndex, 25, 22)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 4)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 32, 27)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 32, 27)
			objMove(objIndex, 3, 4)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 32, 27)
			objMove(objIndex, 3, 6)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 32, 27)
			objMove(objIndex, 3, 6)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 32, 27)
			objMove(objIndex, 3, 6)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 6)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 32, 27)
		until false
	end}
end

map.touch[1]=||do
	if eventFlagGet(95) then return end
	playSound(205)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(1/15)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, true)
	end}
	if not eventFlagGet(559) then return _0c7451() end
end
map.touch[2]=||do
	if eventFlagGet(95) then return end
	playSound(205)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(1/15)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, true)
	end}
	if not eventFlagGet(559) then return _0c7451() end
end
map.touch[0]=||do
	if eventFlagGet(95) then return end
	playSound(205)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(1/15)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, true)
	end}
	return _0c7451()
end

map.touch[3]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
	end}
	if not eventFlagGet(559) then return _0c7588() end
end
map.touch[5]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	if not eventFlagGet(559) then return _0c7588() end
end
map.touch[4]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	return _0c7588()
end

map.touch[6]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, true)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	if not eventFlagGet(559) then return _0c75d0() end
end
map.touch[7]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, true)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
	end}
	return _0c75d0()
end

map.touch[8]=||do
	playSound(223)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	spcInterrupt(0x0000f2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	playSound(223)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	spcInterrupt(0x0000f2)
	setUserControl(true)
end
map.touch[9]=||do
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	setMap{mapIndex=263, dir=2, pos={0x16, 0x10}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	sortObjects()
	fadeIn()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		changeLayerPriority(2)
	end}
	objSetVisible(49, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 2, 5)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

-- also map264_npc4
map.npc[8]=||do
	if eventFlagGet(96) then
		--_0c7986
		dialog"IFRIT: Gestahl has grabbed our friends and is trying to drain them of their power.[CLEAR]I, too, suffered my turn in one of the glass tubes…"
		eventFlagSet(626, true)
		if eventFlagGet(628) then return _0c79a4() end
		return
	end
	playSound(245)
	flashScreenColor(32)
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 9, false)
	end}
	objSetSolid(49, true)
	flashScreenColor(32)
	sleep(1)
	eventBattle{eventBattleOptionsIndex=70, background=63}
	PostBattle()
	fadeIn()
	waitForFade()
	sleep(1)
	dialog"IFRIT: Hmmm…\nSHIVA: Well, Ramuh DID entrust them with his power."
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	eventFlagSet(96, true)
	eventFlagSet(627, true)
	setUserControl(true)
end

-- also map264_npc5
map.npc[9]=||do
	if not eventFlagGet(96) then return end
	dialog"SHIVA: They drained our powers, then threw us away to…\nWe haven't long to live."
	eventFlagSet(628, true)
	if eventFlagGet(626) then return _0c79a4() end
end

return map
