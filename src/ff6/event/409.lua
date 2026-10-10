return |env|do setfenv(1, env)
---------------- map409_ ----------------
-- Kefka's Tower: Tube Room

-- also map355_touch8
map409_touch0=map409_touch2:=||do
	if not mapFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 28, true)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end

-- also map355_touch9
map409_touch1=map409_touch3:=||do
	if not mapFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 28, true)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
end

end	-- setfenv
