return |env|do setfenv(1, env)
---------------- map133_ ----------------
-- Phantom Forest: Recovery Spring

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

map133_touch1 = assert(map70_touch2)
map133_touch2 = assert(map70_touch2)
map133_touch3 = assert(map70_touch2)
map133_touch4 = assert(map70_touch2)

map133_touch5=||do
	if not mapFlagGet(433) or not mapFlagGet(436) then return end
	_0ba3ec()
end

end	-- setfenv
