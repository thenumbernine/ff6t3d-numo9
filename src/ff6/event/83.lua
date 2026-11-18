local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map83_ ----------------
--- South Figaro: Basement

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceRightAtNPC = commonEvents!.MoveToFaceRightAtNPC
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

-- used by map.touch[2] & _0a889d (used by map.npc[3])
local _0a867c=||do
	objSetSprite(1, 1)
	objSetPal(1, 1)
	eventFlagSet(260, false)
	eventFlagSet(259, false)
	battleFlagSet(76, false)
	battleFlagSet(77, false)
end

-- used by map.npc[3]
local _0a889d=||do
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	if eventFlagGet(260) or eventFlagGet(259) then
		sleep(1/2)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
			sleep(2/15)
			objAction(objIndex, 22, false)
		end}
		_0a867c()
		sleep(1/2)
	end
	--_0a88b6
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, false)
	end}
	dialog("[LOCKE]: I'm with the Returners. Name's [LOCKE].[CLEAR][CELES]: Returners!!! I used to be General [CELES]…\nNow I'm just a common traitor…", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(8/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: Let's go!\n[CELES]: !? You'd take me along?"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
	end}
	dialog"[CELES]: Thanks, but no thanks. I can barely walk…"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objMove(objIndex, 2, 1)
		sleep(12/15)
		objAction(objIndex, 32, false)
	end}
	dialog"[CELES]: I'm grateful, but…\nEven if you got me out, you'd never be able to protect me. No, I think I'm better off here."
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(3/4)
	dialog"[LOCKE]: I'll protect you!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	for i=1,2 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[LOCKE]: Trust me! You'll be fine!"
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(12/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 20, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objAction(objIndex, 28, false)
		sleep(1/15)
		objAction(objIndex, 27, false)
	end}
	dialog"[LOCKE]: Let's go!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("[CELES]: Wait.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	dialog("[CELES]: This soldier has something important on him…", {bottomOfScreen=true})
	createObj(6)
	charSetParty(6, 1)
	eventFlagSet(742, true)	-- charInit_celes
	eventFlagSet(758, true)	-- charAvail_celes

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'TimeMage'
	gameState.unlockJob'RuneKnight'
	-- Celes needs Runic for the Tunnel Arm battle
	-- but she doesn't need it right?
	-- and you have time to learn it on your own ...
	--gameState.client.ents[7].skillsUnlocked[require 'skills'.Runic.index] = true

	objSetSolid(16, false)
	objSetSolid(1, false)
	eventFlagSet(791, false)
	eventFlagSet(29, true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(2/15)
		objMove(objIndex, 0, 2)
	end}
	objSetVisible(16, false)
	sortObjects()
	objSetSolid(1, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
end

-- only map83
local _0a880f=||do
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	playSound(51)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
end

-- only map83
local _0a880a=||do
	setScreenLocked(false)
	eventFlagSet(28, true)
	setUserControl(true)
end

-- only map83
local _0a87b0=||do
	fadeIn()
	waitForFade()
	setMapLayer{layer=1, x=35, y=12, w=1, h=2, data={6, 22}, refresh=true}
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 35, 12)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	if not eventFlagGet(259) then
		--_0a87e7
		objScript{objIndex=48, cb=|objIndex|do
			sleep(8/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 2)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			sleep(24/15)
			objSetSpeed(objIndex, 0)
			objDisableAnimation(objIndex)
			objMove(objIndex, 2, 1)
			sleep(6/15)
			objAction(objIndex, 9, false)
		end}
		sleep(1)
		objWaitFor(48)
		playSound(40)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 22, false)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 2)
			objAction(objIndex, 9, false)
			objEnableAnimation(objIndex)
			changeLayerPriority(0)
		end}
		return _0a880a()
	end
	objScript{objIndex=1, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 25, false)
		sleep(1/15)
		objAction(objIndex, 26, false)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(2)
	if eventFlagGet(259) then return _0a880a() end
end -- return

-- only map83
local _0a86a4=||do
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 23, false)
		sleep(16/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	dialog"[LOCKE]: I've seen her before…\nOf course! She's one of the Empire's generals!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	setScreenLocked(true)
	fadeOut(4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	waitForFade()
	objSetVisible(1, false)
	eventFlagSet(1022, true)
	objWaitFor(48)
	setMap{mapIndex=83, zUpper=true, dir=2, pos={0x39, 0x0c}, noFadeIn=true, async=true}
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	fadeIn()
	sleep(3/4)
	for i=1,3 do _0a880f() end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	dialog("GUARD: This's what happens to traitors!", {bottomOfScreen=true})
	objWaitFor(48)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	_0ad00f()
	objSetVisible(17, false)
	objSetVisible(18, false)
	sleep(6/4)
	dialog("Product of genetic engineering,\nbattle-hardened Magitek Knight, with a spirit as pure as snow…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	charSetName(6, 6)
	charResetStats(6, 6)
	objStatusAnd(6, 0x4008)
	objIncHP(6, math.huge)
	objSetSprite(6, 6)
	objSetPal(6, 0)
	charNameChange(6)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn()
	sleep(1)
	_0ad015()
	objSetVisible(17, true)
	objSetVisible(18, true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	dialog("GUARD: So, the mighty [CELES] has fallen!", {bottomOfScreen=true})
	for i=1,7 do
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1/4)
	dialog("[CELES]: How can you serve those cowards…\nGUARD: Hold your tongue!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	dialog("[CELES]: Isn't it true Kefka's going to poison the people of Doma, to the east?\nGUARD: Shuddap!", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	_0a880f()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(6/15)
		objAction(objIndex, 40, false)
	end}
	playSound(199)
	sleep(3/4)
	dialog("GUARD: I'd hate to be in your shoes tomorrow!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	dialog"Keep a close eye on her!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 25, false)
		sleep(1/15)
		objAction(objIndex, 26, false)
	end}
	dialog"Yes, Sir!\nI can go for days without sleep!"
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	eventFlagSet(791, true)
	setMap{mapIndex=83, zUpper=true, dir=2, pos={0x23, 0x0e}, noFadeIn=true}
	eventFlagSet(1022, false)
	objSetVisible(1, true)
	if not eventFlagGet(259) then
		--_0a87a7
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetPos(objIndex, 38, 11)
			changeLayerPriority(2)
			objAction(objIndex, 40, false)
		end}
		return _0a87b0()
	end
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 14)
		objSetDir(objIndex, 2)
	end}
	if eventFlagGet(259) then
		return _0a87b0()
	end
