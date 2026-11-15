local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map315_ ----------------
-- Phoenix Cave: Upstairs

local commonEvents = require 'ff6.event.common'
local _0cd994 = commonEvents!._0cd994
local _0c1f9f = commonEvents!._0c1f9f
local PostBattle = commonEvents!.PostBattle

map.touch[63] = commonEvents!.SavePoint

local _0c27d7 = require 'ff6.event.phoenix-cave'!._0c27d7

-- 315 only
local _0c251b=||do
	setMapLayer{layer=1, x=32, y=52, w=1, h=2, data={198, 123}, refresh=true}
end

-- 315 only
local _0c2523=||do
	setMapLayer{layer=1, x=32, y=52, w=1, h=2, data={6, 22}, refresh=true}
end

-- 315 only
local _0c252b=||do
	setMapLayer{layer=1, x=38, y=52, w=1, h=2, data={198, 123}, refresh=true}
end

-- 315 only
local _0c2533=||do
	setMapLayer{layer=1, x=38, y=52, w=1, h=2, data={6, 22}, refresh=true}
end

-- 315 only
local _0c253b=||do
	setMapLayer{layer=1, x=33, y=37, w=2, h=6, data={109, 2, 2, 109, 109, 2, 2, 109, 109, 2, 2, 109}, refresh=true}
end

-- 315 only
local _0c254d=||do
	setMapLayer{layer=1, x=33, y=37, w=2, h=6, data={109, 3, 3, 109, 109, 3, 3, 109, 109, 3, 3, 109}, refresh=true}
end

-- 315 only
local _0c2596=||do
	setMapLayer{layer=1, x=42, y=41, w=2, h=5, data={118, 3, 3, 92, 12, 3, 3, 109, 86, 3}}
	setMapLayer{layer=1, x=49, y=38, w=3, h=2, data={3, 146, 3, 150, 3, 82}}
	refreshMapLayerChanges()
end

-- 315 only
local _0c25b2=||do
	setMapLayer{layer=1, x=42, y=41, w=2, h=5, data={118, 2, 2, 92, 12, 2, 2, 109, 86, 2}}
	setMapLayer{layer=1, x=49, y=38, w=3, h=2, data={2, 146, 2, 150, 2, 82}}
	refreshMapLayerChanges()
end

-- 315 only
local _0c262e=||do
	setMapLayer{layer=1, x=36, y=9, w=9, h=3, data={109, 3, 109, 3, 109, 3, 109, 3, 130, 3, 109, 3, 109, 3, 109, 3, 109, 3, 109, 3, 109, 3, 109, 3, 109, 3, 150}, refresh=true}
end

-- 315 only
local _0c264f=||do
	setMapLayer{layer=1, x=36, y=9, w=9, h=3, data={109, 2, 109, 2, 109, 2, 109, 2, 130, 2, 109, 2, 109, 2, 109, 2, 109, 2, 109, 2, 109, 2, 109, 2, 109, 2, 150}, refresh=true}
end

-- 315 only
local _0c268e=||do
	setMapLayer{layer=1, x=18, y=22, w=3, h=3, data={17, 17, 17, 28, 28, 28, 17, 17, 17}}
	setMapLayer{layer=2, x=18, y=22, w=3, h=3, data={52, 52, 52, 146, 150, 146, 52, 52, 52}}
	refreshMapLayerChanges()
end

-- 315 only
local _0c2670=||do
	setMapLayer{layer=1, x=18, y=22, w=3, h=3, data={17, 28, 17, 17, 28, 17, 17, 28, 17}}
	setMapLayer{layer=2, x=18, y=22, w=3, h=3, data={52, 150, 52, 52, 150, 52, 52, 150, 52}}
	refreshMapLayerChanges()
end

-- 315 only
local _0c26b9=||do
	setMapLayer{layer=2, x=8, y=24, w=1, h=1, data={150}, refresh=true}
	setMapLayer{layer=2, x=6, y=24, w=1, h=1, data={103}, refresh=true}
end

-- 315 only
local _0c26ac=||do
	setMapLayer{layer=2, x=8, y=24, w=1, h=1, data={52}, refresh=true}
	setMapLayer{layer=2, x=6, y=24, w=1, h=1, data={52}, refresh=true}
end

