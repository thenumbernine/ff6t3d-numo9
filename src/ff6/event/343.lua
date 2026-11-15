local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map343_ ----------------
-- Thamasa: Exterior (WoB, First Time)

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceDownAtNPC = commonEvents!.MoveToFaceDownAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local thamasaEvents = require 'ff6.event.thamasa'
local InitSong = thamasaEvents!.InitSong
local IveNeverSeenYouBefore = thamasaEvents!.IveNeverSeenYouBefore
local SayFIRE = thamasaEvents!.SayFIRE
local SayRight = thamasaEvents!.SayRight

map.npc[24] = commonEvents!.DogBark

map.start=||do
	InitSong()
	if eventFlagGet(144) then return end
	if not eventFlagGet(142) then
		--_0bd51e
		setMapLayer{layer=1, x=35, y=21, w=1, h=1, data={240}}
		setMapLayer{layer=1, x=34, y=12, w=14, h=13, data={240, 147, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 72, 194, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 88, 187, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 240, 187, 69, 49, 49, 49, 192, 193, 71, 71, 71, 49, 49, 49, 70, 240, 85, 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 49, 86, 240, 101, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 102, 240, 69, 66, 67, 68, 72, 71, 5, 71, 71, 66, 67, 68, 70, 240, 85, 71, 71, 71, 56, 55, 21, 55, 55, 71, 71, 71, 86, 240, 101, 162, 37, 38, 88, 34, 35, 36, 87, 37, 38, 121, 102, 240, 240, 178, 53, 54, 226, 50, 51, 52, 226, 53, 54, 137, 187, 240, 240, 240, 240, 241, 242, 226, 226, 226, 242, 243, 197, 197, 240, 240, 240, 240, 240, 240, 240, 241, 226, 243, 240, 6, 64, 64, 6, 240, 240, 240, 240, 240, 240, 240, 224, 240, 240, 240, 6, 6, 240}}
		setMapLayer{layer=1, x=48, y=15, w=1, h=6, data={240, 240, 240, 240, 240, 240}}
		setMapLayer{layer=2, x=36, y=12, w=11, h=10, data={38, 8, 38, 27, 38, 38, 38, 38, 38, 8, 38, 23, 24, 20, 43, 20, 20, 20, 20, 20, 24, 25, 5, 24, 9, 12, 12, 12, 12, 12, 7, 24, 6, 39, 24, 41, 38, 38, 38, 38, 38, 39, 24, 41, 28, 24, 20, 20, 26, 20, 26, 20, 20, 24, 6, 44, 40, 9, 11, 42, 11, 42, 12, 7, 40, 41, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38, 70, 70, 70, 38, 38, 38, 38}}
		refreshMapLayerChanges()
		return
	end
	objSetVisible(17, false)
	setMapLayer{layer=1, x=38, y=23, w=6, h=2, data={240, 240, 241, 226, 243, 240, 240, 240, 240, 224, 240, 240}}
	setMapLayer{layer=1, x=36, y=18, w=2, h=3, data={192, 67, 162, 71, 18, 136}}
	setMapLayer{layer=1, x=40, y=18, w=1, h=2, data={192, 162}}
	setMapLayer{layer=1, x=43, y=18, w=1, h=2, data={192, 162}}
	setMapLayer{layer=1, x=45, y=18, w=2, h=1, data={67, 68}}
	setMapLayer{layer=2, x=40, y=13, w=3, h=3, data={20, 20, 20, 12, 12, 12, 218, 218, 218}}
	setMapLayer{layer=2, x=36, y=14, w=2, h=1, data={39, 24}}
	setMapLayer{layer=2, x=45, y=14, w=2, h=4, data={24, 41, 24, 41, 24, 41, 192, 41}}
	setMapLayer{layer=2, x=39, y=16, w=3, h=1, data={20, 26, 20}}
	setMapLayer{layer=3, x=36, y=13, w=10, h=7, data={3, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 67, 65, 0, 66, 0, 0, 0, 0, 0, 0, 0, 68, 0, 0, 0, 0, 66, 0, 0, 3, 65, 0, 3, 1, 66, 67, 0, 0, 0, 1, 68, 0, 0, 4, 69, 0, 0, 0, 0, 4, 129, 0, 3, 0, 0, 0, 131, 1, 3, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0}}
	refreshMapLayerChanges()
	for i=1,11 do
		changeBackgroundPalette{func=4, color=3, intensity=3, 21, 24}
		changeBackgroundPalette{func=4, color=3, intensity=3, 32, 48}
		changeBackgroundPalette{func=4, color=3, intensity=3, 53, 119}
		changeBackgroundPalette{func=4, color=6, intensity=3, 25, 31}
		changeBackgroundPalette{func=4, color=6, intensity=3, 17, 20}
		changeBackgroundPalette{func=4, color=6, intensity=3, 49, 52}
		changeBackgroundPalette{func=1, color=4, intensity=3, 13, 15}
	end
	for i=1,5 do
		changeSpritePalette{func=4, color=6, intensity=3}
	end
	objScript{objIndex=37, cb=|objIndex|do
		objSetDir(objIndex, 2)
		repeat
			objJump(objIndex)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=38, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 0)
		repeat
			objJump(objIndex)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 23, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
		until false
	end}
