local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map144_ ----------------
-- Phantom Train: 2nd Train Car (Cyan's Dream)

local commonEvents = require 'ff6.event.common'
local _0b6acd = commonEvents!._0b6acd
local _0b6ac3 = commonEvents!._0b6ac3

local cyansDreamEvents = reuqire 'ff6.event.cyans-dream'
local _0b6a5e = cyansDreamEvents!._0b6a5e
local _0b9013 = cyansDreamEvents!._0b9013
local _0b9027 = cyansDreamEvents!._0b9027
local _0b903b = cyansDreamEvents!._0b903b
local _0b904f = cyansDreamEvents!._0b904f
local _0b9063 = cyansDreamEvents!._0b9063
local _0b9077 = cyansDreamEvents!._0b9077

-- 144 only
local _0b91cc=||do
	setMapLayer{layer=1, x=3, y=5, w=1, h=1, data={18}, refresh=true}
end

-- 144 only
local _0b91e0=||do
	setMapLayer{layer=1, x=13, y=7, w=2, h=1, data={18, 43}, refresh=true}
end

-- 144 only
local _0b91e8=||do
	setMapLayer{layer=1, x=14, y=7, w=2, h=1, data={43, 18}, refresh=true}
end

-- map.touch[0] only
local _0b92db=||do
	setUserControl(false)
	setMapLayer{layer=1, x=27, y=3, w=1, h=1, data={61}, refresh=true}
	sleep(1/2)
	shakeScreen(251)
	playSound(187)
	setMapLayer{layer=1, x=24, y=5, w=1, h=2, data={52, 44}}
	setMapLayer{layer=2, x=24, y=4, w=1, h=2, data={2, 1}}
	refreshMapLayerChanges()
	sleep(1/2)
	shakeScreen(248)
	eventFlagSet(505, false)
	eventFlagSet(506, false)
	stopTimer(0)
end
timerAddrs[0x0b92db] = assert(_0b92db)

-- also map321_touch4
map.touch[13]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(166)
	if eventFlagGet(497) then
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(497, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={19}, refresh=true}
		eventFlagSet(497, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch5
map.touch[14]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(166)
	if eventFlagGet(498) then
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(498, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={19}, refresh=true}
		eventFlagSet(498, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch6
map.touch[15]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(166)
	if eventFlagGet(499) then
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(499, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={19}, refresh=true}
		eventFlagSet(499, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch7
map.touch[16]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(166)
	if eventFlagGet(500) then
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(500, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={19}, refresh=true}
		eventFlagSet(500, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch8
map.touch[17]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(166)
	if eventFlagGet(501) then
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(501, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={19}, refresh=true}
		eventFlagSet(501, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch9
map.touch[18]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(166)
	if eventFlagGet(502) then
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(502, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={19}, refresh=true}
		eventFlagSet(502, true)
		setUserControl(true)
		sleep(1/2)
	end
end

map.start=||do
	_0b6a5e()	-- cyans-dream
	_0b9013()	-- cyans-dream
	_0b9027()	-- cyans-dream
	_0b903b()	-- cyans-dream
	_0b904f()	-- cyans-dream
	_0b9063()	-- cyans-dream
	_0b9077()	-- cyans-dream

	--begin _0b908b
	if not eventFlagGet(503) then
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={61}, refresh=true}
	else
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={46}, refresh=true}
	end
	--end _0b908b

	--begin _0b90ce
	setMapLayer{layer=1, x=27, y=3, w=1, h=1, data={61}}
	if eventFlagGet(510)
	or (
		not eventFlagGet(507)
		and not eventFlagGet(506)
	) then
		setMapLayer{layer=1, x=24, y=5, w=1, h=2, data={26, 52}}
		setMapLayer{layer=2, x=24, y=4, w=1, h=2, data={1, 2}}
	elseif not eventFlagGet(510)
	and eventFlagGet(507)
	then
		setMapLayer{layer=1, x=24, y=5, w=1, h=2, data={52, 44}}
		setMapLayer{layer=2, x=24, y=4, w=1, h=2, data={2, 1}}
		setMapLayer{layer=1, x=26, y=5, w=1, h=2, data={64, 52}}
		setMapLayer{layer=2, x=26, y=4, w=1, h=2, data={1, 2}}
	end
	refreshMapLayerChanges()
	--end _0b90ce

	--begin _0b91d3
	if eventFlagGet(382) then
		_0b91e0()
	elseif eventFlagGet(384) then
		_0b91e8()
	end
	--end _0b91d3

	if eventFlagGet(470) then return _0b91cc() end
end

map.touch[12]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0b6ac3()	-- common
	if eventFlagGet(503) then
		--_0b916b
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={61}, refresh=true}
		sleep(1/4)
		playSound(166)
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={18}}
		refreshMapLayerChanges()
		eventFlagSet(497, true)
		eventFlagSet(498, true)
		eventFlagSet(502, true)
		eventFlagSet(499, false)
		eventFlagSet(500, false)
		eventFlagSet(501, false)
		eventFlagSet(503, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={46}, refresh=true}
		sleep(1/4)
		playSound(166)
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={18}}
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={19}}
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={19}}
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={19}}
		refreshMapLayerChanges()
		eventFlagSet(497, false)
		eventFlagSet(498, false)
		eventFlagSet(502, false)
		eventFlagSet(499, true)
		eventFlagSet(500, true)
		eventFlagSet(501, true)
		eventFlagSet(503, true)
		setUserControl(true)
		sleep(1/2)
	end
