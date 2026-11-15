local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map305_ ----------------
-- Tzen: Exterior (WoR)

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local GameOver = commonEvents!.GameOver
local _0ad00f = commonEvents!._0ad00f
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty

-- only called by map305
local _0c55bb=||do
	setMapLayer{layer=1, x=5, y=4, w=8, h=8, data={56, 56, 56, 233, 237, 237, 237, 237, 121, 80, 80, 114, 80, 189, 237, 80, 237, 113, 237, 7, 237, 237, 237, 189, 189, 237, 7, 7, 237, 238, 221, 18, 189, 0, 80, 237, 80, 38, 221, 103, 254, 36, 189, 221, 189, 237, 71, 53, 233, 189, 254, 145, 222, 221, 87, 7, 233, 221, 53, 237, 238, 54, 254, 62}}
	setMapLayer{layer=1, x=14, y=9, w=2, h=1, data={193, 62}}
	setMapLayer{layer=2, x=5, y=2, w=8, h=10, data={226, 0, 0, 0, 0, 0, 0, 0, 242, 0, 0, 0, 0, 0, 0, 0, 213, 254, 202, 202, 0, 0, 0, 0, 0, 43, 220, 205, 0, 0, 0, 0, 0, 205, 80, 133, 0, 0, 0, 0, 0, 80, 144, 116, 0, 130, 0, 53, 0, 191, 189, 208, 208, 147, 81, 37, 0, 189, 0, 0, 208, 0, 190, 81, 0, 208, 208, 208, 0, 130, 148, 190, 0, 208, 208, 208, 0, 0, 239, 147}}
	refreshMapLayerChanges()
end

-- only called by map305
local _0c565e=||do
	setMapLayer{layer=1, x=13, y=2, w=7, h=8, data={30, 201, 233, 218, 233, 233, 203, 93, 217, 219, 208, 217, 233, 203, 237, 208, 208, 208, 208, 217, 203, 237, 237, 233, 233, 211, 211, 237, 221, 233, 233, 233, 233, 233, 237, 89, 233, 233, 237, 233, 221, 237, 143, 189, 221, 254, 237, 54, 7, 109, 193, 62, 8, 195, 62, 62}}
	setMapLayer{layer=2, x=13, y=2, w=7, h=8, data={208, 208, 0, 208, 0, 0, 147, 208, 208, 208, 0, 208, 0, 147, 0, 0, 0, 0, 0, 208, 208, 208, 0, 100, 117, 254, 202, 208, 45, 100, 32, 116, 33, 220, 208, 53, 220, 189, 0, 190, 0, 81, 208, 98, 0, 0, 0, 0, 190, 208, 125, 234, 208, 208, 208, 208}}
	refreshMapLayerChanges()
end