end

map.npc[0]=map.npc[21]:=map.npc[22]:=||do
	if eventFlagGet(144) then
		dialog"[STRAGO] is a Blue Mage by training. He can memorize the attacks of monsters he has fought…"
	elseif not eventFlagGet(125) then
		return IveNeverSeenYouBefore()
	elseif eventFlagGet(400) then
		return SayFIRE()
	elseif eventFlagGet(141) then
		dialog"Old man [STRAGO] looks like he's on his last legs, but he used to be a powerful warrior."
	else
		dialog"Espers? What in blazes are they? If they're animals, talk to the old guy that lives on the edge of town."
	end
end

-- also map348_npc0
map.npc[10]=||do
	if not eventFlagGet(125) then
		return IveNeverSeenYouBefore()
	elseif eventFlagGet(144) then
		dialog"MAYOR: No one is to divulge that we are able to use magic!"
	elseif eventFlagGet(400) then
		return SayFIRE()
	else
		dialog"MAYOR: Welcome, welcome!\n[PAUSE]Magic…? What is this “magic”?"
	end
end

map.npc[1]=||do
	if not eventFlagGet(125) then
		return SayRight()
	elseif eventFlagGet(400) then
		return SayFIRE()
	else
		dialog"Oh, wow!!!\nStrangers!!"
	end
end

map.npc[2]=||do
	if eventFlagGet(145) then
		dialog"Use rods as items during battle for some amazing results![CLEAR]Only problem is they break after being used once!"
	elseif not eventFlagGet(141) or not eventFlagGet(125) then
		dialog"For some reason the inn keeper doesn't like strangers!"
	elseif eventFlagGet(400) then
		return SayFIRE()
	else
		dialog"Have you talked to old man [STRAGO]? Do so, and the inn keeper may be more reasonable."
	end
end

map.npc[3]=||do
	if not eventFlagGet(125) then
		dialog"Get outta the way!"
	elseif eventFlagGet(144) then
		dialog"My house burned down!"
	elseif eventFlagGet(400) then
		dialog"Waaah…my beautiful house…!"
	elseif eventFlagGet(141) then
		dialog"Have you met little [RELM]? She loves to paint pictures! Wonder if she'd do my portrait?"
	else
		dialog"Ha!\nNo admittance!"
	end
end

map.touch[0]=||do
	if not eventFlagGet(125) or eventFlagGet(139) or eventFlagGet(142) then return end
	eventFlagSet(1286, true)
	sortObjects()
	createObj(22)
	objSetVisible(22, true)
	sortObjects()
	dialog("Uh?! What was that?", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 5)
	end}
	sleep(5/4)
	dialog("FIRE!!", {bottomOfScreen=true})
	sleep(1/2)
	playSound(22)
	createObj(21)
	objSetVisible(21, true)
	sleep(1/4)
	objSetVisible(21, false)
	sleep(1)
	dialog("FIRE!!", {bottomOfScreen=true})
	playSound(22)
	objSetVisible(21, true)
	sleep(3/4)
	objSetVisible(21, false)
	sleep(6/4)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	dialog("N'ga! Oh no!", {bottomOfScreen=true})
	sleep(1/4)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objSetVisible(22, false)
	deleteObj(22)
	eventFlagSet(139, true)
	eventFlagSet(1286, false)
end

