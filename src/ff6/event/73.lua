return |env|do setfenv(1, env)
---------------- map73_ ----------------
-- Cave to South Figaro: Turtle Room (Terra/Locke/Edgar)

map73_touch0=||do
	if mapFlagGet(177) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	mapFlagSet(177, true)
	_0ba3ec()
end

-- also map70_touch2, map133_touch1, map133_touch2, map133_touch3, map133_touch4:
-- TODO put in common?
map73_touch1=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	_0ba3ec()
end

end	-- setfenv
