return |env|do setfenv(1, env)
-- floating continent

-- called from map394 (floating continent) & _0a583a ("find the floating continent?")
_0a5abe=||do
	objScript{objIndex=49, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, false)
		sleep(2/15)
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
		changeLayerPriority(0)
	end}
	sleep(1)
	fadeOut()
	objWaitFor(49)
	waitForFade()
end

-- called from map10 & "find the floating continent"
_0a5a42=||do
	setMap{mapIndex=394, zUpper=true, dir=2, pos={0x04, 0x08}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, true)
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetPos(objIndex, 4, 0)
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 9, false)
	end}
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	objWaitFor(48)
	objWaitFor(49)
	setScreenLocked(false)
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
		objEnableAnimation(objIndex)
	end}
	dialog"Kefka, Gestahl…and the Statues are just ahead."
end

-- called from _0af579 ("find the floating continent?")
local _0a583a=||do
	if mapFlagGet(160) then
		--_0a597f
		fadeIn()
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
		end}
		setScreenLocked(true)
		_0a5abe()
		_0a5a42()
		return
	end
	playSong(26)
	mapFlagSet(460, true)
	fadeIn()
	waitForFade()
	sleep(1)
	fadeOut()
	waitForFade()
	setScreenLocked(false)
	setMap{mapIndex=0, dir=0, pos={0xb4, 0xd8}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleMove(36, 96)
	end}
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x0e, 0x06}}
	objSetSolid(49, false)
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	objSetSolid(28, false)
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 31, 10)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 3)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 11)
			objMove(objIndex, 0, 4)
			objMoveDiag(objIndex, 4)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 30, 11)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 3)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 3)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 11)
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 4)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 29, 12)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 3)
			sleep(1/15)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 4)
			objMoveDiag(objIndex, 8)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 31, 13)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 2)
			sleep(2/15)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 4)
			objMoveDiag(objIndex, 8)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 33, 14)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 8)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 0, 4)
			sleep(56/15)
			objMove(objIndex, 1, 8)
			objMoveDiag(objIndex, 5)
			objMove(objIndex, 1, 8)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 0, 3)
			sleep(32/15)
			objMove(objIndex, 1, 8)
			objMoveDiag(objIndex, 5)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		until false
	end}
	setUserControl(true)
	sleep(32/4)
	dialog"Uh, oh!!!\nThe Imperial Airforce (IAF)![CLEAR]We're surrounded!\nLet's give 'em a bloody lip!"
	eventBattle{eventBattleOptionsIndex=126, background=37}
	PostBattle()
	fadeIn()
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(16/15)
			objSetPos(objIndex, 15, 4)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(8/15)
			objSetPos(objIndex, 12, 9)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(20/15)
			objSetPos(objIndex, 18, 11)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(12/15)
			objSetPos(objIndex, 11, 2)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	mapFlagSet(160, true)
	startTimer{duration=256, timerIndex=0, pauseInMenu=true, cb=||do
		stopTimer(0)
		eventBattle{eventBattleOptionsIndex=126, background=37}
		PostBattle()
		fadeIn()
		startTimer{duration=384, timerIndex=0, pauseInMenu=true, cb=||do
			stopTimer(0)
			eventBattle{eventBattleOptionsIndex=126, background=37}
			PostBattle()
			fadeIn()
			startTimer{duration=320, timerIndex=0, pauseInMenu=true, cb=||do
				stopTimer(0)
				eventBattle{eventBattleOptionsIndex=126, background=37}
				PostBattle()
				fadeIn()
				sleep(3/4)
				dialog"Something…\ncurious…approaches!!"
				objScript{objIndex=23, cb=|objIndex|do
					objDisableAnimation(objIndex)
					objMoveDiag(objIndex, 6)
					objSetSpeed(objIndex, 0)
					objMoveDiag(objIndex, 6)
					objMove(objIndex, 2, 2)
					objMoveDiag(objIndex, 2)
					sleep(16/15)
					objMoveDiag(objIndex, 6)
					objSetSpeed(objIndex, 1)
					objMoveDiag(objIndex, 6)
					objMoveDiag(objIndex, 1)
					objMove(objIndex, 1, 8)
					objSetSpeed(objIndex, 4)
					objMove(objIndex, 1, 2)
					objSetSpeed(objIndex, 1)
					objMoveDiag(objIndex, 5)
					objMoveDiag(objIndex, 6)
					objMoveDiag(objIndex, 5)
					objMoveDiag(objIndex, 5)
					objSetSpeed(objIndex, 3)
					objMoveDiag(objIndex, 0)
					objSetSpeed(objIndex, 2)
					objMoveDiag(objIndex, 0)
					objMove(objIndex, 0, 1)
				end}
				objScript{objIndex=24, cb=|objIndex|do
					sleep(240/15)
					sleep(72/15)
					objSetPos(objIndex, 28, 6)
					objJumpHigh(objIndex)
					objMove(objIndex, 3, 2)
					sleep(3/15)
					objJumpHigh(objIndex)
					objMoveDiag(objIndex, 10)
					objJumpHigh(objIndex)
					objMoveDiag(objIndex, 8)
					sleep(8/15)
					objMove(objIndex, 0, 1)
					objSetDir(objIndex, 3)
					eventFlagToggle(240)
				end}
				startTimer{duration=416, timerIndex=0, pauseInMenu=true, cb=||do
					stopTimer(0)
					eventBattle{eventBattleOptionsIndex=126, background=37}
					PostBattle()
					fadeIn()
					startTimer{duration=512, timerIndex=0, pauseInMenu=true, cb=||do
						stopTimer(0)
						eventBattle{eventBattleOptionsIndex=126, background=37}
						PostBattle()
						fadeIn()
					end}
				end}
			end}
		end}
	end}
end

end	-- setfenv