map.touch[1]=||do
	if not eventFlagGet(125) or eventFlagGet(140) or eventFlagGet(142) then return end
	eventFlagSet(1286, true)
	sortObjects()
	createObj(23)
	objSetVisible(23, true)
	createObj(24)
	objSetVisible(24, true)
	sortObjects()
	dialog("Uh?! What was that?", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	dialog("Mama…it hurts…", {bottomOfScreen=true})
	sleep(1/2)
	dialog("Oh all right. Cure…", {async=true,bottomOfScreen=true})
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	waitForDialogWindow()
	sleep(1/2)
	createObj(25)
	sortObjects()
	objSetVisible(25, true)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
		sleep(2/15)
		objAction(objIndex, 28, false)
		sleep(2/15)
		objAction(objIndex, 27, false)
		sleep(2/15)
		objAction(objIndex, 28, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objSetVisible(25, false)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	sleep(1)
	dialog("…medicine.where is my cure medicine?!", {async=true,bottomOfScreen=true})
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
	end}
	waitForDialogWindow()
	sleep(1/2)
	dialog("Mama!\nPlease use cure on me!", {async=true,bottomOfScreen=true})
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 2)
	end}
	waitForDialogWindow()
	eventFlagSet(140, true)
	deleteObj(23)
	objSetVisible(23, false)
	deleteObj(24)
	objSetVisible(24, false)
	sortObjects()
	eventFlagSet(1286, false)
end

