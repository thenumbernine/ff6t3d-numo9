return |env|do setfenv(1, env)
---------------- map133_ ----------------
-- Phantom Forest: Recovery Spring

local map70_touch2 = require 'ff6.event.70'.touch![2]

map133_touch0=||do
	if mapFlagGet(402) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 2)
	end}
	mapFlagSet(402, true)
	_0ba3ec()
end

map133_touch1 = map70_touch2
map133_touch2 = map70_touch2
map133_touch3 = map70_touch2
map133_touch4 = map70_touch2

map133_touch5=||do
	if mapFlagGet(433) and mapFlagGet(436) then
		return _0ba3ec()
	end
end

end	-- setfenv
