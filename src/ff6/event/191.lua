local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map191_ ----------------
-- Kohlingen: Inn

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local DogBark2 = commonEvents!.DogBark2
local CountParty = commonEvents!.CountParty
local ShadowJoined = commonEvents!.ShadowJoined

local kohlingenEvents = require 'ff6.event.kohlingen'
local PlaySongKidsRunThroughTheCity = kohlingenEvents!.PlaySongKidsRunThroughTheCity
local PlaySongDayAfter = kohlingenEvents!.PlaySongDayAfter

map.npc[1] = DogBark2

map.npc[5]=||do
	MoveToFaceUpAtNPC()
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[CELES]: [SETZER]!\n[SETZER]: You're alive!?"
	sleep(1/2)
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(6, 255, 255, 255)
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
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	dialog"[CELES]: Come along with us!\nWe're after Kefka![CLEAR][SETZER]: Phew…\nI don't know if I have it in me anymore.[CLEAR][CELES]: What are you saying?!\n[SETZER]: I'm just a gambler…[CLEAR]I just want to be left alone…\nThis world is too chaotic for me. What's worse, I've lost my wings…"
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objMove(objIndex, 0, 2)
	end}
	sleep(6/4)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[CELES]: But before the world collapsed, you fought with all your heart! You were absolutely fearless…[CLEAR][SETZER]: That was then…\nWe can never have that world back![CLEAR][CELES]: You want to live in this world as it is?\nNo?\nThen do something about it!"
	fadeOutSong(160)
	sleep(2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1/2)
	dialog"[SETZER]: Mwa ha!\nAll right…you win!\nI'm starting to feel lucky!!"
	playSong(16)
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[SETZER]: Thanks…\nI needed that.\nNow, let's go visit Daryl's Tomb."
	sleep(1/2)
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 5)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/4)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 5)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 36, false)
	end}
	sleep(1/2)
	dialog"[SETZER]: ……\nWe're gonna get us another one… [PAUSE]\nAirship, that is…!"
	sleep(1)
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	sleep(1)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	sleep(1/2)
	fadeOut(4)
	waitForFade()
	sleep(1/2)
	objWaitFor(48)
	setScreenLocked(false)
	PartySetSolid()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	objSetVisible(21, false)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	eventFlagSet(460, true)
	setMap{mapIndex=1, dir=0, pos={0x26, 0x30}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		objSetVisible(objIndex, false)
		airshipSetAlt(32256)
		unknown_c0(32)
		changeCameraDir(0)
		changeMoveDir(90)
		sleep(16/60)
		airshipMoveFwd(256)
		sleep(8/60)
		changeMoveDir(130)
		sleep(48/60)
		airshipMoveFwd(0)
		sleep(4/60)
		changeMoveDir(0)
		airshipMoveFwd(96)
		vehicleMove(64, 32)
		sleep(8/60)
		airshipMoveFwd(0)
		sleep(20/60)
		fadeOut()
		sleep(6/60)
		setMap{mapIndex=189, zUpper=true, dir=2, pos={0x10, 0x19}, noFadeIn=true, useStartEvent=true}
		playSong(52)
		eventFlagSet(460, false)
	end}
	CountParty()
	if not eventFlagGet(419) then
		createObj(9)
		charSetParty(9, 1)
		sortObjects()
	end
	objSetFullHPMP(9)
	objIncHP(9, math.huge)
	objIncMP(9, math.huge)
	objStatusAnd(9, 0x0000)
	eventFlagSet(761, true)	-- charAvail_setzer
	sleep(12/4)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn(8)
	waitForFade()
	sleep(1/2)
	eventFlagSet(1663, false)
	eventFlagSet(1718, false)
	eventFlagSet(202, true)
	setUserControl(true)
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x10, 0x18}, useStartEvent=true}
end

map.npc[3]=||do
	dialog"200 GP per night!\nNeed a rest?\n[PROMPT] Sure\n[PROMPT] Nope"
	return callForDialogResult(
		||do
			takeGP(200)
			if eventFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 6)
				objSetDir(objIndex, 2)
			end}
			InnNormal()
			setMap{mapIndex=191, zUpper=true, dir=2, pos={0x0b, 0x0d}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 13, 11)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
		end,
		assert(Return)
	)
end