-- only called by map305
local _0c5980=||do
	if eventFlagGet(650) then return end
	stopTimer(0)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[SABIN]: Wait!"
	objSetSolid(49, false)
	objSetSolid(18, false)
	objSetSolid(17, false)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 9, false)
		sleep(2/15)
	end}
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 3, 1)
		sleep(10/15)
	end}
	_0c55bb()
	playSound(165)
	shakeScreen(247)
	flashScreenColor(224)
	sleep(2)
	_0c565e()
	playSound(165)
	flashScreenColor(224)
	sleep(2)
	shakeScreen(243)
	sleep(1/2)
	spcInterrupt(0x0000f2)
	shakeScreen(240)
	fadeOutSong(160)
	sleep(2)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 6)
		sleep(8/15)
	end}
	setScreenLocked(false)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(422) then
		--_0c5a27
		dialog"[SABIN]!\nYou're alive!"
	else
		dialog"[CELES]: [SABIN]!\nYou're alive!"
		if eventFlagGet(559) then return end
	end

	--_0c5a2a
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	for i=1,10 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[SABIN]: But of course!\nYou think a minor thing like the end of the world was gonna do me in?"
	playSong(10)
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(1)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(422) then
		sleep(1/2)
		dialog"We thought everyone was gone…\nWe'd given up all hope…[CLEAR]But… [PAUSE]fortunately, I was wrong! Now I know they're all alive! We need to find everyone! Then…"
	else
		sleep(1/2)
		dialog"[CELES]: I thought everyone was gone.\nI had given up all hope.[CLEAR]But… [PAUSE]fortunately, I was wrong! Now I know they're all alive! We need to find everyone! Then…"
		if eventFlagGet(559) then return end
	end

	--_0c5a6b
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[SABIN]: I know, I know…\nWe smash Kefka, and deliver peace unto the world…"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(6/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(2)
	eventFlagSet(650, true)
	fadeOutSong(160)
	fadeOut(4)
	waitForFade()
	sleep(2)
	eventFlagSet(1640, true)
	eventFlagSet(1644, false)
	eventFlagSet(1642, false)
	eventFlagSet(460, false)
	eventFlagSet(700, false)
	CountParty()
	if not eventFlagGet(419) then
		createObj(5)
		charSetParty(5, 1)
		sortObjects()
	end
	--_0c5aad
	objSetFullHPMP(5)
	objIncHP(5, math.huge)
	objIncMP(5, math.huge)
	objStatusAnd(5, 0x0000)
	eventFlagSet(757, true)
	setMap{mapIndex=305, dir=2, pos={0x0f, 0x0e}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	fadeIn(4)
	waitForFade()
	objSetSolid(49, true)
	setUserControl(true)
end

timerAddrs[0x0c592e]=||do
	eventFlagSet(1642, false)
	setMap{mapIndex=305, dir=0, pos={0x0f, 0x09}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	sortObjects()
	fadeIn(4)
	waitForFade()
	sleep(1)
	dialog("[SABIN]: I…I…\nI'm losing my grip…\nKeep up the fight, brother!", {async=true,hideBG=true})
	sleep(1)
	_0ad00f()
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	waitForDialogWindow()
	eventFlagSet(460, false)
	eventFlagSet(700, false)
	fadeOut(4)
	waitForFade()
	GameOver()
end

map.start=||do
	if not eventFlagGet(650) then
		--_0c56ef
		setMapLayer{layer=1, x=5, y=5, w=7, h=7, data={189, 80, 80, 114, 80, 130, 53, 189, 113, 68, 69, 70, 38, 71, 254, 189, 84, 85, 86, 221, 87, 36, 254, 80, 222, 80, 38, 35, 52, 36, 113, 7, 189, 237, 118, 233, 36, 144, 145, 222, 221, 24, 233, 52, 53, 189, 254, 54, 8}}
		setMapLayer{layer=1, x=11, y=4, w=9, h=5, data={233, 233, 0, 233, 233, 80, 233, 233, 237, 53, 80, 53, 7, 221, 113, 238, 7, 237, 71, 189, 37, 7, 189, 7, 34, 7, 222, 87, 18, 89, 189, 237, 5, 222, 38, 54, 35, 37, 143, 238, 221, 21, 237, 54, 195}}
		setMapLayer{layer=2, x=5, y=2, w=7, h=8, data={100, 100, 100, 117, 100, 100, 202, 66, 66, 32, 133, 33, 43, 66, 220, 206, 191, 116, 65, 33, 49, 0, 144, 96, 0, 190, 207, 0, 0, 189, 37, 87, 37, 190, 37, 0, 208, 37, 1, 37, 130, 97, 0, 208, 208, 208, 208, 147, 239, 0, 0, 0, 83, 208, 0, 84}}
		setMapLayer{layer=2, x=12, y=2, w=8, h=4, data={254, 100, 100, 100, 117, 254, 202, 147, 27, 66, 27, 32, 116, 33, 220, 147, 220, 206, 32, 189, 0, 97, 33, 147, 0, 208, 98, 0, 0, 0, 190, 208}}
	else
		_0c55bb()
		_0c565e()
		if eventFlagGet(559) then return end
	end
	--_0c57b9
	setMapLayer{layer=1, x=16, y=17, w=3, h=5, data={62, 195, 195, 195, 24, 24, 189, 237, 237, 189, 189, 53, 254, 221, 36}}
	setMapLayer{layer=2, x=16, y=17, w=3, h=3, data={100, 254, 202, 205, 205, 206, 0, 0, 80}}
	refreshMapLayerChanges()
	if eventFlagGet(650) then
		if eventFlagGet(438) then return end
		objScript{objIndex=16, cb=|objIndex|do
			repeat
				objMove(objIndex, 3, 1)
				sleep(2/15)
				objMove(objIndex, 1, 1)
				sleep(2/15)
				objMove(objIndex, 3, 1)
				sleep(2/15)
				objMove(objIndex, 1, 1)
				sleep(2/15)
				objMove(objIndex, 3, 2)
				sleep(2/15)
				objMove(objIndex, 1, 2)
				sleep(2/15)
			until false
		end}
		objScript{objIndex=30, cb=|objIndex|do
			repeat
				sleep(20/15)
				objAction(objIndex, 45, false)
				sleep(8/15)
				objSetDir(objIndex, 2)
			until false
		end}
		objScript{objIndex=29, cb=|objIndex|do
			repeat
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 1, 5)
				objSetDir(objIndex, 2)
				sleep(12/15)
				objMove(objIndex, 3, 5)
				objSetDir(objIndex, 2)
				sleep(12/15)
			until false
		end}
		objScript{objIndex=25, cb=|objIndex|do
			repeat
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
				sleep(4/15)
				objAction(objIndex, 44, false)
				sleep(8/15)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 2)
				sleep(8/15)
				objMove(objIndex, 3, 1)
			until false
		end}
	end
	--_0c5829
	if eventFlagGet(650) then return end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	if not eventFlagGet(637) or eventFlagGet(650) then return end
	shakeScreen(246)
