local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map280_ ----------------
-- Gogo's Cave: Last 2 Rooms

local commonEvents = require 'ff6.event.common'
local _0b6acd = commonEvents!._0b6acd
local _0b6a37 = commonEvents!._0b6a37
local GameOver = commonEvents!.GameOver

-- 280 only
local _0b7e36=||do
	setMapLayer{layer=1, x=12, y=51, w=1, h=1, data={9}}
	setMapLayer{layer=1, x=14, y=51, w=1, h=2, data={77, 93}}
	setMapLayer{layer=1, x=6, y=54, w=1, h=2, data={42, 58}}
	refreshMapLayerChanges()
end

local _0b812c=||do
	shakeScreen(251)
	objScript{objIndex=49, cb=|objIndex|do
		changeLayerPriority(3)
	end}
	setLayerVel(2, 0, 16)
	sleep(2)
	setLayerVel(2, 0, 0)
	playSound(187)
	shakeScreen(248)
	_0b6a37()	-- commmon
	startTimer{duration=256, timerIndex=0, pauseInMenu=true, cb=0x0b8149}
end

timerAddrs[0x0b8149]=||do
	setUserControl(false)
	shakeScreen(251)
	setLayerVel(2, 0, -128)
	if not eventFlagGet(497) or eventFlagGet(437) then
		--_0b8170
		sleep(1/4)
		objScript{objIndex=49, cb=|objIndex|do
			changeLayerPriority(2)
			objAction(objIndex, 9, false)
		end}
		setLayerVel(2, 0, 0)
		playSound(187)
		objWaitFor(49)
		sleep(1/2)
		shakeScreen(248)
		sleep(6/4)
		if not eventFlagGet(295) then return _0b812c() end
	elseif not eventFlagGet(497) or eventFlagGet(447) then
		--_0b818a
		sleep(1/4)
		objScript{objIndex=49, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		setLayerVel(2, 0, 0)
		playSound(187)
		objWaitFor(49)
		sleep(1/2)
		shakeScreen(248)
		sleep(6/4)
		if not eventFlagGet(295) then return _0b812c() end
	else
		sleep(1/4)
		setLayerVel(2, 0, 0)
		playSound(187)
		shakeScreen(248)
		sleep(1)
		fadeOut(1)
		waitForFade()
		GameOver()
	end
end

-- 280 only
local _0b8017=||do
	setMapLayer{layer=1, x=12, y=54, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=12, y=54, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8053=||do
	setMapLayer{layer=1, x=8, y=50, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=8, y=50, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8044=||do
	setMapLayer{layer=1, x=8, y=48, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=8, y=48, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8026=||do
	setMapLayer{layer=1, x=4, y=54, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=4, y=54, w=1, h=1, data={18}, refresh=true}
end

-- 280 only
local _0b8035=||do
	setMapLayer{layer=1, x=1, y=50, w=1, h=1, data={19}, refresh=true}
	playSound(166)
	setMapLayer{layer=1, x=1, y=50, w=1, h=1, data={18}, refresh=true}
end

map.start=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 46, 46}
	end
	if eventFlagGet(396) then _0b7e36() end
end

local map276 = require 'ff6.event.276'
map.touch[42] = map276.touch![0]
map.touch[35] = map276.touch![15]
map.touch[36] = map276.touch![41]

map.touch[30]=||do
	if not eventFlagGet(435) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	_0b8017()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
end

map.touch[31]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	_0b8053()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end

map.touch[32]=||do
	if not eventFlagGet(435) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
end

map.touch[33]=||do
	if not eventFlagGet(434) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	_0b8053()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
end

map.touch[34]=||do
	if not eventFlagGet(433) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	_0b8044()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
end

map.touch[37]=||do
	if not eventFlagGet(435) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	_0b8026()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
end

map.touch[38]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	_0b8035()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end

map.touch[39]=||do
	if not eventFlagGet(434) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	_0b8035()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
end

map.touch[40]=||do
	if not eventFlagGet(433) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	_0b8017()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
end

map.touch[41]=||do
	if not eventFlagGet(433) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	_0b8026()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
end

map.touch[43]=||do
	if eventFlagGet(396) then return end
	playSound(150)
	setMapLayer{layer=1, x=12, y=51, w=1, h=1, data={9}, refresh=true}
	_0b6acd()	-- common
	eventFlagSet(396, true)
	_0b7e36()
	sleep(1/2)
	shakeScreen(248)
end

map.touch[26]=||do
	stopTimer(0)
	eventFlagSet(450, false)
	_0b6a37()	-- commmon
	setMap{mapIndex=277, dir=2, pos={0x05, 0x1c}}
end

map.touch[27]=||do
	stopTimer(0)
	eventFlagSet(450, false)
	_0b6a37()	-- commmon
	setMap{mapIndex=279, dir=2, pos={0x16, 0x04}}
end

map.touch[28]=map.touch[29]:=||do
	if eventFlagGet(496) then return end
	setMapLayer{layer=2, x=3, y=8, w=9, h=6, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}}
	setMapLayer{layer=2, x=21, y=6, w=11, h=3, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}}
	refreshMapLayerChanges()
	eventFlagSet(496, true)
	eventFlagSet(437, true)
	eventFlagSet(450, true)
	setUserControl(true)
	_0b812c()
end

map.touch[0]=map.touch[1]:=map.touch[2]:=map.touch[3]:=map.touch[4]:=map.touch[5]:=map.touch[6]:=map.touch[7]:=map.touch[8]:=map.touch[9]:=||do
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
end

map.touch[10]=map.touch[11]:=map.touch[12]:=map.touch[13]:=||do
	if eventFlagGet(447) then return end
	eventFlagSet(447, true)
end

map.touch[14]=map.touch[15]:=map.touch[16]:=map.touch[17]:=map.touch[18]:=map.touch[19]:=||do
	if eventFlagGet(497) then return end
	eventFlagSet(497, true)
end

map.touch[20]=map.touch[21]:=map.touch[22]:=map.touch[23]:=map.touch[24]:=map.touch[25]:=||do
	if not eventFlagGet(497) then return end
	eventFlagSet(497, false)
end

return map
