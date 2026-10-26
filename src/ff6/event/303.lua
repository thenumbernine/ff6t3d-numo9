local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map303_ ----------------
-- Kefka's Tower

local map334 = require 'ff6.event.334'
map.touch[2] = map334.touch![11]
map.touch[1] = map334.touch![10]
map.touch[0] = map334.touch![13]

map.touch[3]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 3)
		objEnableAnimation(objIndex)
	end}
end

return map
