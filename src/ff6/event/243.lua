return |env|do setfenv(1, env)
---------------- map243_ ----------------
-- Vector: Lower Castle Exterior

-- only called by 243
local _0c9798=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("SOLDIER: Returner scum!", {bottomOfScreen=true})
	sleep(1/2)
	createObj(17)
	createObj(21)
	objSetVisible(17, true)
	objSetVisible(21, true)
	sortObjects()
	objSetVehicle(19, 2, false)
	objSetVehicle(20, 2, false)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 16, false)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 16, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	eventBattle{eventBattleOptionsIndex=75, background=63}
	PostBattle()
	setMap{mapIndex=242, dir=0, pos={0x1d, 0x00}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(false)
	fadeIn(8)
	waitForFade()
	sleep(6/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 9, false)
		objSetSpeed(objIndex, 2)
	end}
	setUserControl(true)
	mapFlagSet(311, false)
	mapFlagSet(312, true)
end



map243_touch16=||do
	if mapFlagGet(314) then return end
	createObj(18)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 10)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"The Emperor's expecting you.\nThis way…"
	objSetSolid(18, false)
	setUserControl(true)
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	setMapLayer{layer=1, x=14, y=8, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objSetVisible(18, false)
	sortObjects()
	objSetSolid(18, true)
	mapFlagSet(314, true)
	mapFlagSet(1583, true)
end

map243_npc3=map243_npc7:=||do
	dialog"I heard you're the strongest of the Returners…so just how strong are you…?"
	if mapFlagGet(555) or not mapFlagGet(124) or mapFlagGet(316) then return end
	eventBattle{eventBattleOptionsIndex=26, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not mapFlagGet(559) then goto _0c8772_2 end
	end
	--_0c8758
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not mapFlagGet(559) then goto _0c8772_2 end
	end
	--_0c8765
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not mapFlagGet(559) then goto _0c8772_2 end
	end
	--_0c8772
	eventVars[0] += 5
::_0c8772_2::
	fadeIn()
	waitForFade()
	dialog"Not bad…pretty strong!"
	_0c88bf()
	mapFlagSet(555, true)
end
map243_npc4=map243_npc8:=||do
	dialog"Someone outta thrash ya!"
	if mapFlagGet(556) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(556, true)
end
map243_npc6=||do
	dialog"I've slain too many people.\nI'll never live a normal life."
	if mapFlagGet(548) then return end
	_0c88bf()
	mapFlagSet(548, true)
end

map243_touch17=map243_touch18:=map243_touch19:=map243_touch20:=map243_touch21:=map243_touch22:=map243_touch23:=map243_touch24:=map243_touch25:=||do
	if mapFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x1d, 0x02}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x1d, 0x02}, useStartEvent=true}
	end
end

map243_touch0=||do
	if mapFlagGet(123) then return end
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 6)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	for i=1,2 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(4/15)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
		end}
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 4)
	end}
	objSetVisible(16, false)
	sortObjects()
	setUserControl(true)
	mapFlagSet(311, true)
	setUserControl(true)
end

map243_touch1=||do
	if mapFlagGet(312) then return map243_touch8() end
	return map243_touch2()
end

map243_touch2=map243_touch3:=map243_touch4:=map243_touch5:=map243_touch6:=map243_touch7:=||do
	if mapFlagGet(123) then return end
	if not mapFlagGet(311) then return end
	for i=1,3 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	return _0c9798()
end

map243_touch8=map243_touch9:=map243_touch10:=map243_touch11:=map243_touch12:=map243_touch13:=map243_touch14:=map243_touch15:=||do
	if not mapFlagGet(312) then return end
	if mapFlagGet(123) then return end
	return _0c9798()
end

end	-- setfenv
