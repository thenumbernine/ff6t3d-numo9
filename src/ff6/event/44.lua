local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map44_ ----------------
-- Narshe: Moogle Cave (WoR)

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local CountParty = commonEvents!.CountParty

map.npc[0]=||do
	MoveToFaceUpAtNPC()
	eventFlagSet(460, true)
	playSong(49)
	if not eventFlagGet(671) then
		--_0c3a4c
		charResetStats(10, 10)
		createObj(10)
		objSetSprite(10, 10)
		objSetPal(10, 5)
		eventFlagSet(762, true)	-- charAvail_mog
		eventFlagSet(746, true)	-- charInit_mog
		sortObjects()
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		sleep(1)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"Kupo!!!\nDon't scare me like that!"
		sleep(1/2)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		sleep(1)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		dialog"Can you talk?!"
		sleep(1/2)
		for i=1,12 do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 29, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 30, false)
			end}
		end
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objSetVisible(49, false)
		_0ad00f()
		setScreenLocked(true)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 4)
		end}
		sleep(1)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 4)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		shakeScreen(243)
		sleep(1/2)
		dialog("Human-loving, fast-talking,\nstreet-smart, SLAM-dancing…\nMoogle…", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		sleep(1)
		fadeOut()
		waitForFade()
		setScreenLocked(false)
		charSetName(10, 10)
		charNameChange(10)
		objSetVisible(49, true)
		sortObjects()
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		fadeIn()
		waitForFade()
		_0ad015()
		sleep(1/2)
		dialog"That old psycho, Ramuh, came to me in a dream and told me to be expectin' you![CLEAR]And now… [PAUSE] I'm… [PAUSE]\ngonna join your party!"
		sleep(1)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
		end}
		sleep(1/2)
		dialog"MOG: Say, we could use some sasquatch muscle!!\nBesides, he'd be helpless here without me![CLEAR]He's somewhere in the mines. Once we find him, I'll order him to join us!"
		deleteObj(10)
		sortObjects()
		CountParty()
		if not eventFlagGet(419) then
			createObj(10)
			charSetParty(10, 1)
			sortObjects()
		end
		--_0c3ade
		objIncHP(10, math.huge)
		objIncMP(10, math.huge)
		objStatusAnd(10, 0x0000)
		fadeOut()
		waitForFade()
		objSetVisible(16, false)
		sortObjects()
		eventFlagSet(1677, false)
		sleep(1/2)
		fadeIn()
		waitForFade()
		eventFlagSet(460, false)
		playSong(79)
		setUserControl(true)
	else
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		sleep(1)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		dialog"MOG: Kupoppo! You're alive!\nI thought you were all feeding the worms, kupo!\nKupohoho! Let's go!"
		sleep(1/2)
		playSound(220)
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMoveDiag(objIndex, 2)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objJump(objIndex)
			objMoveDiag(objIndex, 1)
		end}
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objJump(objIndex)
			objMoveDiag(objIndex, 0)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objJump(objIndex)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
		sleep(1)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 26, false)
		end}
		sleep(12/60)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 22, false)
		end}
		sleep(12/60)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		sleep(1/2)
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objAction(objIndex, 29, false)
			objJump(objIndex)
			sleep(8/15)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 20, false)
		end}
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
		end}
		sleep(1/2)
		dialog"MOG: Say, we could use some sasquatch muscle!!\nBesides, he'd be helpless here without me![CLEAR]He's somewhere in the mines. Once we find him, I'll order him to join us!"
		sleep(1/2)
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objAction(objIndex, 29, false)
			objJump(objIndex)
			sleep(8/15)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objJump(objIndex)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		playSound(220)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
		end}
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objAction(objIndex, 23, false)
		end}
		sleep(1)
		fadeOut(8)
		waitForFade()
		CountParty()
		if not eventFlagGet(419) then
			createObj(10)
			charSetParty(10, 1)
			sortObjects()
		end
		objSetFullHPMP(10)
		objIncHP(10, math.huge)
		objIncMP(10, math.huge)
		objStatusAnd(10, 0x0000)
		eventFlagSet(762, true)	-- charAvail_mog
		objSetVisible(16, false)
		sortObjects()
		eventFlagSet(1677, false)
		sleep(1)
		fadeIn()
		waitForFade()
		eventFlagSet(460, false)
		setUserControl(true)
	end
end

return map
