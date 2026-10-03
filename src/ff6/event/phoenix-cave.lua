return |env|do setfenv(1, env)
-- phoenix cave

-- 313, 315
_0c27d7=||do
	playSound(139)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	for i=1,3 do
		objIncHP(49, -128)
		objIncHP(50, -128)
		objIncHP(51, -128)
		objIncHP(52, -128)
		objIncHP(49, -2)
		objIncHP(50, -2)
		objIncHP(51, -2)
		objIncHP(52, -2)
	end
	for i=1,5 do
		objIncHP(49, -2)
		objIncHP(50, -2)
		objIncHP(51, -2)
		objIncHP(52, -2)
	end
end

end	-- setfenv
