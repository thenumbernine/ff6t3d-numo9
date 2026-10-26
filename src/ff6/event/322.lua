local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map322_ ----------------
-- Phantom Train: 1st Train Car (Cyan's Dream)

local _0b8cb0 = require 'ff6.event.phantom-train'!._0b8cb0

map.touch[0] = require 'ff6.event.common'!.SavePoint

map.start=||do
	_0b8cb0()	-- phantom-train
	_0b6a55()	-- common
end

return map