map.npc[2]=||do
	if eventFlagGet(202) then
		dialog"I overheard your conversation…\nI, too, still have faith in this world!"
	elseif eventFlagGet(164) then
		dialog"Cough…\nThis world's already on the heap!"
	elseif eventFlagGet(398) then
		dialog"I never want to return to Zozo! Phew!"
	else
		dialog"Stay away from that guy.\nHe's an assasin!"
	end
end

map.npc[4]=||do
	if eventFlagGet(202) then
		dialog"Hope…\nWe must never give up hope!"
	elseif eventFlagGet(164) then
		dialog"Hope…"
	elseif eventFlagGet(398) then
		dialog"'Till a moment ago, an assasin sat over there!"
	else
		dialog"Some pretty bad sorts come in here. That guy's an assasin!"
	end
end

local map194_start = require 'ff6.event.194'!.start

map.start=||do
	if eventFlagGet(215) then
		PlaySongKidsRunThroughTheCity()
	elseif eventFlagGet(164) then
		PlaySongDayAfter()
	elseif eventFlagGet(398) then
		map194_start()
	elseif eventFlagGet(93) then
		map194_start()
	else
		playSong(7)
	end
end

-- called by _0c6feb (by map.npc[0])
local _0c704f=||do
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	objSetSolid(16, true)
	objSetSolid(17, true)
	createObj(3)
	charSetParty(3, 1)
	sortObjects()
	objSetFullHPMP(3)
	eventFlagSet(739, true)	-- charInit_shadow

	ShadowJoined()

	objStatusAnd(3, 0x0000)
	objStatusOr(3, 0x4000)
	objIncHP(3, math.huge)
	objIncMP(3, math.huge)
	updateParty()
	eventFlagSet(1617, false)
	eventFlagSet(398, true)
	eventFlagSet(460, false)
	setUserControl(true)
end

-- called by map.npc[0] only
local _0c6feb=||do
	CountParty()
	if eventFlagGet(419) then
		--_0c707b
		dialog"[SHADOW]: Leave me alone…"
	else
		sleep(1)
		dialog"[SHADOW]: Just need 'nough to feed my dog.\nSay, oh…3000 GP.[CLEAR]Buy [SHADOW]'s help?\n [PROMPT] Yes\n [PROMPT] No"
		return callForDialogResult(
			||do
				takeGP(3000)
				if eventFlagGet(446) then return NotEnoughGP() end
				objSetSolid(16, false)
				objSetSolid(17, false)
				if eventFlagGet(434) then
					--_0c7021
					objScript{objIndex=16, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 0, 1)
					end}
					objScript{objIndex=17, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 0, 2)
						objMove(objIndex, 3, 1)
					end}
				elseif eventFlagGet(432) then
					--_0c7031
					objScript{objIndex=16, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 2, 1)
					end}
					objScript{objIndex=17, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 3, 1)
					end}
				elseif eventFlagGet(435) then
					--_0c7040
					objScript{objIndex=16, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 1, 1)
					end}
					objScript{objIndex=17, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 2)
						objMove(objIndex, 0, 1)
					end}
				end
				return _0c704f()
			end,
			assert(Return)
		)
	end
end

map.npc[0]=||do
	if eventFlagGet(11) then
		--_0c6fe2
		dialog"[SHADOW]: We meet again…"
		sleep(1)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		return _0c6feb()
	end
	eventFlagSet(11, true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"I've forsaken the world.\nSome people call me."
	sleep(1/2)
	objSetVisible(17, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(18, false)
	objSetVisible(49, false)
	sortObjects()
	_0ad00f()
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog("He owes allegiance to no one, \nand will do anything for money.\nHe comes and goes like the wind…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	fadeOut()
	waitForFade()
	charResetStats(3, 3)
	createObj(3)
	objSetSprite(3, 3)
	objSetPal(3, 4)
	sortObjects()
	charSetName(3, 3)
	charNameChange(3)
	objSetVisible(18, true)
	objSetVisible(20, true)
	objSetVisible(19, true)
	objSetVisible(17, true)
	objSetVisible(49, true)
	sortObjects()
	fadeIn()
	waitForFade()
	_0ad015()
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog"People call me…\n[SHADOW]…"
	sleep(1/2)
	deleteObj(3)
	sortObjects()
	_0c6feb()
end

return map
