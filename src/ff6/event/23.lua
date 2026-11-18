local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map23_ ----------------
-- Intro Cutscene Narshe North Cliff

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f

timerAddrs[0x0cd52d]=||do
	if not eventFlagGet(574) or eventFlagGet(575) then return end
	setUserControl(false)
	stopTimer(0)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("Kupo!!", {bottomOfScreen=true})
	objScript{objIndex=28, cb=|objIndex|do
		while true do
			objAction(objIndex, 26, false)
			sleep(1/15)
			objAction(objIndex, 13, true)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(1/15)
			objAction(objIndex, 14, false)
			sleep(1/15)
		end
	end}
	dialog("G'heh!\nGot a wild one, here…!\nUwaaa!", {bottomOfScreen=true})
	sleep(6/4)
	objSetSolid(27, false)
	objSetSolid(28, false)
	objScript{objIndex=27, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 4)
		objJump(objIndex)
		objMove(objIndex, 3, 4)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
	end}
	playSound(187)
	shakeScreen(243)
	sleep(1)
	dialog("\n[TAB 5]Grrrr…\n[TAB 5]You'll never get this\n[TAB 5]“Gold Hairpin”![END]Ku", {hideBG=true,bottomOfScreen=true})
	eventFlagSet(1601, true)	-- Narshe_Cliffs_BlockedBridge
	createObj(29)
	objSetVisible(29, true)
	sortObjects()
	eventFlagSet(575, true)
	objSetSolid(27, true)
	objSetSolid(28, true)
	setUserControl(true)
end

--_0cd4a8:
map.touch[0]=||do
	if not eventFlagGet(572) or eventFlagGet(573) then return end
	createObj(26)
	objSetVisible(26, true)
	sortObjects()
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
	end}
	objSetVisible(26, false)
	sortObjects()
	eventFlagSet(573, true)
	eventFlagSet(1600, true)	-- Narshe_Cliffs_LoneWolfMog
	createObj(28)
	createObj(27)
	objSetVisible(28, true)
	objSetVisible(27, true)
	sortObjects()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
	end}
	eventFlagSet(1603, false)
	setUserControl(true)
end

--_0cd4dd:
map.touch[1]=||do
	if not eventFlagGet(573) or eventFlagGet(575) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	if not eventFlagGet(559) then map.touch[2]() end
end

--_0cd4f1:
map.touch[3]=||do
	if not eventFlagGet(573) or eventFlagGet(575) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map.touch[2]()
end

--_0cd4fe:
map.touch[2]=||do
	if not eventFlagGet(573) or eventFlagGet(575) then return end
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"Halt!\nDon't move or this one's dust…!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
	end}
	setUserControl(true)
	eventFlagSet(574, true)
	startTimer{duration=240, timerIndex=0, endsBattle=true, cb=0x0cd52d}
end

--_0cd523:
map.touch[4]=map.touch[5]:=map.touch[6]:=||do
	if eventFlagGet(575) then return end
	stopTimer(0)
	setUserControl(true)
end

--_0cd594:
map.npc[11]=||do
	if not eventFlagGet(575) then return end
	dialog"Took the treasure from Lone Wolf, the pickpocket![CLEAR]\n[TAB 6]Got “Gold Hairpin”![END]"
	sleep(1/2)
	giveItem(205)
	dialog("\n\n\nKupo…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	playSound(186)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 8)
	end}
	objSetVisible(28, false)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	dialog"WOLF: Hmmm…if this is how it's gonna be then…take this!"
	objSetSolid(27, false)
	playSound(186)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	objSetVisible(27, false)
	sortObjects()
	objSetVisible(29, false)
	sortObjects()
	eventFlagSet(1600, false)	-- Narshe_Cliffs_LoneWolfMog
	eventFlagSet(1601, false)	-- Narshe_Cliffs_BlockedBridge
	objSetSolid(27, true)
	setUserControl(true)
end

--_0cd5df:
map.npc[12]=||do
	if not eventFlagGet(575) then return end
	charResetStats(10, 10)
	createObj(10)
	objSetSprite(10, 10)
	objSetPal(10, 5)
	eventFlagSet(762, true)	-- charAvail_mog
	eventFlagSet(746, true)	-- charInit_mog

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Dancer'
	gameState.unlockJob'Geomancer'

	sortObjects()
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		sleep(6/15)
	end}
	eventFlagSet(460, true)	-- songOverride
	playSong(49)
	dialog"Thankupo!"
	sleep(1/2)
	for i=1,6 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"Can you talk?!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,12 do
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	objSetVisible(49, false)
	objSetVisible(27, false)
	objSetVisible(16, false)
	sortObjects()
	_0ad00f()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	dialog("Human-loving, fast-talking,\nstreet-smart, SLAM-dancing…\nMoogle…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
	end}
	setScreenLocked(false)
	charSetName(10, 10)
	charNameChange(10)
	createObj(16)
	createObj(27)
	objSetVisible(49, true)
	objSetVisible(27, true)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	fadeIn()
	waitForFade()
	_0ad015()
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"That old psycho, Ramuh, came to me in a dream and told me to be expectin' you![CLEAR]And now… [PAUSE] I'm… [PAUSE]\ngonna join your party!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(6/4)
	dialog"WOLF: Hmmm…if this is how it's gonna be then…take this!"
	objSetSolid(27, false)
	playSound(186)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 4)
	end}
	objSetVisible(27, false)
	sortObjects()
	objSetSolid(27, true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 4)
	end}
	sleep(2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"I'll wait in the airship, kupo!"
	sleep(1/2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(1)
	objSetSolid(28, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 2)
	end}
	objSetVisible(28, false)
	sortObjects()
	eventFlagSet(460, false)	-- songOverride
	eventFlagSet(671, true)
	objSetVisible(29, false)
	sortObjects()
	eventFlagSet(1600, false)	-- Narshe_Cliffs_LoneWolfMog
	eventFlagSet(1601, false)	-- Narshe_Cliffs_BlockedBridge
	setUserControl(true)
end

return map
