local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map334_ ----------------
-- Kefka's Tower: Exterior

local commonEvents = require 'ff6.event.common'
local _0c0f7d = commonEvents!._0c0f7d
local _0c2109 = commonEvents!._0c2109
local PostBattle = commonEvents!.PostBattle

local kefkasTowerEvents = require 'ff6.event.kefkas-tower'
local _0c17df = kefkasTowerEvents!._0c17df

-- called by 334 only
local _0a03e7=||do
	setScreenLocked(true)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(1/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 15, false)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 8)
		objEnableAnimation(objIndex)
	end}
	fadeOut()
	waitForFade()
	_0c2109()	-- common
end

-- called by 334 only
local _0c0f5e=||do
	objScript{objIndex=19, block=true, cb=|objIndex|do
		sleep(4/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
		changeLayerPriority(2)
	end}
	setScreenLocked(true)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
	end}
	fadeOut()
	waitForFade()
	_0c0f7d()	-- common
end

-- 334 only
local _0c11ae=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	for i=1,10 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 5, 7}
	end
	for i=1,4 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 5, 7}
	end
	for i=1,2 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 5, 6}
	end
	for i=1,2 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 5, 5}
	end
end

-- 334 only
local _0c14a6=||do
	setMapLayer{layer=1, x=30, y=50, w=1, h=2, data={69, 69}}
	refreshMapLayerChanges()
end

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) or not eventFlagGet(496) then return end
	_0a03e7()
end
map.touch[1]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) or not eventFlagGet(497) then return end
	_0a03e7()
end
map.touch[2]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) or not eventFlagGet(498) then return end
	_0a03e7()
end
map.touch[6]=||do
	if not eventFlagGet(436) or not eventFlagGet(496) then return end
	_0c0f5e()
	_0c2109()	-- common
end
map.touch[7]=||do
	if not eventFlagGet(436) or not eventFlagGet(497) then return end
	_0c0f5e()
	_0c2109()	-- common
end
map.touch[8]=||do
	if not eventFlagGet(436) or not eventFlagGet(498) then return end
	_0c0f5e()
	_0c2109()	-- common
end

-- also map303_touch2
map.touch[11]=map.touch[15]:=map.touch[19]:=map.touch[21]:=map.touch[23]:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 36, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
end

-- also map287_touch1 map303_touch1
map.touch[10]=map.touch[14]:=map.touch[18]:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
end

-- also map287_touch0
map.touch[9]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
end

map.touch[12]=map.touch[22]:=map.touch[24]:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 2)
		objEnableAnimation(objIndex)
	end}
end

-- also map303_touch0
map.touch[13]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 3)
		objEnableAnimation(objIndex)
	end}
end

map.touch[16]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 6)
		objEnableAnimation(objIndex)
	end}
end
map.touch[17]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 5)
		objEnableAnimation(objIndex)
	end}
end
map.touch[20]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 5)
		objEnableAnimation(objIndex)
	end}
end

map.start=||do
	changeMapPalette(15, 16)
	_0c11ae()

	--begin _0c10e6
	changeMapPalette(14, 12)
	if not eventFlagGet(438) then
		objScript{objIndex=19, cb=|objIndex|do
			repeat
				objSetSpeed(objIndex, 2)
				objSetPos(objIndex, 69, 10)
				objMove(objIndex, 3, 8)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				eventFlagSet(496, true)
				sleep(10/15)
				eventFlagSet(496, false)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 3, 8)
				objMove(objIndex, 3, 1)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				eventFlagSet(497, true)
				sleep(10/15)
				eventFlagSet(497, false)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 8)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 8)
				objMove(objIndex, 3, 8)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 7)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				eventFlagSet(498, true)
				sleep(10/15)
				eventFlagSet(498, false)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 4)
			until false
		end}
	end
	--end _0c10e6

	if not eventFlagGet(127) then return end
	_0c14a6()
end

map.touch[3]=||do
	if eventFlagGet(127) or not eventFlagGet(435) or not eventFlagGet(436) then return end
	_0c14a6()
	playSound(187)
	eventFlagSet(127, true)
end
map.touch[4]=||do
	if eventFlagGet(127) or not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0c14a6()
	playSound(187)
	eventFlagSet(127, true)
end

map.touch[5]=||do
	if eventFlagGet(116) then return end
	eventBattle{eventBattleOptionsIndex=100, background=63}
	PostBattle()
	fadeIn()
	waitForFade()
	playSound(187)
	shakeScreen(246)
	sleep(1/2)
	playSound(187)
	for i=1,24 do
		changeSpritePalette{func=4, color=7, intensity=3, 240, 255}
		playSound(10)
		sleep(8/60)
	end
	for i=1,31 do
		changeSpritePalette{func=1, color=4, intensity=3, 240, 255}
	end
	sleep(8/60)
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3, 240, 255}
	end
	shakeScreen(244)
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	eventFlagSet(1714, false)
	_0c11ae()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 36, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 22, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	sleep(1/2)
	eventFlagSet(116, true)
	_0c17df()
	setUserControl(true)
end

return map
