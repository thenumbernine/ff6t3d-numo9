local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map119_ ----------------
-- Imperial Camp: Magitek Armor

local commonEvents = require 'ff6.event.common'
local _0b0e1c = commonEvents!._0b0e1c
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local _0b13ff = require 'ff6.event.imperial-camp'!._0b13ff

-- called by map.npc[2] only
local _0b1646=||do
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CYAN]: Thank you, kind sir!"
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(12/15)
		objAction(objIndex, 35, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[SABIN]: Allow me to thank you! I am [SABIN], from Figaro.\nNow, let's scram!"
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	dialog"[CYAN]: But what of my home, my family…my friends?[CLEAR][SABIN]: Look…\nIf we stick around any longer we'll have a regiment of troops down our throats."
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog"SOLDIER: Got 'em!\nOver here!"
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[SABIN]: Hoo, boy…[CLEAR][SABIN]: I have a great idea…\nCome over here."
	if eventFlagGet(419) then
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 2)
		end}
	end
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(360, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 1)
	end}
end

-- called by map119 only
local _0b16f8=||do
	SetPartyForCharFlag()
	if eventFlagGet(419) then
		objScript{objIndex=3, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 2, 1)
			objAction(objIndex, 35, false)
			sleep(4/15)
			objAction(objIndex, 35, true)
			sleep(8/15)
			objSetDir(objIndex, 2)
			objSetSpeed(objIndex, 5)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 8)
		end}
	end
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	dialog"[CYAN]: Sir [SABIN]!\nWhat on earth are these?"
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[SABIN]: I'll explain later!\nRelax. Just climb in!"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	if eventFlagGet(419) then
		objSetVehicle(3, 2, true)
		objScript{objIndex=3, cb=|objIndex|do
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
	end
	objSetSolid(2, false)
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		sleep(6/15)
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	playSound(40)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
	end}
	eventFlagSet(1065, false)
	deleteObj(16)
	objSetVisible(16, false)
	objSetSolid(2, true)
	objSetVehicle(2, 2, true)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[CYAN]: Sir [SABIN]!\nHow might these abominations be manipulated?"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
		sleep(8/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 19, false)
		sleep(16/15)
		objAction(objIndex, 29, false)
		sleep(4/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[SABIN]: I'm getting sick of this! Thou art such a pain in the.! [PAUSE]Confound it all! I'm starting to talk like you![CLEAR][SABIN]: Now listen!\nJust use those levers located by your hands."
	objSetSolid(5, false)
	playSound(40)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
	end}
	eventFlagSet(1066, false)
	deleteObj(17)
	objSetVisible(17, false)
	objSetSolid(5, true)
	objSetVehicle(5, 2, true)
	dialog("[CYAN]: Sir [SABIN]!!\nIt is I who is in your debt!", {async=true})
	setScreenLocked(true)
	for i=1,8 do
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 1)
		end}
		playSound(120)
	end
	setScreenLocked(false)
	eventFlagSet(1074, true)
	createObj(25)
	objSetVisible(25, true)
	eventFlagSet(1075, true)
	createObj(26)
	objSetVisible(26, true)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[SABIN]: Forget it.\nNow, come on!"
	eventFlagSet(1077, true)
	createObj(27)
	objSetVisible(27, true)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	dialog"SOLDIER: Hey!\nWhat are you doing?"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(6/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[CYAN]: Aaahhh!\nWe can't stop now!\n [SLEEP 4][KEYPRESS][END]", {async=true})
	objSetSolid(5, false)
	for i=1,6 do
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
		end}
		playSound(120)
	end
	playSound(45)
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
	end}
	for i=1,6 do
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
		end}
		playSound(120)
	end
	eventFlagSet(1077, false)
	deleteObj(27)
	objSetVisible(27, false)
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objSetSpeed(objIndex, 5)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 10)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objSetSpeed(objIndex, 5)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 5)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 2, 7)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 0)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 6)
		objSetDir(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	for i=1,2 do
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
		end}
		playSound(120)
	end
	playSound(45)
	for i=1,8 do
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
		end}
		playSound(120)
	end
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	playSound(120)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	playSound(120)
	for i=1,5 do
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
		playSound(120)
	end
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	playSound(120)
	objStatusOr(5, 0x0008)
	objStatusOr(2, 0x0008)
	setCharSwitchFlags(0xde)
	if eventFlagGet(419) then
		objStatusOr(3, 0x0008)
	end
	eventFlagSet(1074, false)
	deleteObj(25)
	objSetVisible(25, false)
	eventFlagSet(1075, false)
	deleteObj(26)
	objSetVisible(26, false)
	dialog"[SABIN]: Then let's just bust through!"
	if eventFlagGet(419) then
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 4)
			objSetDir(objIndex, 2)
		end}
	end
	_0b0e1c()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 3)
	end}
	eventFlagSet(359, true)
