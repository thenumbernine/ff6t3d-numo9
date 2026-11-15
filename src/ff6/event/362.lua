local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map362_ ----------------
-- Fanatics' Tower: Bottom

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty

map.start=||do
	battleFlagSet(56, false)
	if eventFlagGet(438) then return end
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(19, false)
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 4)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 8)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 5)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 7)
		until false
	end}
	if not eventFlagGet(186) then
		objScript{objIndex=19, cb=|objIndex|do
			repeat
				objMove(objIndex, 1, 6)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 8)
				objMove(objIndex, 3, 4)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 6)
			until false
		end}
	end
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 7)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 5)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 8)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 4)
		until false
	end}
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 3)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		repeat
			objJump(objIndex)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objJump(objIndex)
			objSetDir(objIndex, 0)
			sleep(16/15)
		until false
	end}
end

map.npc[6]=||do
	dialog"The members of the “Cult of Kefka” live in this tower.\nThere's something wondrous atop it![CLEAR]You can only use magic attacks inside, so unless your magic's strong, you'll never make it to the top!"
end

map.npc[7]=||do
	dialog"Treasure…treasure."
end

map.npc[8]=||do
	dialog"For 100000 GP I'll tell ya 'bout a secret treasure!\n[PROMPT] (Hand over 100000 GP!)\n[PROMPT] (No way!)"
	return callForDialogResult(
		||do
			takeGP(60000)
			if eventFlagGet(446) then return NotEnoughGP() end
			takeGP(40000)
			if eventFlagGet(446) then
				giveGP(60000)
				if not eventFlagGet(559) then return NotEnoughGP() end
			else
				dialog"Hooey!!!! [PAUSE]\nRight, here's the scoop:\nBeneath the Desert of Figaro lies an ancient castle.[CLEAR]…loaded with treasure.\nBy the way, an old man who lives in the Weapon Shop in Narshe is looking for you…"
			end
		end,
		assert(Return)
	)
end

map.npc[9]=||do
	dialog"No use talking to them. They've sold their hearts to Kefka.\nAll they do is mope around, thinking of him…"
end

map.touch[1]=||do
	if eventFlagGet(186) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(424) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	if not eventFlagGet(559) then return map.touch[0]() end
end

map.touch[2]=||do
	if eventFlagGet(186) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(424) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	if not eventFlagGet(559) then return map.touch[0]() end
end

map.touch[3]=||do
	if eventFlagGet(186) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(424) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 0)
	end}
	return map.touch[0]()
end

map.touch[0]=||do
	if eventFlagGet(186) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(424) then return end
	sleep(1/2)
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(8, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 6)
	end}
	sleep(1/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
	end}
	sleep(8/60)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(8/60)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	dialog"[RELM]: You!!\nYou old fool!!!\nYou're still standing?!"
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			sleep(1/15)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			sleep(1/15)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			sleep(1/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			sleep(1/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			sleep(1/15)
		until false
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(8/15)
	end}
	sleep(1/4)
	fadeOutSong(128)
	playSound(106)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(186)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 0)
		objMove(objIndex, 2, 6)
		objEnableAnimation(objIndex)
	end}
	playSound(25)
	shakeScreen(243)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(6/15)
	end}
	sleep(1/2)
	dialog"[STRAGO]: [RELM]!\nIs that you, my dear?\nYou're alive!!"
	playSong(15)
	sleep(1)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(6/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[RELM]: Idiot!\nOf course I'm all right!\n[STRAGO]: Oh…\nI'm so happy…[CLEAR][RELM]: Did you think I was gonna check out before you, old man?! [PAUSE]Ah, ha, ha…"
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	for i=1,4 do
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		sleep(4/60)
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		sleep(4/60)
	end
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[STRAGO]: You're as foul-mouthed as ever, bless your heart![CLEAR][RELM]: Come along now…\nWe're all glad to see you!"
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
	end}
	sleep(1)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(3/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	playSound(106)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(106)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 6)
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(106)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	playSound(106)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 22, false)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	dialog"[STRAGO]: Whoa!\nWell I'll be…\nAll right, make room for me!"
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(3/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(3/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
	end}
	sleep(1/2)
	fadeOutSong(128)
	fadeOut(4)
	waitForFade()
	sleep(2)
	CountParty()
	if not eventFlagGet(419) then
		createObj(7)
		charSetParty(7, 1)
		sortObjects()
	end
	objSetFullHPMP(7)
	objIncHP(7, math.huge)
	objIncMP(7, math.huge)
	objStatusAnd(7, 0x0000)
	eventFlagSet(759, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	eventFlagSet(186, true)
	eventFlagSet(1657, false)
	setMap{mapIndex=362, dir=0, pos={0x08, 0x0d}, useStartEvent=true, async=true}
	setUserControl(true)
end

return map
