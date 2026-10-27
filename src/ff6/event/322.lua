local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map322_ ----------------
-- Phantom Train: 1st Train Car (Cyan's Dream)

local commonEvents = require 'ff6.event.common'
local _0b6a55 = commonEvents!._0b6a55

local _0b8cb0 = require 'ff6.event.phantom-train'!._0b8cb0

map.touch[0] = commonEvents!.SavePoint

map.start=||do
	_0b8cb0()	-- phantom-train
	_0b6a55()	-- common
end

return map