end

map.touch[4]=||do
	if not eventFlagGet(436) or not eventFlagGet(432) then return end
	dialog("Memorize the positions.\nThis knowledge might save you.", {hideBG=true,bottomOfScreen=true})
end

map.touch[5]=||do
	if eventFlagGet(470) or not eventFlagGet(436) or not eventFlagGet(432) then return end
	playSound(166)
	_0b91cc()
	dialog("\n    Received “Lump of Metal.”", {bottomOfScreen=true})
	eventFlagSet(470, true)
end

map.touch[6]=||do
	if eventFlagGet(432) and eventFlagGet(436) and not eventFlagGet(391) and eventFlagGet(470) then
		map.touch[7]()
		eventFlagSet(382, true)
		return
	end
	--_0b9203
	if eventFlagGet(391) or eventFlagGet(437) or not eventFlagGet(432) then return end
	eventFlagSet(437, true)
	_0b6acd()	-- common
	_0b91e0()
	sleep(1/4)
	shakeScreen(248)
	eventFlagSet(504, true)
end

map.touch[8]=||do
	if eventFlagGet(432) and eventFlagGet(436) and not eventFlagGet(391) and eventFlagGet(470) then
		map.touch[7]()
		eventFlagSet(384, true)
		return
	end
	--_0b9230
	if eventFlagGet(391) or eventFlagGet(437) or not eventFlagGet(432) then return end
	eventFlagSet(437, true)
	_0b6acd()	-- common
	_0b91e8()
	sleep(1/4)
	shakeScreen(248)
	eventFlagSet(504, true)
end

map.touch[9]=map.touch[10]:=map.touch[11]:=||do
	if eventFlagGet(391) or not eventFlagGet(504) or eventFlagGet(437) then return end
	eventFlagSet(437, true)
	_0b6acd()	-- common
	setMapLayer{layer=1, x=13, y=7, w=3, h=1, data={43, 18, 43}, refresh=true}
	sleep(1/4)
	shakeScreen(248)
	eventFlagSet(504, false)
end

map.touch[7]=||do
	if not eventFlagGet(436) or not eventFlagGet(470) or eventFlagGet(391) or not eventFlagGet(432) then return map.touch[9]() end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	playSound(218)
	shakeScreen(251)
	eventFlagSet(1354, false)
	eventFlagSet(391, true)
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	deleteObj(16)
	deleteObj(17)
	deleteObj(18)
	sleep(1/2)
	shakeScreen(248)
end

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) or eventFlagGet(510) or eventFlagGet(507) then return end
	_0b6ac3()	-- common

	if eventFlagGet(506) then
		--_0b9300
		stopTimer(0)
		setMapLayer{layer=1, x=27, y=3, w=1, h=1, data={61}, refresh=true}
		sleep(1/2)
		shakeScreen(251)
		playSound(187)
		setMapLayer{layer=1, x=24, y=5, w=1, h=2, data={52, 44}}
		setMapLayer{layer=2, x=24, y=4, w=1, h=2, data={2, 1}}
		setMapLayer{layer=1, x=26, y=5, w=1, h=2, data={64, 52}}
		setMapLayer{layer=2, x=26, y=4, w=1, h=2, data={1, 2}}
		refreshMapLayerChanges()
		sleep(1/2)
		shakeScreen(248)
		eventFlagSet(507, true)
	elseif eventFlagGet(505) then
		return _0b92db()
	else
		setMapLayer{layer=1, x=27, y=3, w=1, h=1, data={46}, refresh=true}
		sleep(1/2)
		shakeScreen(251)
		playSound(187)
		setMapLayer{layer=1, x=24, y=5, w=1, h=2, data={26, 52}}
		setMapLayer{layer=2, x=24, y=4, w=1, h=2, data={1, 2}}
		refreshMapLayerChanges()
		sleep(1/2)
		shakeScreen(248)
		eventFlagSet(505, true)
		eventFlagSet(506, true)
		startTimer{duration=240, timerIndex=0, pauseInMenu=true, cb=0x0b92db}
	end
end

map.touch[1]=map.touch[2]:=map.touch[3]:=||do
	stopTimer(0)
	eventFlagSet(510, true)
end

return map
