local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map221_ ----------------
-- Zozo: Exterior

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local PostBattle = commonEvents!.PostBattle
local Return = commonEvents!.Return

map.npc[18] = commonEvents!.MagiciteGhost

-- only map221
local _0a961c=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(1/15)
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 9, false)
		sleep(4/15)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		changeLayerPriority(2)
	end}
end

-- only map221
local _0a962d=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 10, false)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		changeLayerPriority(0)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

map.npc[7]=||do
	dialog"Zozo!?\nNever heard of it."
end
map.npc[8]=||do
	dialog"Great people, here!"
end

map.npc[9]=||do
	if not eventFlagGet(664) then	-- 664 = WoRZozo_RustRidForSale
		dialog"This place is dangerous!\nAnd don't you dare think about jumping between buildings!"
		return
	end
	--_0a951d
	dialog"Climb the stairs of the building with the CAFE sign on it, and you can find a path leading to Mt. Zozo."
	if eventFlagGet(475) then return end
	dialog"With this Rust-Rid you can open that door.[CLEAR]Yours for 1000 GP!\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			takeGP(1000)
			if eventFlagGet(446) then return NotEnoughGP() end
			playSound(141)
			dialog"Purchased Rust-Rid!"
			eventFlagSet(475, true)
		end,
		assert(Return)
	)
end

map.npc[16]=||do
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetPos(objIndex, 59, 44)
	end}
	deleteObj(32)
	setScreenLocked(true)
	objScript{objIndex=33, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 8)
		objSetVisible(objIndex, false)
	end}
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		sleep(4/15)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	setScreenLocked(false)
	eventFlagSet(900, false)
end

map.npc[10]=map.npc[15]:=||do
	dialog"The seconds? They're divisible by 20!"
end

map.npc[14]=||do
	if not eventFlagGet(475) then
		dialog"Rusted shut."
	else
		dialog"Rust dissolved."
		deleteObj(30)
		eventFlagSet(854, false)
	end
end

map.touch[0]=map.touch[4]:=||do
	if not eventFlagGet(435) then return end
	_0a961c()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 9)
	end}
	_0a962d()
end

map.touch[1]=map.touch[5]:=||do
	if not eventFlagGet(433) then return end
	_0a961c()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, true)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 6)
	end}
	_0a962d()
end

map.touch[2]=map.touch[6]:=||do
	if not eventFlagGet(435) then return end
	_0a961c()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	_0a962d()
end

map.touch[3]=map.touch[7]:=||do
	if not eventFlagGet(433) then return end
	_0a961c()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, true)
		objJump(objIndex)
		objMoveDiag(objIndex, 6)
	end}
	_0a962d()
end

map.touch[8]=||do
	if eventFlagGet(437) or not eventFlagGet(434) then return end
	eventFlagSet(437, true)
	clearOverlay()
	dialog"Use the crane to go down?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				changeLayerPriority(2)
				objSetSpeed(objIndex, 2)
				objAction(objIndex, 9, false)
				sleep(2/15)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 3)
				objAction(objIndex, 23, false)
				objSetSpeed(objIndex, 1)
			end}
			objScript{objIndex=16, cb=|objIndex|do
				objMove(objIndex, 2, 8)
			end}
			objScript{objIndex=49, cb=|objIndex|do
				objMove(objIndex, 2, 8)
			end}
			sleep(1/2)
			objScript{objIndex=18, cb=|objIndex|do
				objMove(objIndex, 2, 7)
			end}
			sleep(1/2)
			objScript{objIndex=19, cb=|objIndex|do
				objMove(objIndex, 2, 6)
			end}
			sleep(1/2)
			objScript{objIndex=20, cb=|objIndex|do
				objMove(objIndex, 2, 5)
			end}
			sleep(1/2)
			objScript{objIndex=21, cb=|objIndex|do
				objMove(objIndex, 2, 4)
			end}
			sleep(1/2)
			objScript{objIndex=22, cb=|objIndex|do
				objMove(objIndex, 2, 3)
			end}
			sleep(3/4)
			objWaitFor(49)
			objScript{objIndex=16, cb=|objIndex|do
				objMove(objIndex, 0, 8)
			end}
			objScript{objIndex=18, cb=|objIndex|do
				objMove(objIndex, 0, 8)
			end}
			objScript{objIndex=19, cb=|objIndex|do
				objMove(objIndex, 0, 8)
			end}
			objScript{objIndex=20, cb=|objIndex|do
				objMove(objIndex, 0, 8)
			end}
			objScript{objIndex=21, cb=|objIndex|do
				objMove(objIndex, 0, 8)
			end}
			objScript{objIndex=22, cb=|objIndex|do
				objMove(objIndex, 0, 8)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objMove(objIndex, 2, 3)
				objAction(objIndex, 9, false)
				objEnableAnimation(objIndex)
				changeLayerPriority(0)
				objSetSpeed(objIndex, 2)
			end}
		end,
		assert(Return)
	)
end

map.npc[13]=||do
	dialog"Good day, gentle folks.\nCan I be of service?\nI hate fighting, so I'd better let you pass!"
	battleFlagSet(75, true)
	eventBattle{eventBattleOptionsIndex=69, background=63}
	PostBattle()
	objSetVisible(29, false)
	battleFlagSet(75, false)
	eventFlagSet(842, false)
	fadeIn()
end

map.start=||do
	changeMapPalette(14, 12)
	changeMapPalette(15, 25)
	if eventFlagGet(438) then return end
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			sleep(64/15)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			sleep(32/15)
			objSetSpeed(objIndex, 3)
			changeLayerPriority(2)
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 3)
			changeLayerPriority(3)
			sleep(10/15)
			objSetDir(objIndex, 3)
			sleep(16/15)
			changeLayerPriority(2)
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 3)
			changeLayerPriority(3)
			sleep(8/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
end

return map