end

map.touch[2]=map.touch[3]:=||do
	if eventFlagGet(637) then return end
	playSong(0)
	for i=1,3 do
		flashScreenColor(224)
		playSound(183)
		shakeScreen(243)
		sleep(1/4)
		objScript{objIndex=21, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=27, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		flashScreenColor(224)
		shakeScreen(243)
		sleep(1/4)
		flashScreenColor(224)
		shakeScreen(243)
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	shakeScreen(246)
	sleep(1/2)
	playSong(50)
	objSetSolid(21, false)
	objSetSolid(23, false)
	objSetSolid(25, false)
	objSetSolid(27, false)
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 6)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 8)
		sleep(1/15)
	end}
	objSetVisible(19, false)
	objSetVisible(21, false)
	objSetVisible(23, false)
	objSetVisible(25, false)
	objSetVisible(27, false)
	objSetVisible(28, false)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	createObj(18)
	createObj(20)
	createObj(22)
	createObj(24)
	createObj(26)
	objSetVisible(18, true)
	objSetVisible(20, true)
	objSetVisible(22, true)
	objSetVisible(24, true)
	objSetVisible(26, true)
	sortObjects()
	eventFlagSet(460, true)
	eventFlagSet(700, true)
	eventFlagSet(637, true)
	eventFlagSet(1640, false)
	eventFlagSet(1642, true)
	eventFlagSet(1645, true)
	eventFlagSet(1639, false)
	setUserControl(true)
end

map.touch[0]=map.touch[1]:=||do
	if not eventFlagGet(637) or eventFlagGet(650) then return end
	createObj(32)
	objSetVisible(32, true)
	sortObjects()
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"Come on!!\nPlease help!"
	sleep(1/2)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
	end}
	objSetVisible(32, false)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	setUserControl(true)
end

