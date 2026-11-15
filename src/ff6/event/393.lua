local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map393_ ----------------
-- Floating Island: Exterior (Collapsing)

local commonEvents = require 'ff6.event.common'
local _0ad033 = commonEvents!._0ad033
local PostBattle = commonEvents!.PostBattle
local Return = commonEvents!.Return

local floatingContinentEvents = require 'ff6.event.floating-continent'
local _0a5806 = floatingContinentEvents!._0a5806
local WorldRuined = floatingContinentEvents!.WorldRuined

-- only called by map.touch[15]
local _0a48c1=||do
	stopTimer(0)
	stopTimer(2)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(755, false)
	eventFlagSet(739, false)
	eventFlagSet(163, true)
	_0a5806()
	WorldRuined()
end

-- only called by map393
local _0ae580=||do
	setMapLayer{layer=1, x=73, y=21, w=6, h=4, data={245, 243, 20, 245, 246, 20, 245, 246, 20, 20, 242, 243, 27, 242, 243, 20, 245, 246, 43, 27, 246, 17, 4, 160}, refresh=true}
	setMapLayer{layer=1, x=79, y=17, w=3, h=5, data={20, 245, 246, 242, 243, 17, 245, 20, 49, 245, 20, 65, 243, 20, 81}, refresh=true}
end

-- only 393
local _0ae5b2=||do
	setMapLayer{layer=1, x=75, y=20, w=4, h=5, data={133, 0, 96, 20, 245, 107, 246, 20, 20, 241, 115, 243, 243, 245, 66, 246, 246, 17, 4, 160}, refresh=true}
end

-- only called by map393
local _0ae661=||do
	setMapLayer{layer=1, x=78, y=15, w=12, h=13, data={100, 120, 0, 0, 0, 0, 0, 0, 161, 72, 132, 55, 20, 99, 133, 80, 0, 0, 0, 0, 177, 227, 228, 71, 20, 20, 245, 80, 0, 0, 0, 0, 0, 0, 131, 96, 20, 242, 117, 80, 0, 0, 0, 0, 0, 127, 115, 20, 20, 245, 66, 80, 0, 0, 0, 0, 0, 230, 49, 132, 20, 245, 168, 80, 0, 0, 0, 0, 0, 0, 166, 75, 20, 117, 80, 0, 0, 0, 0, 0, 0, 0, 0, 225, 117, 51, 80, 0, 0, 0, 0, 0, 0, 0, 0, 0, 51, 168, 80, 0, 0, 0, 0, 0, 0, 0, 80, 80, 160, 160, 108, 0, 0, 0, 0, 0, 0, 106, 107, 160, 33, 34, 35, 175, 0, 0, 0, 0, 217, 33, 34, 34, 49, 50, 51, 43, 0, 0, 106, 107, 108, 49, 50, 50, 49, 50, 51, 59, 106, 160, 49, 34, 35, 65, 66, 66}, refresh=true}
end

-- only called by 383
timerAddrs[0x0ae4d4]=||do
	stopTimer(1)
	setLayerVel(2, 0, 0, true)
end

-- only called by 383
local _0ae703=||do
	setMapLayer{layer=1, x=78, y=8, w=6, h=4, data={20, 245, 246, 99, 100, 120, 20, 243, 20, 20, 242, 99, 245, 246, 20, 20, 20, 246, 132, 132, 132, 132, 98, 246}, refresh=true}
end

