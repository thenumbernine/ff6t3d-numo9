local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map321_ ----------------
-- Phantom Train: 3rd Train Car (Cyan's Dream)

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

map.start=||do
	--begin _0b8d1d
	if not mapFlagGet(388) then
		setMapLayer{layer=1, x=22, y=3, w=1, h=1, data={61}}
		setMapLayer{layer=1, x=17, y=5, w=3, h=2, data={25, 12, 137, 43, 8, 43}}
		setMapLayer{layer=2, x=17, y=4, w=3, h=1, data={34, 18, 37}}
	else
		setMapLayer{layer=1, x=22, y=3, w=1, h=1, data={46}}
		setMapLayer{layer=1, x=17, y=5, w=3, h=2, data={12, 137, 25, 8, 43, 43}}
		setMapLayer{layer=2, x=17, y=4, w=3, h=1, data={18, 37, 34}}
	end
	refreshMapLayerChanges()
	--end _0b8d1d

	--begin _0b8d59
	if not mapFlagGet(389) then
		setMapLayer{layer=1, x=17, y=3, w=1, h=1, data={61}}
		setMapLayer{layer=1, x=12, y=8, w=4, h=2, data={43, 43, 136, 137, 43, 43, 152, 43}}
		setMapLayer{layer=2, x=12, y=7, w=4, h=1, data={34, 34, 18, 37}}
		refreshMapLayerChanges()
	else
		setMapLayer{layer=1, x=17, y=3, w=1, h=1, data={46}}
		setMapLayer{layer=1, x=13, y=8, w=3, h=3, data={49, 48, 11, 43, 43, 27, 1, 1, 1}}
		setMapLayer{layer=2, x=13, y=7, w=3, h=1, data={35, 36, 19}}
		refreshMapLayerChanges()
	end
	--end _0b8d59

	--begin _0b8d9b
	if not mapFlagGet(390) then
		setMapLayer{layer=1, x=14, y=3, w=1, h=1, data={61}}
		setMapLayer{layer=1, x=19, y=7, w=1, h=4, data={53, 53, 69, 1}}
		refreshMapLayerChanges()
	else
		setMapLayer{layer=1, x=14, y=3, w=1, h=1, data={46}}
		setMapLayer{layer=1, x=19, y=7, w=1, h=4, data={43, 53, 53, 30}}
		refreshMapLayerChanges()
	end
	--end _0b8d9b

	_0b6a5e()	-- cyans-dream
	_0b9013()	-- cyans-dream
	_0b9027()	-- cyans-dream
	_0b903b()	-- cyans-dream
	_0b904f()	-- cyans-dream
	_0b9063()	-- cyans-dream
	_0b9077()	-- cyans-dream

	if mapFlagGet(378) then
		setMapLayer{layer=1, x=4, y=4, w=2, h=5, data={151, 246, 151, 155, 218, 218, 218, 218, 218, 218}}
		setMapLayer{layer=2, x=4, y=7, w=1, h=2, data={96, 150}}
		refreshMapLayerChanges()
	end
end

map.touch[0]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	_0b6ac3()	-- common
	if mapFlagGet(388) then
		setMapLayer{layer=1, x=22, y=3, w=1, h=1, data={61}, refresh=true}
		mapFlagSet(388, false)
		_0b6acd()	-- common
		setMapLayer{layer=1, x=17, y=5, w=3, h=2, data={25, 12, 137, 43, 8, 43}}
		setMapLayer{layer=2, x=17, y=4, w=3, h=1, data={34, 18, 37}}
		refreshMapLayerChanges()
		sleep(1/2)
		shakeScreen(248)
	else
		setMapLayer{layer=1, x=22, y=3, w=1, h=1, data={46}, refresh=true}
		mapFlagSet(388, true)
		_0b6acd()	-- common
		setMapLayer{layer=1, x=17, y=5, w=3, h=2, data={12, 137, 25, 8, 43, 43}}
		setMapLayer{layer=2, x=17, y=4, w=3, h=1, data={18, 37, 34}}
		refreshMapLayerChanges()
		sleep(1/2)
		shakeScreen(248)
	end
end

map.touch[1]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	_0b6ac3()	-- common
	if mapFlagGet(389) then
		setMapLayer{layer=1, x=17, y=3, w=1, h=1, data={61}, refresh=true}
		mapFlagSet(389, false)
		_0b6acd()	-- common
		setMapLayer{layer=1, x=12, y=8, w=4, h=2, data={43, 43, 136, 137, 43, 43, 152, 43}}
		setMapLayer{layer=2, x=12, y=7, w=4, h=1, data={34, 34, 18, 37}}
		refreshMapLayerChanges()
		sleep(1/2)
		shakeScreen(248)
	else
		setMapLayer{layer=1, x=17, y=3, w=1, h=1, data={46}, refresh=true}
		mapFlagSet(389, true)
		_0b6acd()	-- common
		setMapLayer{layer=1, x=13, y=8, w=3, h=3, data={49, 48, 11, 43, 43, 27, 1, 1, 1}}
		setMapLayer{layer=2, x=13, y=7, w=3, h=1, data={35, 36, 19}}
		refreshMapLayerChanges()
		sleep(1/2)
		shakeScreen(248)
	end
end

map.touch[2]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	_0b6ac3()	-- common
	if mapFlagGet(390) then
		setMapLayer{layer=1, x=14, y=3, w=1, h=1, data={61}, refresh=true}
		mapFlagSet(390, false)
		_0b6acd()	-- common
		setMapLayer{layer=1, x=19, y=7, w=1, h=4, data={53, 53, 69, 1}, refresh=true}
		sleep(1/2)
		shakeScreen(248)
	else
		setMapLayer{layer=1, x=14, y=3, w=1, h=1, data={46}, refresh=true}
		mapFlagSet(390, true)
		_0b6acd()	-- common
		setMapLayer{layer=1, x=19, y=7, w=1, h=4, data={43, 53, 53, 30}, refresh=true}
		sleep(1/2)
		shakeScreen(248)
	end
end

map.touch[3]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	_0b6ac3()	-- common
	if mapFlagGet(378) or mapFlagGet(497) or mapFlagGet(498) or not mapFlagGet(499) or not mapFlagGet(500) or not mapFlagGet(501) or mapFlagGet(502) then
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={46}, refresh=true}
		sleep(3/4)
		playSound(150)
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={61}, refresh=true}
	else
		sleep(1/2)
		setMapLayer{layer=1, x=9, y=3, w=1, h=1, data={46}, refresh=true}
		shakeScreen(251)
		playSound(187)
		setMapLayer{layer=1, x=4, y=4, w=2, h=5, data={151, 246, 151, 155, 218, 218, 218, 218, 218, 218}}
		setMapLayer{layer=2, x=4, y=7, w=1, h=2, data={96, 150}}
		refreshMapLayerChanges()
		sleep(1/2)
		shakeScreen(248)
		mapFlagSet(378, true)
	end
end

local map144 = require 'ff6.event.144'
map.touch[4] = map144.touch![13]
map.touch[5] = map144.touch![14]
map.touch[6] = map144.touch![15]
map.touch[7] = map144.touch![16]
map.touch[8] = map144.touch![17]
map.touch[9] = map144.touch![18]

return map
