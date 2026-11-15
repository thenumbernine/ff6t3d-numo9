local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map235_ ----------------
-- Opera House: Stage (Catwalk)

local commonEvents = require 'ff6.event.common'
local _0ac8f6 = commonEvents!._0ac8f6
local _0ac8e1 = commonEvents!._0ac8e1
local PartySetSolid = commonEvents!.PartySetSolid
local _0ac7fe = commonEvents!._0ac7fe
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local operaHouseEvents = require 'ff6.event.opera-house'
local _0af0fc = operaHouseEvents!._0af0fc
local _0af0fa = operaHouseEvents!._0af0fa
local _0af11f = operaHouseEvents!._0af11f
local _0ad2ec = operaHouseEvents!._0ad2ec
local _0abdba = operaHouseEvents!._0abdba
local _0aba0b = operaHouseEvents!._0aba0b

local map8_npc0 = require 'ff6.event.8'.npc![0]
local map231_start = require 'ff6.event.231'!.start

-- "You okay Maduin?" again...
map.npc[14] = require 'ff6.event.219'.npc![8]

map.npc[7]=||do
	stopTimer(0)
	eventFlagSet(700, false)
	dialog"ULTROS: Phew! Rats!"
	objSetSolid(49, false)
	objSetSolid(23, false)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 1)
		sleep(8/15)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objAction(objIndex, 45, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 5)
		objAction(objIndex, 31, false)
	end}
	for i=1,4 do
		playSound(13)
		objScript{objIndex=23, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objAction(objIndex, 45, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
	end
	sleep(1)
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(8/60)
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	setScreenLocked(true)
	playSound(186)
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 45, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
	end}
	sleep(1/4)
	fadeOut()
	waitForFade()
	setMap{mapIndex=233, zUpper=true, dir=2, pos={0x10, 0x13}, noFadeIn=true, useStartEvent=true, async=true}
	createObj(35)
	objSetVisible(35, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 8)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
	end}
	SetPartyForCharFlag()
	partySetChars(1, 255, 255, 255)
	objSetSolid(50, false)
	objSetSolid(51, false)
	fadeIn()
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	playSound(187)
	shakeScreen(243)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 45, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 5)
		objAction(objIndex, 45, false)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 8)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 8)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objAction(objIndex, 45, false)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	fadeOutSong(6)
	sleep(12/4)
	_0ac8e1()
	playSong(44)
	waitForSPC(3)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 21)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		sleep(6/15)
		objAction(objIndex, 45, false)
	end}
	sleep(1/2)
	dialog"IMPRESARIO: Disaster!\nIf the two heroes are flattened, the opera's over! Then who'll win the girl?!"
	sleep(8/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	playSong(0)
	playSong(44)
	waitForSPC(3)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(8/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	for i=1,8 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=33, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	createObj(36)
	objSetVisible(36, true)
	sortObjects()
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objAction(objIndex, 37, false)
	end}
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetVisible(objIndex, false)
	end}
	sleep(2)
	for i=1,3 do _0ac7fe() end
	sleep(10/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(8/15)
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 16, true)
	end}
	dialog"[LOCKE]: Neither Draco nor Ralse will save [CELES]!"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(1/15)
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
		objEnableAnimation(objIndex)
	end}
	dialog"[LOCKE]: I, [LOCKE], the world's premier adventurer, will save her!"
	playSound(208)
	sleep(1/2)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	sleep(1/2)
	dialog"IMPRESARIO: Aya…\nWhat awful acting!"
	objScript{objIndex=33, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(1/15)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"ULTROS: Silence! You are in the presence of octopus royalty! A lowborn thug like you could never defeat me!"
	playSound(208)
	sleep(3/4)
	objScript{objIndex=33, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
	end}
	dialog"IMPRESARIO: Hmm…\nMight as well make the most of this. MUSIC!!"
	playSong(34)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(5/4)
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
	end}
	eventBattle{eventBattleOptionsIndex=104, background=63}
	if not battleFlagGet(64) then
		_0abdba()
		return
	end
	--_0ac128
	objSetVisible(35, false)
	eventFlagSet(843, false)
	map231_start()
	fadeIn()
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	playSound(208)
	for i=1,12 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	fadeOutSong(64)
	dialog("Just a darn minute!", {hideBG=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	objSetVisible(35, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	playSong(16)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 80, 111}
		sleep(2/60)
	end
	objWaitFor(48)
	setMapLayer{layer=2, x=9, y=9, w=15, h=15, data={1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 2, 1, 1, 1, 1, 1, 1, 1, 1, 18, 1, 1, 1, 1, 1, 18, 1, 1, 1, 1, 1, 1, 1, 1, 34, 1, 1, 1, 1, 1, 34, 1, 1, 1, 1, 1, 1, 1, 1, 50, 5, 7, 7, 7, 8, 50, 1, 1, 1, 1, 1, 1, 1, 1, 6, 26, 26, 26, 26, 26, 6, 1, 1, 1, 1, 1, 1, 1, 1, 13, 26, 26, 26, 26, 26, 27, 1, 1, 1, 1, 1, 1, 1, 1, 43, 44, 44, 44, 44, 44, 45, 1, 1, 1, 1, 1, 1, 1, 1, 38, 42, 42, 42, 42, 42, 39, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1}, refresh=true}
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 80, 111}
		sleep(2/60)
	end
	dialog("What a performance!!", {hideBG=true})
	playSound(186)
	objSetSprite(6, 6)
	objSetPal(6, 0)
	charSetParty(6, 1)
	createObj(6)
	createObj(37)
	objSetVisible(37, true)
	sortObjects()
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 16, 17)
		objAction(objIndex, 9, false)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 6)
		objAction(objIndex, 9, true)
	end}
	playSound(181)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		sleep(6/15)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 17, true)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objEnableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 22, false)
	end}
	for i=1,6 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	createObj(38)
	objSetVisible(38, true)
	objSetVisible(16, false)
	sortObjects()
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	objSetSolid(37, false)
	objSetSolid(38, false)
	objScript{objIndex=37, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objSetVisible(6, true)
	objSetVisible(38, false)
	sortObjects()
	sleep(1/4)
	objScript{objIndex=37, cb=|objIndex|do
		repeat
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		until false
	end}
	dialog("IMPRESARIO: [SETZER]!\n[SETZER]: I'm a man of my word, music man!", {bottomOfScreen=true})
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(6/60)
	dialog("[CELES]: That's HIM…?!", {async=true,hideBG=true,bottomOfScreen=true})
	objScript{objIndex=37, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 25, false)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, true)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objEnableAnimation(objIndex)
	end}
	playSound(24)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(2/15)
		objMove(objIndex, 0, 2)
	end}
	waitForDialogWindow()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 1)
		repeat
			objJumpHigh(objIndex)
			objSetDir(objIndex, 2)
			sleep(7/15)
		until false
	end}
	sleep(1)
	dialog("IMPRESARIO: What a reversal!\nThinking she's [LOCKE]'s new queen, Maria is instead nabbed by [SETZER]![CLEAR]What fate lies in store for her? Stay tuned for Part 2!", {hideBG=true,bottomOfScreen=true})
	sleep(1)
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3}
		changeBackgroundPalette{func=4, color=7, intensity=3, 80, 111}
		sleep(3/60)
	end

	--_0ad402
	setMapLayer{layer=2, x=8, y=16, w=18, h=9, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 1, 1, 1, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 1, 1, 1, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 1, 1, 1, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 1, 1, 1, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 1, 1}, refresh=true}

	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 80, 111}
		sleep(6/60)
	end
	objWaitFor(48)
	sleep(16/4)
	fadeOutSong(128)
	fadeOut(2)
	waitForFade()
	PartySetSolid()
	eventFlagSet(460, false)
	charResetStats(9, 9)
	map8_npc0 ()
	setScreenLocked(false)
