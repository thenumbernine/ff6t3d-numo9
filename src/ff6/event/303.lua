return |env|do setfenv(1, env)
---------------- map303_ ----------------
-- Kefka's Tower

map303_touch2 = assert(map334_touch11)
map303_touch1 = assert(map334_touch10)
map303_touch0 = assert(map334_touch13)

map303_touch3=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 3)
		objEnableAnimation(objIndex)
	end}
end

end	-- setfenv