-- only called by 383
local _0ae786=||do
	setMapLayer{layer=1, x=72, y=5, w=9, h=13, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 131, 0, 0, 0, 0, 0, 0, 0, 106, 209, 0, 0, 0, 0, 0, 0, 127, 240, 20, 0, 0, 0, 0, 0, 0, 143, 248, 20, 0, 0, 0, 0, 0, 0, 159, 132, 132, 0, 0, 0, 0, 0, 0, 230, 228, 228, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	refreshMapLayerChanges()
end

-- only called by 383
local _0ae802=||do
	setMapLayer{layer=1, x=90, y=9, w=2, h=4, data={208, 209, 245, 246, 245, 246, 243, 20}, refresh=true}
end

-- only called by 383
local _0ae841=||do
	setMapLayer{layer=1, x=96, y=16, w=5, h=4, data={247, 242, 20, 87, 88, 20, 245, 246, 245, 243, 79, 245, 246, 245, 246, 35, 52, 242, 102, 132}, refresh=true}
	setMapLayer{layer=1, x=103, y=17, w=3, h=3, data={208, 209, 20, 247, 246, 20, 132, 98, 243}, refresh=true}
end

-- only called by 383
local _0ae82e=||do
	setMapLayer{layer=1, x=86, y=13, w=3, h=4, data={0, 224, 71, 0, 0, 224, 0, 0, 0, 0, 0, 0}}
	refreshMapLayerChanges()
end

-- only called by 383
local _0ae892=||do
	setMapLayer{layer=1, x=100, y=17, w=4, h=5, data={117, 49, 50, 51, 65, 168, 198, 166, 168, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	refreshMapLayerChanges()
end

map.touch[15]=||do
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
	if eventFlagGet(509) then
		--_0a57a8
		dialog"[PROMPT] (Jump!!)\n[PROMPT] (Gotta wait for [SHADOW]…)"
		return callForDialogResult(
			assert(_0a48c1),
			assert(Return)
		)
	end
	eventFlagSet(509, true)
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 8)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 1)
		until false
	end}
	dialog"The airship's below.\n[PROMPT] (Jump!!)\n[PROMPT] (Wait!!)"
	return callForDialogResult(
		assert(_0a48c1),
		assert(Return)
	)
end

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=81, background=63}
	PostBattle()
	objSetVisible(16, false)
	eventFlagSet(865, false)
	fadeIn()
end

map.touch[16]=||do
	if eventFlagGet(510) then return end
	eventFlagSet(510, true)
end

map.touch[17]=||do
	if not eventFlagGet(510) then return end
	eventFlagSet(510, false)
end

map.touch[3]=map.touch[4]:=||do
	if eventFlagGet(496) then return end
	playSound(18)
	_0ae580()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	_0ae5b2()
	eventFlagSet(496, true)
end
map.touch[5]=||do
	if eventFlagGet(497) then return end
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 1)
	end}
	playSound(18)
	for i=1,2 do _0ad033() end

	--_0ae5cc
	setMapLayer{layer=2, x=78, y=15, w=12, h=12, data={0, 0, 0, 0, 0, 106, 107, 108, 0, 0, 0, 0, 0, 0, 0, 131, 100, 33, 34, 35, 0, 0, 0, 0, 0, 0, 106, 246, 17, 49, 50, 51, 126, 112, 133, 0, 0, 127, 240, 17, 33, 34, 35, 50, 142, 101, 241, 126, 0, 143, 20, 49, 49, 50, 51, 34, 35, 68, 102, 142, 0, 49, 20, 65, 66, 67, 49, 50, 51, 132, 74, 158, 106, 240, 20, 81, 82, 49, 34, 51, 149, 59, 229, 183, 240, 20, 20, 20, 64, 65, 50, 149, 74, 75, 218, 0, 246, 20, 20, 20, 64, 49, 149, 74, 75, 225, 80, 0, 20, 20, 20, 20, 102, 132, 74, 75, 225, 0, 0, 0, 0, 0, 0, 132, 74, 75, 229, 225, 0, 0, 0, 0, 0, 0, 0, 210, 229, 225, 0, 0, 0, 0, 0, 0}, refresh=true}
	_0ae661()

	playSound(6)
	setLayerVel(2, 0, 2, true)
	sleep(3/4)
	setLayerVel(2, 2, -16, true)
	sleep(1)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 3)
	end}
	setScreenLocked(false)
	eventFlagSet(497, true)
	startTimer{duration=180, timerIndex=1, pauseInMenu=true, cb=0x0ae4d4}
end
map.touch[6]=map.touch[7]:=||do
	if eventFlagGet(498) then return end
	playSound(18)
	_0ad033()
	_0ae703()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	eventFlagSet(498, true)
