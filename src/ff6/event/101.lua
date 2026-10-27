local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map101_ ----------------
--- Mt. Kolts: Exit

local _0a8482 = commonEvents!._0a8482

map.npc[1]=||do
	_0a8482()
	setMap{mapIndex=0, dir=2, pos={0x62, 0x5d}}
	endScript()
end

return map
