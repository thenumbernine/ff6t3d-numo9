local env = require 'ff6.events-env'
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
	mapFlagSet(505, false)
	mapFlagSet(506, false)
	stopTimer(0)
end
timerAddrs[0x0b92db] = assert(_0b92db)

-- also map321_touch4
map.touch[13]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(166)
	if mapFlagGet(497) then
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={18}, refresh=true}
		mapFlagSet(497, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={19}, refresh=true}
		mapFlagSet(497, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch5
map.touch[14]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(166)
	if mapFlagGet(498) then
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={18}, refresh=true}
		mapFlagSet(498, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={19}, refresh=true}
		mapFlagSet(498, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch6
map.touch[15]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(166)
	if mapFlagGet(499) then
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={18}, refresh=true}
		mapFlagSet(499, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={19}, refresh=true}
		mapFlagSet(499, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch7
map.touch[16]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(166)
	if mapFlagGet(500) then
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={18}, refresh=true}
		mapFlagSet(500, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={19}, refresh=true}
		mapFlagSet(500, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch8
map.touch[17]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(166)
	if mapFlagGet(501) then
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={18}, refresh=true}
		mapFlagSet(501, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={19}, refresh=true}
		mapFlagSet(501, true)
		setUserControl(true)
		sleep(1/2)
	end
end

-- also map321_touch9
map.touch[18]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(166)
	if mapFlagGet(502) then
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={18}, refresh=true}
		mapFlagSet(502, false)
		setUserControl(true)
		sleep(1/2)
	else
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={19}, refresh=true}
		mapFlagSet(502, true)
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
	if not mapFlagGet(503) then
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={61}, refresh=true}
	else
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={46}, refresh=true}
	end
	--end _0b908b

	--begin _0b90ce
	setMapLayer{layer=1, x=27, y=3, w=1, h=1, data={61}}
	if mapFlagGet(510)
	or (
		not mapFlagGet(507)
		and not mapFlagGet(506)
	) then
		setMapLayer{layer=1, x=24, y=5, w=1, h=2, data={26, 52}}
		setMapLayer{layer=2, x=24, y=4, w=1, h=2, data={1, 2}}
	elseif not mapFlagGet(510)
	and mapFlagGet(507)
	then
		setMapLayer{layer=1, x=24, y=5, w=1, h=2, data={52, 44}}
		setMapLayer{layer=2, x=24, y=4, w=1, h=2, data={2, 1}}
		setMapLayer{layer=1, x=26, y=5, w=1, h=2, data={64, 52}}
		setMapLayer{layer=2, x=26, y=4, w=1, h=2, data={1, 2}}
	end
	refreshMapLayerChanges()
	--end _0b90ce

	--begin _0b91d3
	if mapFlagGet(382) then
		_0b91e0()
	elseif mapFlagGet(384) then
		_0b91e8()
	end
	--end _0b91d3

	if mapFlagGet(470) then return _0b91cc() end
end

map.touch[12]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	_0b6ac3()	-- common
	if mapFlagGet(503) then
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
		mapFlagSet(497, true)
		mapFlagSet(498, true)
		mapFlagSet(502, true)
		mapFlagSet(499, false)
		mapFlagSet(500, false)
		mapFlagSet(501, false)
		mapFlagSet(503, false)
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
		mapFlagSet(497, false)
		mapFlagSet(498, false)
		mapFlagSet(502, false)
		mapFlagSet(499, true)
		mapFlagSet(500, true)
		mapFlagSet(501, true)
		mapFlagSet(503, true)
		setUserControl(true)
		sleep(1/2)
	end
end

map.touch[4]=||do
	if not mapFlagGet(436) or not mapFlagGet(432) then return end
	dialog("Memorize the positions.\nThis knowledge might save you.", {hideBG=true,bottomOfScreen=true})
end

map.touch[5]=||do
	if mapFlagGet(470) or not mapFlagGet(436) or not mapFlagGet(432) then return end
	playSound(166)
	_0b91cc()
	dialog("\n    Received “Lump of Metal.”", {bottomOfScreen=true})
	mapFlagSet(470, true)
end

map.touch[6]=||do
	if mapFlagGet(432) and mapFlagGet(436) and not mapFlagGet(391) and mapFlagGet(470) then
		map.touch[7]()
		mapFlagSet(382, true)
		return
	end
	--_0b9203
	if mapFlagGet(391) or mapFlagGet(437) or not mapFlagGet(432) then return end
	mapFlagSet(437, true)
	_0b6acd()	-- common
	_0b91e0()
	sleep(1/4)
	shakeScreen(248)
	mapFlagSet(504, true)
end

map.touch[8]=||do
	if mapFlagGet(432) and mapFlagGet(436) and not mapFlagGet(391) and mapFlagGet(470) then
		map.touch[7]()
		mapFlagSet(384, true)
		return
	end
	--_0b9230
	if mapFlagGet(391) or mapFlagGet(437) or not mapFlagGet(432) then return end
	mapFlagSet(437, true)
	_0b6acd()	-- common
	_0b91e8()
	sleep(1/4)
	shakeScreen(248)
	mapFlagSet(504, true)
end

map.touch[9]=map.touch[10]:=map.touch[11]:=||do
	if mapFlagGet(391) or not mapFlagGet(504) or mapFlagGet(437) then return end
	mapFlagSet(437, true)
	_0b6acd()	-- common
	setMapLayer{layer=1, x=13, y=7, w=3, h=1, data={43, 18, 43}, refresh=true}
	sleep(1/4)
	shakeScreen(248)
	mapFlagSet(504, false)
end

map.touch[7]=||do
	if not mapFlagGet(436) or not mapFlagGet(470) or mapFlagGet(391) or not mapFlagGet(432) then return map.touch[9]() end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	playSound(218)
	shakeScreen(251)
	mapFlagSet(1354, false)
	mapFlagSet(391, true)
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
	if not mapFlagGet(432) or not mapFlagGet(436) or mapFlagGet(510) or mapFlagGet(507) then return end
	_0b6ac3()	-- common

	if mapFlagGet(506) then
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
		mapFlagSet(507, true)
	elseif mapFlagGet(505) then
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
		mapFlagSet(505, true)
		mapFlagSet(506, true)
		startTimer{duration=240, timerIndex=0, pauseInMenu=true, cb=0x0b92db}
	end
end

map.touch[1]=map.touch[2]:=map.touch[3]:=||do
	stopTimer(0)
	mapFlagSet(510, true)
end

return map
