return |env|do setfenv(1, env)
-- crescent mountain common

-- called by 167, 168
_0a8ae3=||do	-- eventScript
	setMap{mapIndex=2, dir=2, pos={0x75, 0x78}, vehicle=1}
	vehicleScript{cb=||do
		miniMapVisible = true
		changeCameraDir(180)
		changeMoveDir(180)
		moveVehicle{dir=32, dist=10}
		moveVehicle{dir=4, dist=2}
		sleep(2/60)
		moveVehicle{dir=16, dist=34}
		sleep(5/60)
		moveVehicle{dir=16, dist=4}
		sleep(8/60)
		moveVehicle{dir=16, dist=40}
		moveVehicle{dir=4, dist=2}
		sleep(8/60)
		moveVehicle{dir=16, dist=9}
		sleep(2/60)
		moveVehicle{dir=8, dist=20}
		sleep(8/60)
		moveVehicle{dir=17, dist=16}
		sleep(10/60)
		moveVehicle{dir=8, dist=8}
		moveVehicle{dir=16, dist=8}
		sleep(8/60)
		moveVehicle{dir=16, dist=16}
		sleep(12/60)
		moveVehicle{dir=32, dist=10}
		moveVehicle{dir=8, dist=32}
		moveVehicle{dir=4, dist=1}
		sleep(9/60)
		eventBattle{eventBattleOptionsIndex=19, background=35}
		moveVehicle{dir=17, dist=2}
		sleep(4/60)
		moveVehicle{dir=9, dist=14}
		sleep(8/60)
		moveVehicle{dir=32, dist=14}
		sleep(4/60)
		moveVehicle{dir=8, dist=12}
		sleep(8/60)
		moveVehicle{dir=17, dist=18}
		sleep(12/60)
		moveVehicle{dir=8, dist=10}
		moveVehicle{dir=68, dist=6}
		moveVehicle{dir=64, dist=10}
		sleep(4/60)
		moveVehicle{dir=17, dist=12}
		sleep(12/60)
		moveVehicle{dir=8, dist=12}
		vehicleDirArrows = "show"
		sleep(26/60)
		vehicleDirArrows = "lock"
		vehicleDirArrows = "hide"
		if not mapFlagGet(439) then
			--_0a8c15
			moveVehicle{dir=11, dist=3}
			moveVehicle{dir=9, dist=18}
			sleep(4/60)
			moveVehicle{dir=4, dist=3}
			sleep(2/60)
			moveVehicle{dir=17, dist=27}
			moveVehicle{dir=4, dist=6}
			sleep(8/60)
			eventBattle{eventBattleOptionsIndex=20, background=35}
			sleep(11/60)
			moveVehicle{dir=11, dist=6}
			moveVehicle{dir=9, dist=16}
			sleep(2/60)
			moveVehicle{dir=17, dist=27}
			moveVehicle{dir=36, dist=8}
			moveVehicle{dir=32, dist=22}
			moveVehicle{dir=68, dist=26}
			sleep(6/60)
			setMap{mapIndex=175, zUpper=true, dir=0, pos={0x2c, 0x10}}
		else
			moveVehicle{dir=17, dist=9}
			sleep(3/60)
			moveVehicle{dir=9, dist=18}
			sleep(1/60)
			moveVehicle{dir=17, dist=25}
			sleep(4/60)
			moveVehicle{dir=16, dist=4}
			sleep(1/60)
			eventBattle{eventBattleOptionsIndex=20, background=35}
			moveVehicle{dir=9, dist=6}
			sleep(1/60)
			moveVehicle{dir=9, dist=8}
			sleep(1/60)
			moveVehicle{dir=17, dist=8}
			sleep(8/60)
			moveVehicle{dir=8, dist=14}
			moveVehicle{dir=32, dist=28}
			sleep(12/60)
			eventBattle{eventBattleOptionsIndex=21, background=35}
			moveVehicle{dir=16, dist=14}
			sleep(4/60)
			moveVehicle{dir=8, dist=17}
			sleep(11/60)
			moveVehicle{dir=9, dist=13}
			sleep(2/60)
			moveVehicle{dir=9, dist=11}
			sleep(14/60)
			moveVehicle{dir=17, dist=36}
			sleep(10/60)
			_0a8b8e()
		end
	end}