end

-- map.npc[2] only
local _0b1473=||do
	playSound(71)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 1)
		objDisableAnimation(objIndex)
		objAction(objIndex, 10, true)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
	playSound(71)
end

map.touch[13]=map.touch[14]:=map.touch[15]:=map.touch[16]:=map.touch[17]:=map.touch[18]:=map.touch[19]:=map.touch[20]:=map.touch[21]:=map.touch[22]:=map.touch[23]:=map.touch[24]:=map.touch[25]:=map.touch[26]:=map.touch[27]:=map.touch[28]:=map.touch[29]:=map.touch[30]:=map.touch[31]:=map.touch[32]:=map.touch[33]:=map.touch[34]:=map.touch[35]:=map.touch[36]:=map.touch[37]:=map.touch[38]:=map.touch[39]:=map.touch[40]:=map.touch[41]:=map.touch[42]:=map.touch[43]:=||do
	if eventFlagGet(54) then return end
	if eventFlagGet(437) then return end
	if eventFlagGet(53) then
		--_0b1441
		if eventFlagGet(437) then return end
		if not eventFlagGet(499) then
			_0b13ff()
			objScript{objIndex=23, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objAction(objIndex, 10, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			eventFlagSet(437, true)
			eventFlagSet(499, true)
		else
			--_0b1460
			_0b13ff()
			objScript{objIndex=24, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objAction(objIndex, 10, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			eventFlagSet(437, true)
			eventFlagSet(499, false)
		end
	elseif eventFlagGet(52) then
		--_0b140f
		if eventFlagGet(437) then return end
		if not eventFlagGet(498) then
			_0b13ff()
			objScript{objIndex=21, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objAction(objIndex, 10, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			eventFlagSet(437, true)
			eventFlagSet(498, true)
		else
			--_0b142e
			_0b13ff()
			objScript{objIndex=22, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objAction(objIndex, 10, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			eventFlagSet(437, true)
			eventFlagSet(498, false)
		end
	elseif eventFlagGet(497) then
		--_0b13eb
		setUserControl(true)
		_0b13ff()
		objScript{objIndex=20, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objAction(objIndex, 10, false)
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objEnableAnimation(objIndex)
		end}
		eventFlagSet(437, true)
		eventFlagSet(497, false)
	else
		setUserControl(true)
		_0b13ff()
		objScript{objIndex=19, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objAction(objIndex, 10, false)
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objEnableAnimation(objIndex)
		end}
		eventFlagSet(437, true)
		eventFlagSet(497, true)
	end
end

map.npc[2]=||do
	if eventFlagGet(435) then
		--_0b18b3
		objScript{objIndex=49, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objDisableAnimation(objIndex)
			objAction(objIndex, 31, false)
			objAction(objIndex, 40, false)
			objMove(objIndex, 2, 2)
		end}
		playSound(45)
		dialog"[CYAN]: Eeoooa!\nBe you friend or enemy?!"
		objScript{objIndex=18, cb=|objIndex|do
			objAction(objIndex, 10, true)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			objSetDir(objIndex, 2)
		end}
		dialog"[SABIN]: Ouuuch!\n…didn't MEAN to step in there."
		objWaitFor(49)
		return
	end
	if eventFlagGet(52) then
		--_0b152c
		if not eventFlagGet(53) then
			dialog"[SABIN]: Let me have at it!"
			_0b1473()
			objScript{objIndex=21, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objAction(objIndex, 10, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			dialog"[CYAN]: What a mess!!\nBe careful, Sir!!"
			_0b0e1c()
			eventBattle{eventBattleOptionsIndex=13, background=14}
			PostBattle()
			updateParty()
			eventFlagSet(1070, false)
			deleteObj(21)
			sortObjects()
			objSetVisible(21, false)
			eventFlagSet(1071, false)
			deleteObj(22)
			sortObjects()
			objSetVisible(22, false)
			fadeIn()
			eventFlagSet(1072, true)
			createObj(23)
			sortObjects()
			objSetVisible(23, true)
			eventFlagSet(1073, true)
			createObj(24)
			sortObjects()
			objSetVisible(24, true)
			dialog("[CYAN]: Urgh!!!\nWho released this poison?\n [SLEEP 3][KEYPRESS][END]", {async=true,bottomOfScreen=true})
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 0, 1)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 1)
				sleep(1/15)
				objSetDir(objIndex, 3)
				sleep(4/15)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=23, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 4)
			end}
			objScript{objIndex=24, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				sleep(4/15)
				objMove(objIndex, 2, 4)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
			end}
			objScript{objIndex=18, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=24, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objSetDir(objIndex, 3)
				objMove(objIndex, 2, 1)
			end}
			objScript{objIndex=23, block=true, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objSetDir(objIndex, 3)
				objMoveDiag(objIndex, 1)
			end}
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			eventFlagSet(53, true)
			objScript{objIndex=18, cb=|objIndex|do
				objSetDir(objIndex, 1)
				objMoveDiag(objIndex, 3)
				objEnableAnimation(objIndex)
			end}
			objScript{objIndex=24, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
			objScript{objIndex=23, block=true, cb=|objIndex|do
				sleep(1/15)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
			objScript{objIndex=18, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
				objSetDir(objIndex, 1)
				objAction(objIndex, 10, true)
			end}
			objScript{objIndex=24, cb=|objIndex|do
				objMoveDiag(objIndex, 9)
			end}
			objScript{objIndex=23, block=true, cb=|objIndex|do
				sleep(1/15)
				objMove(objIndex, 3, 1)
				sleep(2/15)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=24, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objAction(objIndex, 10, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objJump(objIndex)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			return
		end
		--_0b15d9
		if eventFlagGet(54) then return _0b1646() end
		dialog"Look…we're gonna have to do this together!"
		_0b1473()
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objAction(objIndex, 10, false)
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objEnableAnimation(objIndex)
		end}
		dialog"[CYAN]: The thought had occurred to me as well!"
		_0b0e1c()
		eventBattle{eventBattleOptionsIndex=14, background=14}
		PostBattle()
		updateParty()
		eventFlagSet(700, false)
		eventFlagSet(1072, false)
		deleteObj(23)
		sortObjects()
		objSetVisible(21, false)
		eventFlagSet(1073, false)
		deleteObj(24)
		sortObjects()
		objSetVisible(24, false)
		eventFlagSet(1067, false)
		deleteObj(18)
		sortObjects()
		objSetVisible(18, false)
		fadeIn()
		createObj(2)
		charSetParty(2, 1)
		sortObjects()
		fadeInSong(28, 64, true)
		SetPartyForCharFlag()
		PartySetNotSolid()
		setCharSwitchFlags(0xde)
		if eventFlagGet(419) then
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 3)
			end}
		end
		--_0b1635
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		eventFlagSet(54, true)
		return _0b1646()
	end
	eventFlagSet(700, true)
	dialog"[SABIN]: May I give you a hand?!"
	_0b1473()
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	dialog"[CYAN]: Thank you…\nwhomever you are."
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=13, background=14}
	PostBattle()
	updateParty()
	eventFlagSet(1068, false)
	deleteObj(19)
	sortObjects()
	objSetVisible(19, false)
	eventFlagSet(1069, false)
	deleteObj(20)
	sortObjects()
	objSetVisible(20, false)
	fadeIn()
	eventFlagSet(1070, true)
	createObj(21)
	sortObjects()
	objSetVisible(21, true)
	eventFlagSet(1071, true)
	createObj(22)
	sortObjects()
	objSetVisible(22, true)
	dialog("[CYAN]: Ohhh!\nThis is too much! [SLEEP 3][KEYPRESS][END]", {async=true})
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 24, false)
		sleep(1/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		sleep(8/15)
		objSetDir(objIndex, 0)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetDir(objIndex, 3)
		objSetDir(objIndex, 2)
		objSetDir(objIndex, 3)
		objMove(objIndex, 3, 2)
		sleep(8/15)
		objSetDir(objIndex, 0)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 3, 1)
	end}
	_0b1473()
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	eventFlagSet(52, true)
	_0b1473()
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

map.touch[44]=||do
	if not eventFlagGet(360) then return end
	if eventFlagGet(359) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 2)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 1)
	end}
	_0b16f8()
end

map.touch[45]=||do
	if not eventFlagGet(360) then return end
	if eventFlagGet(359) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 1)
	end}
	_0b16f8()