-- 315 only
local _0c26db=||do
	setMapLayer{layer=1, x=10, y=35, w=3, h=5, data={28, 28, 28, 28, 28, 28, 28, 28, 28, 28, 28, 28, 28, 28, 28}}
	setMapLayer{layer=2, x=10, y=35, w=3, h=5, data={107, 107, 107, 48, 49, 50, 90, 150, 92, 76, 150, 74, 150, 75, 150}}
	refreshMapLayerChanges()
end

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=138, background=63}
	PostBattle()
	objSetVisible(16, false)
	eventFlagSet(1692, false)
	fadeIn()
	waitForFade()
	_0c1f9f()
	setUserControl(true)
end

map.touch[59]=||do
	if (not eventFlagGet(433) or not eventFlagGet(724))
	and (not eventFlagGet(433) or not eventFlagGet(725))
	then
		return
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.touch[60]=||do
	if (not eventFlagGet(435) or not eventFlagGet(724))
	and (not eventFlagGet(435) or not eventFlagGet(725))
	then
		return
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.touch[64]=||do
	if not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
end
map.touch[65]=||do
	if not eventFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
end

map.start=||do
	if not eventFlagGet(720) then
		for i=1,6 do
			changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		end
		if not eventFlagGet(559) then goto _0c244f_2 end
	end
	--_0c244f
	objEnableCollisionEvent(16, true)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
::_0c244f_2::
	if not (eventFlagGet(674) or eventFlagGet(678)) then
		_0c2523()
		if not eventFlagGet(559) then goto _0c246e_2 end
	end
	--_0c246e
	_0c251b()
::_0c246e_2::
	if not (eventFlagGet(675) or eventFlagGet(679)) then
		_0c2533()
		if not eventFlagGet(559) then goto _0c2488_2 end
	end
	--_0c2488
	_0c252b()
::_0c2488_2::
	if not eventFlagGet(676) then
		_0c254d()
		if not eventFlagGet(559) then goto _0c249c_2 end
	end
	--_0c249c
	_0c253b()
::_0c249c_2::
	if eventFlagGet(677) then
		--_0c255f
		setMapLayer{layer=1, x=24, y=46, w=1, h=2, data={110, 126}, refresh=true}
		setMapLayer{layer=1, x=24, y=44, w=1, h=4, data={110, 126, 110, 110}, refresh=true}
	end
	if not eventFlagGet(681) then
		_0c2596()
		if not eventFlagGet(559) then goto _0c24ba_2 end
	end
	--_0c24ba
	_0c25b2()
::_0c24ba_2::
	if not eventFlagGet(721) then
		_0c262e()
		if not eventFlagGet(559) then goto _0c24ce_2 end
	end
	--_0c24ce
	_0c264f()
::_0c24ce_2::
	if not (eventFlagGet(722) or eventFlagGet(723)) then
		_0c268e()
		if not eventFlagGet(559) then goto _0c24e8_2 end
	end
	--_0c24e8
	_0c2670()
::_0c24e8_2::
	if not (eventFlagGet(724) or eventFlagGet(725)) then
		_0c26b9()
		if not eventFlagGet(559) then goto _0c2502_2 end
	end
	--_0c2502
	_0c26ac()
::_0c2502_2::
	if eventFlagGet(720) then
		--_0c26c6
		setMapLayer{layer=1, x=19, y=15, w=1, h=1, data={28}}
		setMapLayer{layer=1, x=24, y=26, w=1, h=1, data={28}}
		refreshMapLayerChanges()
		for i=1,31 do
			changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		end
	end
	if eventFlagGet(726) then
		_0c26db()
	end
end

-- hmm not working for first party...
map.touch[0]=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417)
	or eventFlagGet(674)
	then
		--_0c2717
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418)
		or eventFlagGet(678)
		then
			return
		end
		eventFlagSet(678, true)
	else
		eventFlagSet(674, true)
	end
	playSound(187)
	_0c251b()
end

map.touch[1]=map.touch[2]:=map.touch[3]:=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417) or not eventFlagGet(674) then
		--_0c273b
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418) or not eventFlagGet(678) then return end
		playSound(187)
		_0c2523()
		eventFlagSet(678, false)
	else
		playSound(187)
		_0c2523()
		eventFlagSet(674, false)
	end
