local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- crescent mountain common

-- called by 167, 168
M._0a8ae3=||do	-- eventScript
	setMap{mapIndex=2, dir=2, pos={0x75, 0x78}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		miniMapVisible = true
		changeCameraDir(180)
		changeMoveDir(180)
		vehicleMove(32, 10)
		vehicleMove(4, 2)
		sleep(2/60)
		vehicleMove(16, 34)
		sleep(5/60)
		vehicleMove(16, 4)
		sleep(8/60)
		vehicleMove(16, 40)
		vehicleMove(4, 2)
		sleep(8/60)
		vehicleMove(16, 9)
		sleep(2/60)
		vehicleMove(8, 20)
		sleep(8/60)
		vehicleMove(17, 16)
		sleep(10/60)
		vehicleMove(8, 8)
		vehicleMove(16, 8)
		sleep(8/60)
		vehicleMove(16, 16)
		sleep(12/60)
		vehicleMove(32, 10)
		vehicleMove(8, 32)
		vehicleMove(4, 1)
		sleep(9/60)
		eventBattle{eventBattleOptionsIndex=19, background=35}
		vehicleMove(17, 2)
		sleep(4/60)
		vehicleMove(9, 14)
		sleep(8/60)
		vehicleMove(32, 14)
		sleep(4/60)
		vehicleMove(8, 12)
		sleep(8/60)
		vehicleMove(17, 18)
		sleep(12/60)
		vehicleMove(8, 10)
		vehicleMove(68, 6)
		vehicleMove(64, 10)
		sleep(4/60)
		vehicleMove(17, 12)
		sleep(12/60)
		vehicleMove(8, 12)
		vehicleSetDirArrows(true)
		sleep(26/60)
		vehicleSetDirArrows"lock"
		vehicleSetDirArrows(false)
		if not eventFlagGet(439) then
			--_0a8c15
			vehicleMove(11, 3)
			vehicleMove(9, 18)
			sleep(4/60)
			vehicleMove(4, 3)
			sleep(2/60)
			vehicleMove(17, 27)
			vehicleMove(4, 6)
			sleep(8/60)
			eventBattle{eventBattleOptionsIndex=20, background=35}
			sleep(11/60)
			vehicleMove(11, 6)
			vehicleMove(9, 16)
			sleep(2/60)
			vehicleMove(17, 27)
			vehicleMove(36, 8)
			vehicleMove(32, 22)
			vehicleMove(68, 26)
			sleep(6/60)
			setMap{mapIndex=175, zUpper=true, dir=0, pos={0x2c, 0x10}}
		else
			vehicleMove(17, 9)
			sleep(3/60)
			vehicleMove(9, 18)
			sleep(1/60)
			vehicleMove(17, 25)
			sleep(4/60)
			vehicleMove(16, 4)
			sleep(1/60)
			eventBattle{eventBattleOptionsIndex=20, background=35}
			vehicleMove(9, 6)
			sleep(1/60)
			vehicleMove(9, 8)
			sleep(1/60)
			vehicleMove(17, 8)
			sleep(8/60)
			vehicleMove(8, 14)
			vehicleMove(32, 28)
			sleep(12/60)
			eventBattle{eventBattleOptionsIndex=21, background=35}
			vehicleMove(16, 14)
			sleep(4/60)
			vehicleMove(8, 17)
			sleep(11/60)
			vehicleMove(9, 13)
			sleep(2/60)
			vehicleMove(9, 11)
			sleep(14/60)
			vehicleMove(17, 36)
			sleep(10/60)
			M._0a8b8e(objIndex)
		end
	end}
end

-- map175, _0a8ae3 (map167, map168)
M._0a8b8e=|objIndex|do	-- vehicleScript
	vehicleMove(64, 32)
	sleep(4/60)
	vehicleMove(9, 104)
	vehicleMove(4, 4)
	sleep(3/60)
	vehicleMove(17, 22)
	vehicleSetDirArrows(true)
	sleep(6/60)
	vehicleMove(8, 10)
	sleep(12/60)
	vehicleSetDirArrows"lock"
	vehicleSetDirArrows(false)
	if not eventFlagGet(439) then
		--_0a8c58
		sleep(6/60)
		vehicleMove(9, 16)
		sleep(1/60)
		vehicleMove(17, 32)
		vehicleMove(2, 3)
		sleep(2/60)
		vehicleMove(17, 24)
		sleep(1/60)
		vehicleMove(9, 49)
		sleep(16/60)
		eventBattle{eventBattleOptionsIndex=21, background=35}
		vehicleMove(16, 6)
		sleep(4/60)
		vehicleMove(32, 96)
		sleep(10/60)
		vehicleMove(8, 32)
		sleep(10/60)
		vehicleMove(16, 8)
		sleep(10/60)
		vehicleMove(17, 15)
		sleep(10/60)
		vehicleMove(72, 8)
		vehicleMove(68, 28)
		vehicleMove(66, 13)
		sleep(1/60)
		vehicleMove(4, 30)
		setMap{mapIndex=175, zUpper=true, dir=0, pos={0x19, 0x10}}
	else
		vehicleMove(17, 15)
		sleep(2/60)
		vehicleMove(9, 20)
		vehicleMove(17, 28)
		vehicleMove(19, 2)
		vehicleMove(9, 26)
		vehicleMove(32, 48)
		eventBattle{eventBattleOptionsIndex=20, background=35}
		vehicleMove(9, 13)
		vehicleMove(4, 2)
		sleep(8/60)
		vehicleMove(16, 14)
		sleep(2/60)
		vehicleMove(8, 34)
		sleep(3/60)
		vehicleMove(17, 21)
		vehicleMove(9, 21)
		vehicleMove(4, 8)
		sleep(5/60)
		eventBattle{eventBattleOptionsIndex=21, background=35}
		vehicleMove(11, 4)
		vehicleMove(9, 8)
		vehicleMove(17, 22)
		sleep(2/60)
		vehicleMove(8, 10)
		sleep(4/60)
		vehicleMove(68, 28)
		sleep(2/60)
		return M._0a8be3(objIndex)
	end
end

-- map175_touch1, _0a8b8e (map167, map168)
M._0a8be3=|objIndex|do	-- vehicleScript
	eventFlagSet(460, true)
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
		eventFlagSet(460, false)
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

return M
