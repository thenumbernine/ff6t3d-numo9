return |env|do setfenv(1, env)
---------------- map354_ ----------------
-- Kefka's Tower: Goddess/Skull Dragon Rooms

map354_touch3 = assert(SavePoint)

map354_start=||do
	changeMapPalette(15, 16)
	setMapLayer{layer=1, x=77, y=30, w=1, h=4, data={101, 117, 117, 113}, refresh=true}
end

map354_touch0=map354_touch1:=map354_touch2:=||do
	if mapFlagGet(115) then return end
	eventBattle{eventBattleOptionsIndex=99, background=63}
	PostBattle()
	createObj(19)
	sortObjects()
	fadeIn()
	waitForFade()
	_0c17b2()
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	mapFlagSet(1713, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1/2)
	playSound(141)
	objSetVisible(19, true)
	mapFlagSet(1721, true)
	mapFlagSet(115, true)
	_0c17df()
	setUserControl(true)
end

map354_npc4=||do
	MoveToFaceUpAtNPC()
	for i=1,4 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 3)
		end}
		playSound(239)
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	eventBattle{eventBattleOptionsIndex=136, background=63}
	PostBattle()
	objSetVisible(20, false)
	mapFlagSet(1716, false)
	fadeIn()
	waitForFade()
	_0c1f9f()	-- common
	setUserControl(true)
end

end	-- setfenv