map.touch[4]=||do
	if eventFlagGet(651) then return _0c5980() end
	if eventFlagGet(652) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(422) then
		--_0c591c
		dialog"“[SABIN]!!”[CLEAR][SABIN]: Hey! You're alive!!!\nGet in there, quick!"
	else
		dialog"[CELES]: [SABIN]![CLEAR][SABIN]: Hey! [CELES]!\n[CELES]: Let's head in!\n[SABIN]: Wait!!"
		if eventFlagGet(559) then return end
	end

	--_0c591f
	sleep(1/2)
	dialog"[SABIN]: If I move.\nThe whole house'll collapse. First… [PAUSE]save the child that's in there…[CLEAR]I can't hold this up forever, so…\nGet out on the hum…urgh…"
	sleep(1/2)
	startTimer{duration=21600, timerIndex=0, showInMenu=true, endsBattle=true, showInMap=true, cb=0x0c592e}
	eventFlagSet(652, true)
	setUserControl(true)
end

map.npc[1]=||do
	if eventFlagGet(651) then return _0c5980() end
	dialog"[SABIN]: If I move.\nThe whole house'll collapse. First… [PAUSE]save the child that's in there…[CLEAR]I can't hold this up forever, so…\nGet out on the hum…urgh…"
end

map.npc[2]=||do
	dialog"My child's inside!\nDo something!"
end

map.npc[4]=||do
	dialog"Must have irritated Kefka…"
end

map.npc[6]=||do
	dialog"There are monsters inside! They keep petrifying everyone who goes in to help. You using suitable Relics?"
end

map.npc[8]=||do
	dialog"We resisted Kefka, so he unleashed his Light of Judgment on us!"
end

map.npc[10]=||do
	dialog"Hurry, or the house'll collapse!"
end

map.npc[3]=||do
	dialog"Thanks for saving the child!"
end

map.npc[5]=||do
	dialog"Anyone who opposes Kefka is doomed. He uses his “Light of Judgment” from high atop his tower to burn whole towns."
end

map.npc[7]=||do
	dialog"I was on lookout duty for Kefka…\nBut I lost my nerve."
end

map.npc[9]=||do
	dialog"I saw it! Kefka used a light beam to burn the village of Mobliz, to the east.[CLEAR]Most of the adults there perished trying to save their children…"
end

map.npc[11]=||do
	dialog"The “Serpent Trench” used to be deep under water.\nNow it's above sea level.[CLEAR]Some “Cult of Kefka” members have built a tower there."
end

map.npc[12]=||do
	dialog"Many monsters nowadays attack with “Zombie”, “Petrify” and the like. Have you equipped suitable Relics?"
end

map.npc[13]=||do
	dialog"To the east you'll find the “Serpent Trench.” Further east you'll find the village of Mobliz.[CLEAR]Boy, the Light of Judgment really fried that town…"
end

map.npc[14]=||do
	dialog"Head north on the Serpent Trench and you'll reach Nikeah. Ships still sail from there."
end

map.npc[15]=||do
	dialog"Heeeeee.\nI've never been more frightened!"
end

-- also map306_npc6
map.npc[0]=||do
	if eventFlagGet(636) then
		--_0c5e27
		dialog"Got any juicy gossip?!"
	elseif eventFlagGet(164) then
		--_0c5df4
		dialog"The world's going to heck in a hand basket…just look at this weird stone![CLEAR]If you want it, just give me 10 GP.\n[PROMPT] Yes\n[PROMPT] No"
		return callForDialogResult(
			||do
				takeGP(10)
				if eventFlagGet(446) then return NotEnoughGP() end
				giveEsper(75)
				eventFlagSet(636, true)
				playSound(141)
				dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Sraphim.”[END]Th"
				setUserControl(true)
			end,
			assert(Return)
		)
	else
		dialog"Oh, NO! [PAUSE]\nWhew…don't SCARE people like that! I thought you were a trooper![CLEAR]A while ago someone broke into the Magitek Research Facility, and raised a ruckus! I took the opportunity to grab this.[CLEAR]For 3000 GP this glowing stone's yours.\n[PROMPT] Yes\n[PROMPT] No"
		return callForDialogResult(
			||do
				takeGP(3000)
				if eventFlagGet(446) then return NotEnoughGP() end
				giveEsper(75)
				eventFlagSet(636, true)
				playSound(141)
				dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Sraphim.”[END]Th"
				setUserControl(true)
			end,
			assert(Return)
		)
	end
end

return map