end

-- map175, _0a8ae3 (map167, map168)
_0a8b8e=||do	-- vehicleScript
	moveVehicle{dir=64, dist=32}
	sleep(4/60)
	moveVehicle{dir=9, dist=104}
	moveVehicle{dir=4, dist=4}
	sleep(3/60)
	moveVehicle{dir=17, dist=22}
	vehicleDirArrows = "show"
	sleep(6/60)
	moveVehicle{dir=8, dist=10}
	sleep(12/60)
	vehicleDirArrows = "lock"
	vehicleDirArrows = "hide"
	if not mapFlagGet(439) then
		--_0a8c58
		sleep(6/60)
		moveVehicle{dir=9, dist=16}
		sleep(1/60)
		moveVehicle{dir=17, dist=32}
		moveVehicle{dir=2, dist=3}
		sleep(2/60)
		moveVehicle{dir=17, dist=24}
		sleep(1/60)
		moveVehicle{dir=9, dist=49}
		sleep(16/60)
		eventBattle{eventBattleOptionsIndex=21, background=35}
		moveVehicle{dir=16, dist=6}
		sleep(4/60)
		moveVehicle{dir=32, dist=96}
		sleep(10/60)
		moveVehicle{dir=8, dist=32}
		sleep(10/60)
		moveVehicle{dir=16, dist=8}
		sleep(10/60)
		moveVehicle{dir=17, dist=15}
		sleep(10/60)
		moveVehicle{dir=72, dist=8}
		moveVehicle{dir=68, dist=28}
		moveVehicle{dir=66, dist=13}
		sleep(1/60)
		moveVehicle{dir=4, dist=30}
		setMap{mapIndex=175, zUpper=true, dir=0, pos={0x19, 0x10}}
	else
		moveVehicle{dir=17, dist=15}
		sleep(2/60)
		moveVehicle{dir=9, dist=20}
		moveVehicle{dir=17, dist=28}
		moveVehicle{dir=19, dist=2}
		moveVehicle{dir=9, dist=26}
		moveVehicle{dir=32, dist=48}
		eventBattle{eventBattleOptionsIndex=20, background=35}
		moveVehicle{dir=9, dist=13}
		moveVehicle{dir=4, dist=2}
		sleep(8/60)
		moveVehicle{dir=16, dist=14}
		sleep(2/60)
		moveVehicle{dir=8, dist=34}
		sleep(3/60)
		moveVehicle{dir=17, dist=21}
		moveVehicle{dir=9, dist=21}
		moveVehicle{dir=4, dist=8}
		sleep(5/60)
		eventBattle{eventBattleOptionsIndex=21, background=35}
		moveVehicle{dir=11, dist=4}
		moveVehicle{dir=9, dist=8}
		moveVehicle{dir=17, dist=22}
		sleep(2/60)
		moveVehicle{dir=8, dist=10}
		sleep(4/60)
		moveVehicle{dir=68, dist=28}
		sleep(2/60)
		return _0a8be3()
	end
end

-- map175_touch1, _0a8b8e (map167, map168)
_0a8be3=||do	-- vehicleScript
	mapFlagSet(460, true)
	setMap{mapIndex=0, dir=2, pos={0x80, 0x49}}
	worldScript{cb=|objIndex|do
		objSetVisible(objIndex, false)
		miniMapVisible = false
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		mapFlagSet(460, false)
		setMap{mapIndex=187, zUpper=true, dir=2, pos={0x18, 0x0b}, noFadeIn=true, useStartEvent=true}
		-- so here
		-- we were in vehicle-script
		-- that turned into world-script
		-- and now we're setting map back to non-world (i.e. event)
		-- should we retain vehicle-script state?
		-- hopefully doesn't matter?
		sleep(10/4)
	end}
	setParentMap{mapIndex=0, dir=1, pos={117, 61}}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
		changeLayerPriority(0)
	end}
	fadeIn(2)
	waitForFade()
end -- return

end	-- setfenv