end

map.touch[4]=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417) or eventFlagGet(675) then
		--_0c275f
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418) or eventFlagGet(679) then return end
		eventFlagSet(679, true)
	else
		eventFlagSet(675, true)
	end
	playSound(187)
	_0c252b()
end

map.touch[5]=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417) or not eventFlagGet(675) then
		--_0c2783
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418) or not eventFlagGet(679) then return end
		playSound(187)
		_0c2533()
		eventFlagSet(679, false)
	else
		playSound(187)
		_0c2533()
		eventFlagSet(675, false)
	end
end
map.touch[6]=||do
	if eventFlagGet(676) then return end
	eventFlagSet(676, true)
	playSound(46)
	_0c253b()
end
map.touch[7]=map.touch[8]:=map.touch[9]:=||do
	if not eventFlagGet(676) then return end
	eventFlagSet(676, false)
	playSound(46)
	_0c254d()
end
map.touch[10]=map.touch[11]:=map.touch[12]:=map.touch[13]:=map.touch[14]:=map.touch[15]:=||do
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) and not eventFlagGet(708) and not eventFlagGet(676) then
		_0c27d7()
		eventFlagSet(708, true)
	end
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(418) or eventFlagGet(712) or eventFlagGet(676) then return end
	_0c27d7()
	eventFlagSet(712, true)
	setUserControl(true)
end

map.touch[16]=||do
	if eventFlagGet(677) then return end
	shakeScreen(242)
	playSound(169)
	setMapLayer{layer=1, x=24, y=44, w=1, h=1, data={241}}
	setMapLayer{layer=2, x=24, y=45, w=1, h=1, data={16}}
	refreshMapLayerChanges()
	_0cd994()
	setMap{mapIndex=313, dir=2, pos={0x19, 0x2c}, noFadeIn=true, useStartEvent=true}
	setScreenLocked(true)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
	end}
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	setScreenLocked(false)
	eventFlagSet(460, false)
	setUserControl(true)
end
map.touch[17]=||do
	if eventFlagGet(677) then return end
	eventFlagSet(677, true)
	playSound(169)
	setMapLayer{layer=1, x=24, y=46, w=1, h=2, data={110, 126}, refresh=true}
	sleep(1/4)
	playSound(169)
	setMapLayer{layer=1, x=24, y=44, w=1, h=4, data={110, 126, 110, 110}, refresh=true}
	setUserControl(true)
end

map.touch[26]=||do
	if eventFlagGet(681) then return end
	eventFlagSet(681, true)
	playSound(46)
	_0c25b2()
end
map.touch[27]=map.touch[28]:=map.touch[29]:=map.touch[30]:=||do
	if not eventFlagGet(681) then return end
	eventFlagSet(681, false)
	playSound(46)
	_0c2596()
end
map.touch[18]=map.touch[19]:=map.touch[20]:=map.touch[21]:=map.touch[22]:=map.touch[23]:=map.touch[24]:=map.touch[25]:=||do
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) and not eventFlagGet(708) and not eventFlagGet(681) then
		_0c27d7()
		eventFlagSet(708, true)
	end
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(418) or eventFlagGet(712) or eventFlagGet(681) then return end
	_0c27d7()
	eventFlagSet(712, true)
	setUserControl(true)
end

map.touch[31]=||do
	if eventFlagGet(721) then return end
	eventFlagSet(721, true)
	playSound(46)
	_0c264f()
end
map.touch[32]=map.touch[33]:=map.touch[34]:=map.touch[35]:=||do
	if not eventFlagGet(721) then return end
	eventFlagSet(721, false)
	playSound(46)
	_0c262e()
end
map.touch[36]=map.touch[37]:=map.touch[38]:=map.touch[39]:=map.touch[40]:=map.touch[41]:=map.touch[42]:=map.touch[43]:=map.touch[44]:=map.touch[45]:=map.touch[46]:=map.touch[47]:=map.touch[48]:=||do
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) and not eventFlagGet(708) and not eventFlagGet(721) then
		_0c27d7()
		eventFlagSet(708, true)
	end
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(418) or eventFlagGet(712) or eventFlagGet(721) then return end
	_0c27d7()
	eventFlagSet(712, true)
	setUserControl(true)
