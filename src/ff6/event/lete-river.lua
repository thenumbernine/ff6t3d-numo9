return |env|do setfenv(1, env)
-- lete river common scripts

_0b0498=||do
	eventBattle{eventBattleOptionsIndex=7, background=13}
	PostBattle()
	fadeIn()
end
_0b0486=||do
	if math.random() < .5 then return _0b0498() end
end

_0b04a1=||do
	eventBattle{eventBattleOptionsIndex=8, background=13}
	PostBattle()
	fadeIn()
end
_0b048f=||do
	if math.random() < .5 then return _0b04a1() end
end

_0b04aa=||do
	objSetVehicle(49, 0, false)
	objSetVehicle(50, 0, false)
	objSetVehicle(51, 0, false)
	objSetVehicle(52, 0, false)
end

-- called by map114_touch2, _0b05f0 (called by map113_touch0, map113_npc0, map113_npc1)
_0b07cc=||do
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 8)
	end}
	objWaitFor(49)
	_0b0486()
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 1)
	end}
	objWaitFor(49)
	if not mapFlagGet(374) then return _0b07f2() end
end

-- called by itself, _0b07cc (map114_touch2, _0b05f0 (called by map113_touch0, map113_npc0, map113_npc1))
_0b07f2=||do
	dialog"Hey, which way?\n[TAB 9][PROMPT]  (Up)\n\n [PROMPT] (Left)[END]"
	callForDialogResult(
		||do
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 4)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 1, 8)
				objMove(objIndex, 1, 2)
			end}
			objWaitFor(49)
			_0b048f()
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 7)
				objMoveDiag(objIndex, 7)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 2, 8)
				objMove(objIndex, 2, 3)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 3, 2)
			end}
			objWaitFor(49)
			_0b0486()
			objScript{objIndex=49, cb=|objIndex|do
				objMove(objIndex, 3, 2)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 8)
				objMoveDiag(objIndex, 11)
			end}
			objWaitFor(49)
			_0b0486()
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 11)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
			end}
			objWaitFor(49)
			if not mapFlagGet(374) then return _0b07f2() end
		end,
		||do
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 9)
				objMoveDiag(objIndex, 9)
				objMove(objIndex, 3, 2)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 3, 4)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 3)
				objMoveDiag(objIndex, 4)
			end}
			objWaitFor(49)
			_0b048f()
			objScript{objIndex=49, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 0)
			end}
			objWaitFor(49)
			setMap{mapIndex=114, dir=0, pos={0x06, 0x17}, useStartEvent=true}
			if mapFlagGet(374) then return end
			--b04e6
			objScript{objIndex=49, cb=|objIndex|do
				objAction(objIndex, 49, false)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 3)
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 2)
			end}
			objWaitFor(49)
			_0b04aa()
			createObj(17)
			sortObjects()
			objSetVisible(17, true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				changeLayerPriority(2)
			end}
			shakeScreen(129)
			playSound(206)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objJumpHigh(objIndex)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 0, 3)
				objSetDir(objIndex, 2)
				changeLayerPriority(0)
			end}
			mapFlagSet(1277, true)
		end
	)
	return _0b0869()
end

-- called by map114_touch3, _0b07f2 (called _0b07cc (map114_touch2, _0b05f0 (called by map113_touch0, map113_npc0, map113_npc1)))
_0b0869=||do
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 5)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	objWaitFor(49)
	_0b048f()
	objScript{objIndex=49, cb=|objIndex|do
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 5)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 8)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objWaitFor(49)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 7)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	playSound(206)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 6)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 5)
	end}
	objWaitFor(49)
	_0b0486()
	objScript{objIndex=49, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 1)
	end}
	objWaitFor(49)
	if mapFlagGet(374) then return end

	--_0b08db
	while mapFlagGet(599) do
		--_0b08c2
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 6)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
		end}
		_0b04aa()
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		setMap{mapIndex=0, dir=1, pos={0xa1, 0x24}}
		endScript()
	end

	mapFlagSet(1577, true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	dialog"What? WHAT IS IT?"
	eventBattle{eventBattleOptionsIndex=103, background=13}
	PostBattle()
	deleteObj(16)
	objSetVisible(16, false)
	objSetVehicle(5, 0, false)
	objSetVisible(5, false)
	updateParty()
	charSetParty(5, 0)
	deleteObj(5)
	sortObjects()
	objSetVisible(49, true)
	createObj(5)
	objSetVisible(5, true)
	sortObjects()
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 119, 28)
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
	end}
	fadeIn(8)
	mapFlagSet(26, true)
	dialog"[SABIN]!!!"
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
		objEnableAnimation(objIndex)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
	end}
	fadeOut()
	waitForFade()
	deleteObj(5)
	sortObjects()
	objSetVehicle(0, 0, false)
	objSetVehicle(4, 0, false)
	objSetVehicle(14, 0, false)
	return _0aad4c()
end

-- called from map113 & map114
_0b050f=||do
	objSetVehicle(49, 3, true)
	objSetVehicle(50, 3, true)
	objSetVehicle(51, 3, true)
	objSetVehicle(52, 3, true)
end

end	-- setfenv
