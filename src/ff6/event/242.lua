local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map242_ ----------------
-- Vector: Town Exterior

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

-- only called by 242
local _0c93f4=||do
	PostBattle()
	setMap{mapIndex=242, dir=0, pos={0x22, 0x3a}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 49)
		objSetSpeed(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	dialog"Danger…danger…"
	setScreenLocked(false)
	setUserControl(true)
end

-- only called by 242
local _0c93f1=||do
	eventBattle{eventBattleOptionsIndex=29, background=63}
	return _0c93f4()
end

-- only called by 242
local _0c941a=||do
	dialog"Peaceful times are here."
end

map.touch[1]=map.touch[2]:=map.touch[3]:=map.touch[4]:=map.touch[5]:=||do
	if not eventFlagGet(107) or eventFlagGet(121) then return end
	flashScreenColor(32)
	shakeScreen(133)
	playSound(50)
	sleep(1)
	eventBattle{eventBattleOptionsIndex=75, background=63}
	PostBattle()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	shakeScreen(132)
	fadeIn()
	waitForFade()
	setUserControl(true)
end

map.npc[4]=||do
	dialog"Ugly brute…\nBetter make tracks!"
end

map.npc[1]=map.npc[2]:=map.npc[3]:=||do
	if eventFlagGet(123) then
		dialog"The Magitek Research Facility's been dismantled."
	else
		dialog"Magitek Research Facility.\nNo Entry!"
	end
end

map.touch[6]=map.touch[7]:=map.touch[8]:=||do
	dialog"You!?\nHow'd you get in here?"
	_0c93f1()
end

map.npc[6]=||do
	dialog"Cid, the director of Magitek research, is a genius! He gave my child the gift of cure magic!"
end

map.npc[5]=map.npc[14]:=map.npc[15]:=||do
	if eventFlagGet(123) then return _0c941a() end
	dialog"Hey, YOU! [SLEEP 1]… [SLEEP 1]… [SLEEP 1]\nYou're Returners!![END]Pe"
	return _0c93f1()
end

map.npc[10]=map.npc[11]:=map.npc[12]:=map.npc[13]:=||do
	if eventFlagGet(123) then return _0c941a() end
	dialog"Hey, YOU! [SLEEP 1]… [SLEEP 1]… [SLEEP 1]\nYou're Returners!![END]Pe"
	eventBattle{eventBattleOptionsIndex=28, background=63}
	return _0c93f4()
end

map.npc[8]=||do
	dialog"And…CURE!!!"
	playSound(41)
	flashScreenColor(128)
	objIncHP(49, 1)
	objIncHP(50, 1)
	objIncHP(51, 1)
	objIncHP(52, 1)
end

map.npc[7]=||do
	dialog"General Leo refused a Magitek infusion! He's a warrior's warrior!"
end

map.npc[9]=||do
	if eventFlagGet(125) then
		dialog"Your friends…\nThey're in the cafe."
	else
		dialog"General [CELES] turned traitor! Why? The other side's sure to lose!"
	end
end

map.start=||do
	if eventFlagGet(121) then
		for i=1,31 do
			changeBackgroundPalette{func=6, color=3, intensity=3}
			changeSpritePalette{func=6, color=3, intensity=3}
		end
	end
	if eventFlagGet(107) and not eventFlagGet(121) then
		changeMapPalette(14, 13)
		return
	end
	--_0c9540
	if eventFlagGet(438) then return end
	if not eventFlagGet(123) then
		eventFlagSet(458, true)
		objEnableCollisionEvent(21, true)
		objEnableCollisionEvent(26, true)
		objEnableCollisionEvent(27, true)
		objEnableCollisionEvent(28, true)
		objEnableCollisionEvent(29, true)
		objEnableCollisionEvent(30, true)
		objEnableCollisionEvent(31, true)
	end
	--_0c955c
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			sleep(6/15)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
			sleep(6/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			sleep(20/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objMove(objIndex, 2, 4)
			sleep(4/15)
			objMove(objIndex, 2, 3)
			sleep(4/15)
			objMove(objIndex, 2, 3)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 8)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			sleep(6/15)
			objMove(objIndex, 1, 4)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 3, 4)
			sleep(1/15)
			objSetDir(objIndex, 2)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		repeat
			sleep(6/15)
			objMove(objIndex, 3, 4)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 1, 4)
			sleep(1/15)
			objSetDir(objIndex, 2)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 4)
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 0, 4)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=29, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 4)
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 0, 4)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
		until false
	end}
end

map.npc[0]=||do
	if eventFlagGet(496) then
		dialog"MAN: I…I'm gonna be sick!\nSOLDIER: Get outta here!"
		return
	end
	dialog"Shh!\nI'm a Returner sympathizer!\nI've heard of you!"
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"While I distract the soldiers, climb onto the steel tower from this box, and enter the facility!"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"All ready?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 4)
				objMove(objIndex, 2, 2)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			sleep(1/2)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 42, false)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 41, false)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 43, false)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 44, false)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 41, false)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			setScreenLocked(true)
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 4)
			end}
			for i=1,5 do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objJump(objIndex)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 42, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 41, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 43, false)
			end}
			end--for
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			dialog"MAN: I…I'm gonna be sick!\nSOLDIER: Get outta here!"
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 4)
			end}
			setScreenLocked(false)
			objSetSolid(16, true)
			eventFlagSet(496, true)
		end,
		||do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 2)
				objMove(objIndex, 2, 1)
			end}
			objSetSolid(16, true)
		end
	)
end

map.touch[0]=||do
	if not eventFlagGet(496) or not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		changeLayerPriority(2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 8)
		objAction(objIndex, 9, true)
	end}
	sleep(1)
	dialog"MAN: Urghh…\nGonna [SLEEP 1]toss [SLEEP 1]it [SLEEP 1]all… [SLEEP 1]\nSOLDIER: Hey…[END]Phe"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 5)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 14, true)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		changeLayerPriority(3)
		objAction(objIndex, 9, true)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(496, false)
	setUserControl(true)
end

return map