end
map.touch[8]=map.touch[9]:=||do
	if eventFlagGet(499) then return end
	playSound(18)
	_0ad033()

	--_0ae721
	setMapLayer{layer=2, x=73, y=5, w=8, h=12, data={120, 0, 0, 112, 133, 0, 0, 0, 99, 100, 100, 101, 97, 175, 0, 0, 79, 20, 20, 20, 20, 97, 133, 0, 35, 52, 20, 20, 20, 20, 208, 126, 51, 68, 20, 20, 20, 20, 117, 142, 83, 84, 132, 132, 98, 247, 50, 51, 84, 48, 59, 89, 72, 132, 66, 158, 20, 74, 75, 198, 227, 228, 168, 183, 20, 59, 225, 0, 0, 0, 0, 0, 20, 97, 0, 0, 0, 0, 0, 0, 20, 20, 99, 100, 100, 133, 0, 0, 132, 98, 20, 20, 20, 20, 99, 100}}
	_0ae786()

	playSound(6)
	setLayerVel(2, 0, 6, true)
	sleep(1/2)
	setLayerVel(2, 4, -36, true)
	_0ad033()
	startTimer{duration=180, timerIndex=1, pauseInMenu=true, cb=0x0ae4d4}
	eventFlagSet(499, true)
end
map.touch[10]=||do
	if eventFlagGet(500) then return end
	playSound(18)
	_0ae802()
	eventFlagSet(500, true)
end
map.touch[11]=||do
	if eventFlagGet(501) then return end
	playSound(18)
	_0ad033()

	--_0ae810
	setMapLayer{layer=2, x=86, y=12, w=5, h=5, data={0, 106, 107, 126, 0, 129, 49, 49, 142, 0, 145, 147, 255, 67, 218, 161, 72, 132, 158, 0, 177, 227, 228, 244, 0}}
	_0ae82e()

	playSound(6)
	setLayerVel(2, 0, 3, true)
	sleep(3/4)
	setLayerVel(2, -1, -32, true)
	startTimer{duration=180, timerIndex=1, pauseInMenu=true, cb=0x0ae4d4}
	eventFlagSet(501, true)
end
map.touch[12]=||do
	if eventFlagGet(502) then return end
	playSound(18)
	_0ad033()
	_0ae841()
	eventFlagSet(502, true)
end
map.touch[13]=map.touch[14]:=||do
	if eventFlagGet(503) then return end
	playSound(18)
	_0ad033()

	--_0ae869
	setMapLayer{layer=2, x=99, y=17, w=6, h=6, data={0, 106, 171, 107, 171, 126, 127, 240, 20, 20, 208, 142, 143, 246, 20, 20, 247, 51, 65, 132, 132, 132, 132, 51, 159, 75, 181, 210, 71, 67, 230, 229, 229, 0, 224, 168}}
	_0ae892()

	playSound(6)
	setLayerVel(2, 0, -1, true)
	sleep(3/4)
	setLayerVel(2, 0, -8, true)
	startTimer{duration=480, timerIndex=1, pauseInMenu=true, cb=0x0ae4d4}
	eventFlagSet(503, true)
end
map.touch[0]=||do
	if eventFlagGet(506) then return end
	stopTimer(1)
	spcInterrupt(0xff0082)
	eventBattle{eventBattleOptionsIndex=141, background=63}
	PostBattle()
	eventFlagSet(506, true)
	fadeIn()
end
map.touch[1]=||do
	if eventFlagGet(507) then return end
	stopTimer(1)
	spcInterrupt(0xff0082)
	eventBattle{eventBattleOptionsIndex=142, background=63}
	PostBattle()
	eventFlagSet(507, true)
	fadeIn()
end
map.touch[2]=||do
	if eventFlagGet(508) or not eventFlagGet(501) then return end
	stopTimer(1)
	spcInterrupt(0xff0082)
	eventBattle{eventBattleOptionsIndex=143, background=63}
	PostBattle()
	eventFlagSet(508, true)
	fadeIn()
end
map.start=||do
	if eventFlagGet(496) then
		_0ae580()
		_0ae5b2()
	end
	if eventFlagGet(497) then
		_0ae661()
	end
	if eventFlagGet(498) then
		_0ae703()
		if eventFlagGet(499) then
			_0ae786()
		end
	end
	if eventFlagGet(500) then
		_0ae802()
	end
	if eventFlagGet(501) then
		_0ae82e()
	end
	if eventFlagGet(502) then
		_0ae841()
	end
	if eventFlagGet(503) then
		_0ae892()
	end
	return
end

return map
