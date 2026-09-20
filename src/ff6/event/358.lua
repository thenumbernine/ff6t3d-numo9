return |env|do setfenv(1, env)
---------------- map358_ ----------------
-- Floating Island: Save Point

map358_touch1=||do
	if mapFlagGet(437) then return end
	setScreenLocked(true)
	playSound(48)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
		objSetVisible(objIndex, false)
	end}
	setMap{mapIndex=394, zUpper=true, dir=2, pos={0x5a, 0x2a}, noFadeIn=true, useStartEvent=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 90, 45)
	end}
	fadeIn()
	_0ad97a()
	objSetVisible(49, true)
	sortObjects()
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 3)
	end}
	sleep(1/4)
	_0ad995()
	objWaitFor(49)
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
end

map358_touch0 = assert(SavePoint)

end	-- setfenv