end

map.touch[46]=||do
	if not eventFlagGet(360) then return end
	if eventFlagGet(359) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 0, 4)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 1)
	end}
	_0b16f8()
end

map.touch[0]=map.touch[1]:=map.touch[2]:=map.touch[3]:=map.touch[4]:=||do
	if eventFlagGet(437) then return end
	if not eventFlagGet(54) then
		objScript{objIndex=49, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 15, false)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 34, false)
			sleep(1/15)
			objAction(objIndex, 9, false)
			objEnableAnimation(objIndex)
		end}
		dialog"[SABIN]: Uwaaa![CLEAR]It's that poison!\nThis isn't gonna be easy…"
		objWaitFor(49)
		eventFlagSet(437, true)
	--_0b18f9
	elseif not eventFlagGet(434) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 1)
		end}
		dialog"[SABIN]: Nothing but poison this way!"
		eventFlagSet(437, true)
	else
		--_0b190a
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 1)
		end}
		dialog"[SABIN]: Nothing but poison this way!"
		eventFlagSet(437, true)
	end
end

map.touch[5]=map.touch[6]:=||do
	if eventFlagGet(369) then return end
	if eventFlagGet(54) then return end
	if eventFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objMove(objIndex, 3, 1)
	end}
	dialog"[SABIN]: That guy's a sitting duck! Gotta help him, fast!"
	eventFlagSet(437, true)