end
map.touch[49]=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417) or eventFlagGet(722) then
		--_0c2999
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418) or eventFlagGet(723) then return end
		eventFlagSet(723, true)
		playSound(187)
		_0c2670()
	else
		eventFlagSet(722, true)
		playSound(187)
		_0c2670()
	end
end
map.touch[50]=map.touch[51]:=map.touch[52]:=map.touch[53]:=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417) or not eventFlagGet(722) then
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418) or not eventFlagGet(723) then return end
		playSound(187)
		_0c268e()
		eventFlagSet(723, false)
	else
		playSound(187)
		_0c268e()
		eventFlagSet(722, false)
	end
end
map.touch[54]=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417) or eventFlagGet(724) then
		--_0c29e3
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418) or eventFlagGet(725) then return end
		eventFlagSet(725, true)
		eventFlagSet(682, true)
		playSound(187)
		_0c26ac()
	else
		eventFlagSet(724, true)
		eventFlagSet(682, true)
		playSound(187)
		_0c26ac()
	end
end
map.touch[55]=map.touch[56]:=map.touch[57]:=||do
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(417) or not eventFlagGet(724) then
		--_0c2a0b
		setCharSwitchFlags(0xe4)
		if not eventFlagGet(418) or not eventFlagGet(725) then return end
		playSound(187)
		_0c26b9()
		eventFlagSet(725, false)
		eventFlagSet(682, false)
	else
		playSound(187)
		_0c26b9()
		eventFlagSet(724, false)
		eventFlagSet(682, false)
	end
end
map.touch[58]=||do
	if eventFlagGet(720) or not eventFlagGet(432) or not eventFlagGet(436) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	playSound(150)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	playSound(234)
	for i=1,8 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		sleep(1/4)
	end
	for i=1,24 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	setMapLayer{layer=1, x=19, y=15, w=1, h=1, data={28}}
	setMapLayer{layer=1, x=24, y=26, w=1, h=1, data={28}}
	setMapLayer{layer=1, x=13, y=29, w=4, h=1, data={95, 175, 175, 95}}
	refreshMapLayerChanges()
	setScreenLocked(false)
	setMap{mapIndex=313, dir=0, pos={0x0a, 0x10}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	fadeIn()
	waitForFade()
	playSound(95)
	for i=1,8 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
		sleep(1/4)
	end
	for i=1,16 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
		sleep(8/60)
	end
	for i=1,2 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 7, 7}
		sleep(8/60)
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 6, 6}
		sleep(8/60)
	end
	for i=1,4 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 5, 5}
		sleep(8/60)
	end
	sleep(2)
	eventFlagSet(720, true)
	eventFlagSet(1692, true)
	setMap{mapIndex=315, dir=2, pos={0x13, 0x0a}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn(8)
	waitForFade()
	setUserControl(true)
end
map.touch[61]=||do
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) and not eventFlagGet(709) then
		eventFlagSet(709, true)
		playSound(150)
		if not eventFlagGet(559) then goto _0c2abf_2 end
	end
	--_0c2abf
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(418) or eventFlagGet(713) then return end
	eventFlagSet(713, true)
	playSound(150)
::_0c2abf_2::
	if eventFlagGet(710) then
		_0c26db()
		shakeScreen(242)
		playSound(187)
		eventFlagSet(726, true)
		setUserControl(true)
	--_0c2ade
	elseif not eventFlagGet(714) then
		_0c26db()
		shakeScreen(242)
		playSound(187)
		eventFlagSet(726, true)
		setUserControl(true)
	end
end

map.touch[62]=||do
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) and not eventFlagGet(710) then
		eventFlagSet(710, true)
		playSound(150)
		if not eventFlagGet(559) then goto _0c2b03_2 end
	end
	--_0c2b03
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(418) or eventFlagGet(714) then return end
	eventFlagSet(714, true)
	playSound(150)
::_0c2b03_2::
	if eventFlagGet(709) then
		_0c26db()
		shakeScreen(242)
		playSound(187)
		eventFlagSet(726, true)
		setUserControl(true)
	else
		--_0c2b22
		if not eventFlagGet(713) then return end
		_0c26db()
		shakeScreen(242)
		playSound(187)
		eventFlagSet(726, true)
		setUserControl(true)
	end
end

return map
