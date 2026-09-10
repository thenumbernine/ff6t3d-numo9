return |env|do setfenv(1, env)
---------------- map114_ ----------------
-- Lete River: Caves

map114_touch0 = assert(SavePoint)
map114_touch1 = assert(SavePoint)

map114_start=||do
	playSong(0)
	spcInterrupt(0x961e10)
	changeMapPalette(15, 11)
end

map114_touch2=||do
	if not mapFlagGet(434) then return end
	PartySetNotSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		changeLayerPriority(0)
	end}
	deleteObj(16)
	sortObjects()
	objSetVisible(16, false)
	_0b050f()
	playSound(206)
	shakeScreen(129)
	PartySetSolid()
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 49, false)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 2)
	end}
	objWaitFor(49)
	setMap{mapIndex=113, dir=1, pos={0x44, 0x38}, useStartEvent=true}
	if mapFlagGet(374) then return end
	return _0b07cc()
end

map114_touch3=||do
	if not mapFlagGet(434) then return end
	PartySetNotSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 3)
		changeLayerPriority(0)
	end}
	deleteObj(17)
	sortObjects()
	objSetVisible(17, false)
	_0b050f()
	playSound(206)
	shakeScreen(129)
	PartySetSolid()
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 49, false)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 5)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 4)
		objSetSpeed(objIndex, 3)
	end}
	objWaitFor(49)
	setMap{mapIndex=113, dir=0, pos={0x49, 0x18}, useStartEvent=true}
	if not mapFlagGet(374) then return _0b0869() end
end

end	-- setfenv