end

map.touch[7]=map.touch[8]:=map.touch[9]:=map.touch[10]:=map.touch[11]:=map.touch[12]:=||do
	if eventFlagGet(369) then return end
	if eventFlagGet(54) then return end
	if eventFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objMove(objIndex, 2, 1)
	end}
	dialog"[SABIN]: That guy's a sitting duck! Gotta help him, fast!"
	eventFlagSet(437, true)
end

map.touch[47]=map.touch[48]:=map.touch[49]:=map.touch[50]:=map.touch[51]:=map.npc[12]:=||do
	if eventFlagGet(500) then return end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"End of the line!"
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=15, background=14}
	PostBattle()
	updateParty()
	fadeIn()
	objSetVehicle(28, 2, false)
	eventFlagSet(500, true)
	eventFlagSet(1081, true)
	createObj(31)
	objSetVisible(31, true)
	eventFlagSet(1078, false)
	deleteObj(28)
	objSetVisible(28, false)
end

map.npc[15]=||do
	if eventFlagGet(369) then return end
	dialog"End of the line!"
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=17, background=14}
	PostBattle()
	updateParty()
	setMapLayer{layer=1, x=16, y=30, w=1, h=1, data={60}, refresh=true}
	fadeIn()
	objSetVehicle(31, 2, false)
	eventFlagSet(369, true)
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objSetSolid(49, true)
end