end


map.touch[3] = require 'ff6.event.81'.touch![0]
map.touch[4] = require 'ff6.event.75'.touch![0]

map.npc[1]=||do
	if eventFlagGet(496) then
		--_0a7f74
		dialog"SOLDIER: …more soup…'n…"
		return
	end
	dialog"Zzz…zzz…"
	if not eventFlagGet(29) or eventFlagGet(465) then return end
	MoveToFaceRightAtNPC()
	dialog"There's a clock key in his pocket…\n[PROMPT](Take it.)\n[PROMPT](Stealing is wrong.)"
	return callForDialogResult(
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 26, true)
			end}
			dialog"Took the Clock Key!"
			objSetSolid(49, false)
			objSetSolid(17, false)
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 2)
				objAction(objIndex, 14, false)
				objJump(objIndex)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objAction(objIndex, 31, false)
				objMove(objIndex, 3, 2)
				objEnableAnimation(objIndex)
				sleep(16/15)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog"SOLDIER: …'n some bread, too…\n[PAUSE]Mumble [PAUSE] Mumble."
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
				sleep(8/15)
				objAction(objIndex, 34, false)
				sleep(5/15)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 1, 1)
				objEnableAnimation(objIndex)
			end}
			map.start()
			objSetSolid(49, true)
			objSetSolid(17, true)
			eventFlagSet(465, true)
			eventFlagSet(496, true)
		end,
		assert(Return)
	)
end

map.touch[2]=||do
	if not eventFlagGet(29) or eventFlagGet(30) then
		--_0a8661
		if eventFlagGet(437) then return end
		if not eventFlagGet(260) and not eventFlagGet(259) then return end
		dialog"[PROMPT](Change clothes?)\n[PROMPT](These are fine.)"
		eventFlagSet(437, true)
		return callForDialogResult(assert(_0a867c), assert(Return))
	end
	SetPartyForCharFlag()
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	dialog"[CELES]: This passage leads out."
	objSetSolid(1, false)
	objSetSolid(6, false)
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	objSetSolid(1, true)
	objSetSolid(6, true)
end

map.touch[1]=||do
	if not eventFlagGet(261) or eventFlagGet(28) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	_0a86a4()
end

map.touch[0]=||do
	if not eventFlagGet(261) or eventFlagGet(28) then return end
	_0a86a4()
end

map.npc[3]=||do
	dialog"[PROMPT] (Remove her chains?)\n[PROMPT] (Wait a few minutes.)"
	return callForDialogResult(
		||do
			MoveToFaceUpAtNPC()
			createObj(16)
			sortObjects()
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetPos(objIndex, 0, 0)
			end}
			objSetVisible(16, true)
			sortObjects()
			for i=1,3 do
			objScript{objIndex=1, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objAction(objIndex, 27, false)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
			end}
			end--for
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetPos(objIndex, 57, 6)
			end}
			objScript{objIndex=19, block=true, cb=|objIndex|do
				objSetPos(objIndex, 0, 0)
			end}
			objScript{objIndex=1, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			playSound(199)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 40, false)
				sleep(10/15)
				objAction(objIndex, 9, true)
			end}
			sleep(6/4)
			if not eventFlagGet(259) then
				--_0a888a
				if not eventFlagGet(260) then
					--_0a889a
					dialog"[CELES]: And you are."
					return _0a889d()
				end
				dialog"[CELES]: What do you hope to peddle down here?\n[LOCKE]: Oops! Forgot I was wearing these clothes."
				if not eventFlagGet(295) then return _0a889d() end
				return
			end
			dialog"[CELES]: You're awfully short for a soldier.\n[LOCKE]: Oh, I forgot I was wearing a uniform!"
			if not eventFlagGet(295) then return _0a889d() end
		end,
		assert(Return)
	)
end

map.start=||do
	if eventFlagGet(438) then return end
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			repeat
				sleep(10/15)
				objAction(objIndex, 34, false)
				sleep(1/15)
				objSetDir(objIndex, 3)
			until math.random() < .5
			sleep(8/15)
		until false
	end}
end

return map
