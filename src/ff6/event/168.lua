return |env|do setfenv(1, env)
---------------- map168_ ----------------
-- Crescent Mountain: Exterior

map168_touch2=assert(map156_touch19)
map168_touch3=assert(map156_touch19)

map168_touch0=map168_touch1:=||do
	if not mapFlagGet(65) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	dialog"Jump?\n[PROMPT](Why not?)\n[PROMPT](You crazy?)"
	return callForDialogResult(
		||do
			setScreenLocked(true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 22, false)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 8)
				objEnableAnimation(objIndex)
			end}
			setScreenLocked(false)
			mapFlagSet(443, false)
			if not mapFlagGet(295) then return _0a8ae3() end
		end,
		assert(Return)
	)
end

end	-- setfenv
