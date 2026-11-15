local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map276_ ----------------
-- Gogo's Cave: First 3 Rooms

local commonEvents = require 'ff6.event.common'
local _0b6acd = commonEvents!._0b6acd
local _0b6a9f = commonEvents!._0b6a9f

-- 276 only
local _0b7dd5=||do
	setMapLayer{layer=1, x=46, y=17, w=1, h=1, data={9}}
	setMapLayer{layer=1, x=47, y=16, w=6, h=6, data={129, 129, 130, 131, 131, 180, 232, 126, 142, 158, 232, 187, 187, 232, 232, 232, 187, 32, 13, 187, 187, 187, 13, 69, 86, 161, 162, 163, 84, 85, 1, 84, 85, 86, 1, 1}}
	setMapLayer{layer=2, x=47, y=16, w=6, h=5, data={1, 130, 130, 130, 1, 1, 193, 146, 146, 146, 195, 196, 54, 52, 64, 54, 52, 1, 70, 68, 69, 70, 68, 1, 1, 1, 1, 1, 1, 1}}
	refreshMapLayerChanges()
end

map.touch[43]=||do
	fadeOutSong(32)
	playSound(209)
	flashScreenColor(128)
	sleep(3/4)
	playSound(73)
	sleep(3/4)
	_0b6acd()		-- common
	playSound(114)
	sleep(5/4)
	pixelateScreen(10)
	fadeOut(8)
	waitForFade()
	sleep(3/4)
	shakeScreen(252)
	setMap{mapIndex=1, dir=2, pos={0xed, 0x32}, async=true}
	endScript()
end

map.start=||do
	battleFlagSet(71, false)
	eventFlagSet(458, false)
	objEnableCollisionEvent(16, true)
	objEnableCollisionEvent(17, true)
	objEnableCollisionEvent(18, true)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 46, 46}
	end
	if not eventFlagGet(496) then return end
	return _0b7dd5()
end

-- also map280_touch42
map.touch[0]=map.touch[1]:=map.touch[2]:=map.touch[3]:=map.touch[4]:=map.touch[5]:=map.touch[6]:=map.touch[7]:=map.touch[8]:=map.touch[9]:=map.touch[10]:=map.touch[11]:=map.touch[12]:=map.touch[13]:=map.touch[14]:=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

-- also map280_touch35
map.touch[15]=map.touch[16]:=map.touch[17]:=map.touch[18]:=map.touch[19]:=map.touch[20]:=map.touch[21]:=map.touch[22]:=map.touch[23]:=map.touch[24]:=map.touch[25]:=map.touch[26]:=map.touch[27]:=map.touch[28]:=map.touch[29]:=||do
	if not eventFlagGet(434) or not eventFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

map.touch[40]=||do
	if not eventFlagGet(435) or not eventFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

-- also map280_touch36
map.touch[41]=||do
	if not eventFlagGet(433) or not eventFlagGet(436) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	objSetSolid(49, true)
end

map.touch[30]=map.touch[31]:=map.touch[32]:=map.touch[33]:=map.touch[34]:=map.touch[35]:=map.touch[36]:=map.touch[37]:=map.touch[38]:=map.touch[39]:=||do
	map.touch[0]()
	map.touch[15]()
end

map.touch[42]=||do
	if eventFlagGet(496) then return end
	playSound(150)
	setMapLayer{layer=1, x=46, y=17, w=1, h=1, data={9}, refresh=true}
	_0b6acd()		-- common
	eventFlagSet(496, true)
	_0b7dd5()
	sleep(1/2)
	shakeScreen(248)
end

map.npc[0]=map.npc[1]:=map.npc[2]:=||do
	playSound(45)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		sleep(4/15)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/4)
	fadeOut(8)
	waitForDialogWindow()
	waitForFade()
	setMap{mapIndex=276, dir=0, pos={0x25, 0x11}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 9)
	end}
	_0b6a9f()	-- common
end

return map