map.touch[52]=map.touch[53]:=map.npc[13]:=||do
	if eventFlagGet(501) then return end
	dialog"There's nowhere to run!"
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
		sleep(2/15)
		objMove(objIndex, 0, 3)
		sleep(2/15)
		objMove(objIndex, 3, 1)
	end}
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=16, background=14}
	PostBattle()
	updateParty()
	fadeIn()
	objSetVehicle(29, 2, false)
	eventFlagSet(1078, false)
	deleteObj(28)
	objSetVisible(28, false)
	eventFlagSet(1080, true)
	createObj(30)
	objSetVisible(30, true)
	eventFlagSet(501, true)
end

map.touch[54]=map.npc[14]:=||do
	if eventFlagGet(502) then return end
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	dialog"Who said anything about running?!"
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=17, background=14}
	PostBattle()
	updateParty()
	fadeIn()
	objSetVehicle(30, 2, false)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		changeLayerPriority(3)
	end}
	eventFlagSet(1079, false)
	deleteObj(29)
	objSetVisible(29, false)
	eventFlagSet(502, true)
end

map.touch[55]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	map.touch[56]()
end

map.touch[57]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	map.touch[56]()
end

map.touch[56]=||do
	if eventFlagGet(55) then return end
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	eventFlagSet(1081, false)
	deleteObj(31)
	objSetVisible(31, false)
	SetPartyForCharFlag()
	objStatusAnd(5, 0xfff7)
	objStatusAnd(2, 0xfff7)
	setCharSwitchFlags(0xde)
	if eventFlagGet(419) then
		objStatusAnd(3, 0xfff7)
	end
	if eventFlagGet(419) then
		objSetVehicle(3, 2, true)
		objScript{objIndex=3, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
	end
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(5, 0, false)
	eventFlagSet(1065, true)
	createObj(16)
	objSetVisible(16, true)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 35, 13)
		objSetDir(objIndex, 0)
	end}
	playSound(40)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 4)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 22, false)
	end}
	dialog("[SABIN]: Can't believe we've made it this far…\nSay, how do we get to Narshe from here?[CLEAR][CYAN]: Narshe, eh?[CLEAR]Only one route, through the forest to the south.", {bottomOfScreen=true})
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	dialog("[SABIN]: All right!\nIt's decided.\nLet's get going!", {bottomOfScreen=true})
	objSetVehicle(2, 0, false)
	eventFlagSet(1066, true)
	createObj(17)
	objSetVisible(17, true)
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 37, 13)
		objSetDir(objIndex, 0)
	end}
	playSound(40)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 11)
		sleep(4/15)
	end}
	if eventFlagGet(419) then
		objSetSolid(3, false)
		eventFlagSet(1080, true)
		createObj(30)
		playSound(40)
		objSetVehicle(3, 0, false)
		objScript{objIndex=30, block=true, cb=|objIndex|do
			objSetPos(objIndex, 36, 14)
			objSetDir(objIndex, 0)
		end}
		objSetVisible(30, true)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objJumpHigh(objIndex)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 0, 1)
		end}
	end
	setScreenLocked(false)
	objSetSolid(2, false)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	if eventFlagGet(419) then
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
	end
	PartyHideAllExceptLeaderAndGiveUserControl()
	objSetSolid(2, true)
	if eventFlagGet(419) then
		objSetSolid(3, true)
	end
	eventFlagSet(55, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
	end}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
	end}
	setScreenLocked(false)
	eventFlagSet(460, false)
	battleFlagSet(75, false)
	updateParty()
	setUserControl(true)
	setMap{mapIndex=0, dir=3, pos={0xb3, 0x47}}
	endScript()
end

return map