end

map.npc[8]=||do
	eventBattle{eventBattleOptionsIndex=25, background=63}
	if not battleFlagGet(64) then
		_0aba0b()
	else
		objSetVisible(24, false)
		eventFlagSet(844, false)
		fadeIn()
	end
end

map.npc[9]=||do
	eventBattle{eventBattleOptionsIndex=25, background=63}
	if not battleFlagGet(64) then
		_0aba0b()
	else
		objSetVisible(25, false)
		eventFlagSet(845, false)
		fadeIn()
	end
end

map.npc[10]=||do
	eventBattle{eventBattleOptionsIndex=25, background=63}
	if not battleFlagGet(64) then
		_0aba0b()
	else
		objSetVisible(26, false)
		eventFlagSet(846, false)
		fadeIn()
	end
end

map.npc[11]=||do
	eventBattle{eventBattleOptionsIndex=25, background=63}
	if not battleFlagGet(64) then
		_0aba0b()
	else
		objSetVisible(27, false)
		eventFlagSet(847, false)
		fadeIn()
	end
end

map.npc[12]=||do
	eventBattle{eventBattleOptionsIndex=25, background=63}
	if not battleFlagGet(64) then
		_0aba0b()
	else
		objSetVisible(28, false)
		eventFlagSet(848, false)
		fadeIn()
	end
end

map.start=||do
	spcInterrupt(0xff1081)
	_0ac8f6()
	eventFlagSet(458, true)
	objEnableCollisionEvent(24, true)
	objEnableCollisionEvent(25, true)
	objEnableCollisionEvent(26, true)
	objEnableCollisionEvent(27, true)
	objEnableCollisionEvent(28, true)
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 80, 111}
		sleep(6/60)
	end
	_0ad2ec()
	if eventFlagGet(438) then return end
	_0af0fa()
	_0af11f()

	--_0af12a
	objScript{objIndex=17, cb=assert(_0af0fc)}
	objScript{objIndex=18, cb=assert(_0af0fc)}
end

return map