map.npc[4]=||do
	MoveToFaceDownAtNPC()
	SetPartyForCharFlag()
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 23, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
		until false
	end}
	dialog"[STRAGO]: [RELM]'s inside that house!"
	sleep(5/4)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(5/4)
	shakeScreen(63)
	playSound(137)
	setMapLayer{layer=1, x=40, y=18, w=1, h=2, data={26, 42}}
	setMapLayer{layer=2, x=40, y=13, w=3, h=2, data={209, 212, 211, 12, 228, 243}}
	setMapLayer{layer=2, x=36, y=14, w=2, h=1, data={196, 197}}
	setMapLayer{layer=2, x=45, y=16, w=2, h=1, data={197, 198}}
	setMapLayer{layer=3, x=36, y=13, w=10, h=7, data={65, 0, 0, 0, 67, 0, 3, 0, 0, 3, 68, 67, 65, 3, 66, 3, 0, 0, 0, 0, 0, 0, 68, 0, 0, 0, 3, 66, 65, 0, 3, 65, 0, 3, 1, 66, 67, 0, 0, 0, 1, 68, 0, 2, 4, 69, 0, 2, 0, 0, 4, 129, 0, 3, 0, 0, 1, 131, 1, 3, 0, 0, 0, 0, 0, 0, 4, 67, 4, 0}}
	refreshMapLayerChanges()
	eventFlagSet(1287, true)
	createObj(28)
	createObj(29)
	createObj(30)
	createObj(31)
	createObj(32)
	createObj(33)
	createObj(34)
	createObj(35)
	createObj(36)
	createObj(26)
	createObj(23)
	createObj(27)
	sortObjects()
	sleep(1/2)
	shakeScreen(56)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	shakeScreen(58)
	sleep(1/2)
	shakeScreen(56)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(3/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/4)
	dialog("[STRAGO]: [RELM]!!!!!", {async=true})
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 23, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	waitForDialogWindow()
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(6/4)
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 16, false)
			sleep(1/15)
			objAction(objIndex, 17, false)
			sleep(1/15)
		until false
	end}
	sleep(3/4)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	dialog"[LOCKE]: What're you doing?"
	sleep(3/4)
	dialog"Flames be GONE!!! [SLEEP 2][KEYPRESS][END]"
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(5/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 31, false)
		sleep(5/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 23, false)
	end}
	playSound(1)
	objSetVisible(28, true)
	objSetVisible(30, true)
	objSetVisible(36, true)
	objSetSolid(28, false)
	objSetSolid(30, false)
	objSetSolid(36, false)
	sleep(1/4)
	playSound(23)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objSetVisible(29, true)
	objSetVisible(31, true)
	objSetVisible(32, true)
	objSetVisible(33, true)
	objSetVisible(34, true)
	objSetVisible(35, true)
	objSetSolid(29, false)
	objSetSolid(31, false)
	objSetSolid(32, false)
	objSetSolid(33, false)
	objSetSolid(34, false)
	objSetSolid(35, false)
	sleep(1/4)
	playSound(24)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(1/2)
	objSetVisible(30, false)
	objSetVisible(33, false)
	objSetVisible(36, false)
	sortObjects()
	objSetVisible(26, true)
	sortObjects()
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetPos(objIndex, 28, 23)
	end}
	eventFlagSet(1286, true)
	objSetVisible(23, true)
	sortObjects()
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetPos(objIndex, 27, 24)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=38, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 8)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 7)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 8)
	end}
	dialog("MAYOR: Magic is forbidden!\n[TERRA]: Magic…?!", {async=true})
	sleep(1)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	waitForDialogWindow()
	sleep(3/4)
	dialog("[STRAGO]: I don't care!\n[PAUSE][RELM]'s inside!!!", {async=true})
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 13, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
		until false
	end}
	waitForDialogWindow()
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	for i=1,4 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 16, false)
			sleep(1/15)
			objAction(objIndex, 17, false)
			sleep(1/15)
		end}
	end
	sleep(3/4)
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	playSound(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 41, 23)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 41, 23)
	end}
	objSetVisible(28, true)
	objSetVisible(30, true)
	dialog"Flames be GONE!!! [SLEEP 2][KEYPRESS][END]"
	sleep(1/4)
	playSound(23)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 41, 18)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 41, 18)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetPos(objIndex, 41, 18)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetPos(objIndex, 41, 18)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetPos(objIndex, 41, 18)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetPos(objIndex, 41, 18)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetPos(objIndex, 41, 18)
	end}
	objSetVisible(31, true)
	objSetVisible(32, true)
	objSetVisible(33, true)
	objSetVisible(34, true)
	objSetVisible(35, true)
	objSetVisible(36, true)
	sleep(1/4)
	playSound(24)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(1/2)
	objSetVisible(30, false)
	objSetVisible(33, false)
	objSetVisible(36, false)
	sortObjects()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	sleep(1/2)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"Mayor!!"
	sleep(3/4)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(3/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
	end}
	dialog"MAYOR: All right.\n[PAUSE]We really have no choice."
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"MAYOR: Stand back."
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(4/15)
		objMove(objIndex, 1, 5)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(23)
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objSetVisible(27, true)
	objSetSolid(27, false)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	for i=1,4 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 16, false)
			sleep(1/15)
			objAction(objIndex, 17, false)
			sleep(1/15)
		end}
	end
	sleep(3/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	playSound(1)
	createObj(28)
	createObj(30)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 41, 22)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 41, 22)
	end}
	objSetVisible(28, true)
	objSetVisible(30, true)
	dialog"Flames be GONE!!! [SLEEP 2][KEYPRESS][END]"
	sleep(1/4)
	playSound(23)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	createObj(29)
	createObj(31)
	createObj(32)
	createObj(33)
	createObj(34)
	createObj(35)
	createObj(36)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 41, 17)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 41, 17)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetPos(objIndex, 41, 17)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetPos(objIndex, 41, 17)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetPos(objIndex, 41, 17)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetPos(objIndex, 41, 17)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetPos(objIndex, 41, 17)
	end}
	objSetVisible(31, true)
	objSetVisible(32, true)
	objSetVisible(33, true)
	objSetVisible(34, true)
	objSetVisible(35, true)
	objSetVisible(36, true)
	sleep(1/4)
	playSound(24)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(1/2)
	objSetVisible(30, false)
	objSetVisible(33, false)
	objSetVisible(36, false)
	sortObjects()
	playSound(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 40, 23)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 40, 23)
	end}
	objSetVisible(28, true)
	objSetVisible(30, true)
	dialog"Flames be GONE!!! [SLEEP 2][KEYPRESS][END]"
	sleep(1/4)
	playSound(23)
	setScreenLocked(true)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	createObj(29)
	createObj(31)
	createObj(32)
	createObj(33)
	createObj(34)
	createObj(35)
	createObj(36)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 40, 18)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 40, 18)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetPos(objIndex, 40, 18)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetPos(objIndex, 40, 18)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetPos(objIndex, 40, 18)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetPos(objIndex, 40, 18)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetPos(objIndex, 40, 18)
	end}
	objSetVisible(31, true)
	objSetVisible(32, true)
	objSetVisible(33, true)
	objSetVisible(34, true)
	objSetVisible(35, true)
	objSetVisible(36, true)
	sleep(1/4)
	playSound(24)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(1/2)
	objSetVisible(30, false)
	objSetVisible(33, false)
	objSetVisible(36, false)
	sortObjects()
	playSound(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 24)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 24)
	end}
	objSetVisible(28, true)
	objSetVisible(30, true)
	dialog"Flames be GONE!!! [SLEEP 2][KEYPRESS][END]"
	sleep(1/4)
	playSound(23)
	setScreenLocked(true)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	createObj(29)
	createObj(31)
	createObj(32)
	createObj(33)
	createObj(34)
	createObj(35)
	createObj(36)
	objScript{objIndex=29, cb=|objIndex|do
		objSetPos(objIndex, 43, 19)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetPos(objIndex, 43, 19)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetPos(objIndex, 43, 19)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetPos(objIndex, 43, 19)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetPos(objIndex, 43, 19)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetPos(objIndex, 43, 19)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 19)
	end}
	objSetVisible(31, true)
	objSetVisible(32, true)
	objSetVisible(33, true)
	objSetVisible(34, true)
	objSetVisible(35, true)
	objSetVisible(36, true)
	sleep(1/4)
	playSound(24)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		sleep(1/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		sleep(1/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(1/2)
	objSetVisible(30, false)
	objSetVisible(33, false)
	objSetVisible(36, false)
	sortObjects()
	objSetSolid(28, true)
	objSetSolid(29, true)
	objSetSolid(30, true)
	objSetSolid(31, true)
	objSetSolid(32, true)
	objSetSolid(33, true)
	objSetSolid(34, true)
	objSetSolid(35, true)
	objSetSolid(36, true)
	sleep(1)
	playSound(137)
	shakeScreen(255)
	setMapLayer{layer=3, x=35, y=11, w=13, h=9, data={0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 66, 4, 0, 0, 65, 2, 66, 65, 0, 0, 0, 65, 0, 0, 0, 67, 1, 68, 0, 0, 68, 1, 0, 1, 68, 67, 2, 1, 66, 65, 2, 2, 3, 0, 4, 0, 4, 0, 0, 5, 4, 3, 68, 5, 69, 65, 1, 0, 65, 131, 3, 65, 0, 67, 1, 3, 67, 0, 0, 4, 67, 68, 0, 1, 68, 67, 66, 4, 2, 67, 65, 3, 0, 65, 195, 0, 4, 129, 0, 130, 3, 0, 1, 68, 1, 3, 68, 0, 0, 3, 0, 0, 0, 0, 0, 4, 67, 4, 0, 3, 0}}
	refreshMapLayerChanges()
	shakeScreen(252)
	playSound(137)
	objScript{objIndex=20, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=38, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	playSound(137)
	shakeScreen(251)
	sleep(5/4)
	shakeScreen(248)
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	sleep(3/4)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[STRAGO]: It's no use.\nThe fire's too strong![CLEAR]MAYOR: I think that's because they keep so many Fire Rods in here."
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	dialog"[STRAGO]: I'm going in!"
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 6)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(3/15)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		sleep(5/15)
		repeat
			objSetDir(objIndex, 1)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
		until false
	end}
	dialog("[TERRA]: Wait…I'm going too.\n[LOCKE]: Count me in. You'd better stay out here, gramps.[CLEAR][STRAGO]: Fool!\nI may be old, but I'm not powerless!", {bottomOfScreen=true})
	sleep(1/2)
	objSetSolid(1, false)
	objSetSolid(0, false)
	objSetSolid(20, false)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objSetVisible(20, false)
	sortObjects()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	charResetStats(7, 7)
	createObj(7)
	objSetSprite(7, 7)
	objSetPal(7, 3)
	charSetParty(7, 1)
	sortObjects()
	eventFlagSet(743, true)
	eventFlagSet(759, true)
	objStatusAnd(7, 0x4008)
	objIncHP(7, math.huge)
	objIncMP(7, math.huge)
	sortObjects()
	playSound(137)
	shakeScreen(251)
	sleep(1)
	shakeScreen(248)
	objScript{objIndex=26, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=38, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objJumpHigh(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objEnableAnimation(objIndex)
	end}
	sleep(3/4)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("Quickly!", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
	end}
	playSound(44)
	setMapLayer{layer=1, x=41, y=18, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	fadeOut()
	setScreenLocked(false)
	eventFlagSet(1289, false)
	eventFlagSet(1286, false)
	eventFlagSet(1304, true)
	setMap{mapIndex=351, dir=0, pos={0x04, 0x0b}, async=true}
	playSong(74)
	setUserControl(true)
end

return map
