local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map147_ ----------------
-- Phantom Train: Dining Car

local commonEvents = require 'ff6.event.common'
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local DogBark = commonEvents!.DogBark

map.npc[2] = DogBark

-- called by map.touch[0]
local _0bb140=||do
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	dialog("Gobble… [PAUSE]snarf… [PAUSE]snap…", {bottomOfScreen=true})
	sleep(1)
	playSound(233)
	flashScreenColor(128)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	_0acfbd()
	dialog("HP and MP recovered,\nand status ailments, like Poison,\ncured!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
	end}
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(5/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	setMapLayer{layer=2, x=15, y=5, w=3, h=2, data={55, 186, 55, 86, 74, 87}, refresh=true}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 2)
		objEnableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 7)
		objSetDir(objIndex, 1)
		sleep(15/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.npc[0]=map.npc[1]:=||do
	dialog"WAITER: Please order at the table."
end

map.touch[0]=||do
	if eventFlagGet(437) then return end
	eventFlagSet(437, true)
	if not eventFlagGet(413) then
		--_0bb193
		objScript{objIndex=5, cb=|objIndex|do
			objScrollTo(objIndex)
		end}
		objSetVisible(49, false)
		objSetVisible(5, true)
		sleep(3/4)
		objScript{objIndex=5, cb=|objIndex|do
			repeat
				objSetDir(objIndex, 3)
				sleep(2/15)
				objAction(objIndex, 15, false)
				sleep(2/15)
			until false
		end}
		dialog("[SABIN]: Food! Food!\nBring me everything ya got!", {bottomOfScreen=true})
		objScript{objIndex=5, cb=|objIndex|do
			repeat
				objSetDir(objIndex, 2)
				sleep(2/15)
				objAction(objIndex, 22, false)
				sleep(2/15)
			until false
		end}
		sleep(1)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 7)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 1)
		end}
		sleep(3/4)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 2)
			sleep(5/15)
		end}
		setMapLayer{layer=2, x=15, y=5, w=3, h=2, data={55, 186, 105, 142, 12, 143}, refresh=true}
		sleep(3/4)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 1)
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 2)
			objEnableAnimation(objIndex)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 7)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objScrollTo(objIndex)
		end}
		objSetVisible(2, true)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 3)
			objDisableAnimation(objIndex)
			objMove(objIndex, 1, 1)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=2, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(9/15)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objSetDir(objIndex, 3)
			sleep(5/15)
			objAction(objIndex, 15, false)
		end}
		dialog("[CYAN]: A…are you going to be okay if you eat THIS?", {bottomOfScreen=true})
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=2, cb=|objIndex|do
			sleep(8/15)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 2)
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		end}
		objWaitFor(5)
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("[SABIN]: Worried?\n[PAUSE]Can't wage war on an empty stomach!", {bottomOfScreen=true})
		objScript{objIndex=2, block=true, cb=|objIndex|do
			sleep(5/15)
			objSetDir(objIndex, 2)
			sleep(10/15)
			objAction(objIndex, 32, false)
			sleep(10/15)
			objAction(objIndex, 35, false)
		end}
		dialog("[CYAN]: Hummm…\nSir! I won't hear any more of this kind of talk!", {bottomOfScreen=true})
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
		end}
		partySetChars(5, 2, 255, 255)
		sortObjects()
		objScript{objIndex=2, cb=|objIndex|do
			sleep(32/15)
			objSetDir(objIndex, 3)
		end}
		_0bb140()
		eventFlagSet(413, true)
		dialog("[SABIN]: Well!\n[PAUSE]I've stuffed down all I can…\nLet's go!", {bottomOfScreen=true})
		objSetSolid(2, false)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objSetSolid(2, true)
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		return
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("WAITER: Care for something?\n[PROMPT](Yes, please!)\n[PROMPT](No, thanks)", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			sleep(3/4)
			dialog("WAITER: One moment, please.", {async=true,bottomOfScreen=true})
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objEnableAnimation(objIndex)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 7)
				objSetDir(objIndex, 1)
				sleep(15/15)
			end}
			waitForDialogWindow()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 7)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 1)
			end}
			sleep(3/4)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
				sleep(5/15)
			end}
			setMapLayer{layer=2, x=15, y=5, w=3, h=2, data={55, 186, 105, 142, 12, 143}, refresh=true}
			sleep(3/4)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 2)
				objEnableAnimation(objIndex)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 7)
				objSetDir(objIndex, 1)
			end}
			setCharSwitchFlags(0xe2)
			if eventFlagGet(421) then
				--_0bb0b6
				objScript{objIndex=49, cb=|objIndex|do
					repeat
						objAction(objIndex, 22, false)
						sleep(2/15)
						objSetDir(objIndex, 2)
						sleep(2/15)
					until false
				end}
				dialog("[SABIN]: Food! Chop!\nLet's go slop the hogs!", {bottomOfScreen=true})
				if not eventFlagGet(295) then return _0bb140() end
				return
			end
			if eventFlagGet(418) then
				--_0bb0cb
				objScript{objIndex=49, cb=|objIndex|do
					repeat
						objAction(objIndex, 31, false)
						sleep(2/15)
						objSetDir(objIndex, 2)
						sleep(2/15)
					until false
				end}
				dialog("[CYAN]: A…are you going to be okay if you eat THIS?", {bottomOfScreen=true})
				if not eventFlagGet(295) then return _0bb140() end
				return
			end
			if eventFlagGet(419) then
				--_0bb0e0
				eventFlagSet(1527, true)
				createObj(18)
				sortObjects()
				objSetVisible(18, true)
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 1, 1)
					objSetDir(objIndex, 2)
				end}
				sleep(2)
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetDir(objIndex, 1)
				end}
				dialog("[SHADOW]: ……\n[PAUSE]Interceptor…are you hungry?", {bottomOfScreen=true})
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 1, 1)
					objMoveDiag(objIndex, 1)
					objSetDir(objIndex, 3)
				end}
				objScript{objIndex=18, cb=|objIndex|do
					repeat
						objJump(objIndex)
						sleep(3/15)
					until false
				end}
				for i=1,2 do DogBark() end
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objSetDir(objIndex, 3)
				end}
				sleep(3/4)
				setScreenLocked(true)
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 1, 2)
					objAction(objIndex, 9, false)
					sleep(15/15)
					objSetDir(objIndex, 2)
					sleep(2/15)
					objAction(objIndex, 35, true)
				end}
				sleep(1/2)
				objScript{objIndex=18, cb=|objIndex|do
					objJump(objIndex)
				end}
				DogBark()
				sleep(1)
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 3, 2)
					objSetDir(objIndex, 2)
				end}
				objSetSolid(18, false)
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMoveDiag(objIndex, 3)
					objMove(objIndex, 3, 2)
					objSetVisible(objIndex, false)
				end}
				objSetSolid(18, true)
				eventFlagSet(1527, false)
				setScreenLocked(false)
				if not eventFlagGet(295) then return _0bb140() end
				return
			end
			objScript{objIndex=49, cb=|objIndex|do
				repeat
					objAction(objIndex, 31, false)
					sleep(2/15)
					objSetDir(objIndex, 2)
					sleep(2/15)
					objAction(objIndex, 31, true)
					sleep(2/15)
					objSetDir(objIndex, 2)
					sleep(2/15)
				until false
			end}
			dialog("[KEYPRESS 96][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
			if not eventFlagGet(295) then return _0bb140() end
		end,
		||do
			sleep(1)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objEnableAnimation(objIndex)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 7)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
		end
	)
end

return map
