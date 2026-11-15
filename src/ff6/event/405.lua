local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map405_ ----------------
-- Ebot's Rock: Other Caves

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

local SetNightPal = require 'ff6.event.thamasa'!.SetNightPal
local _0b6ef9 = require 'ff6.event.ebots-rock'!._0b6ef9

map.touch[4] = commonEvents!.SavePoint

-- called by map405 only
local _0b711b=||do
	dialog("You must have more than one of those!", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end

-- called by map405 only
local _0b7127=||do
	dialog("Munch [PAUSE]munch [PAUSE]munch [PAUSE]\nMuurp…that was great. [PAUSE]\nBring me some more!!", {bottomOfScreen=true})

	--_0b7137
	if eventFlagGet(411) then
		dialog("I'm not happy unless I have plenty to eat!", {bottomOfScreen=true})
	end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		objEnableAnimation(objIndex)
	end}
end

local _0b70a4=||do
	setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={19}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={18}, refresh=true}
	playSound(166)
	sleep(8/60)
	setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={19}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={18}, refresh=true}
	playSound(166)
end

local _0b7410=||do
	fadeIn(4)
	waitForFade()
end

map.touch[6]=||do
	showLamp(0)
	fadeOut()
	sleep(24/60)
	waitForFade()
	setMap{mapIndex=1, dir=2, pos={0xf9, 0xe0}, async=true}
	endScript()
end

map.touch[1]=||do
	setMapLayer{layer=1, x=8, y=9, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()	-- ebots-rock
end

map.touch[2]=||do
	setMapLayer{layer=1, x=7, y=15, w=1, h=1, data={122}, refresh=true}
	if not eventFlagGet(385) then
		--_0b6ee4
		playSound(133)
		showLamp(0)
		fadeOut()
		sleep(24/60)
		waitForFade()
		eventFlagSet(385, true)
		setMap{mapIndex=405, dir=2, pos={0x17, 0x14}, noFadeIn=true, async=true}
		showLamp(20)
		fadeIn()
		waitForFade()
	else
		_0b6ef9()	-- ebots-rock
	end
end

map.touch[3]=||do
	setMapLayer{layer=1, x=23, y=22, w=1, h=1, data={122}, refresh=true}
	stopTimer(0)
	_0b6ef9()	-- ebots-rock
end

map.touch[0]=map.npc[0]:=||do
	if eventFlagGet(505) then return end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	_0b70a4()
	if not eventFlagGet(411) then
		eventFlagSet(411, true)
		dialog("TREASURE: I'm hungry![CLEAR]Hungry hungry hungry\nhungry hungry hungry\nhungry hungry hungry\nhungry hungry hungry!![CLEAR]Feed me! [PAUSE]\nOtherwise, I won't let you by!", {bottomOfScreen=true})
	end
	dialog("I like to eat “Coral”!\nHave any?[CLEAR]Hand over some “Coral”?\n[PROMPT](Sure.)\n[PROMPT](I don't think so.)", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			eventVarCmp(eventVars[7], 0)
			charSwitch{
				{2, assert(_0b711b)},
				{0, assert(_0b711b)},
				{1, ||do
					eventVarCmp(eventVars[7], 21)
					charSwitch{
						{2, assert(_0b7127)},
						{0, assert(_0b7127)},
						{1, ||do
							setCharSwitchFlags(0xde)
							if not eventFlagGet(412) and not eventFlagGet(423) then
								return _0b7127()
							end
							--_0b714f
							_0b70a4()
							dialog("Munch [PAUSE]munch [PAUSE]munch [PAUSE]\nG'nnnaa! What a feast!\nI'm stuffed. Completely full!", {bottomOfScreen=true})
							playSound(166)
							setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={19}, refresh=true}
							sleep(15/4)
							setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={18}, refresh=true}
							dialog("TREASURE: Bluuurp! Whew!", {bottomOfScreen=true})
							sleep(1)
							for i=1,3 do
								objScript{objIndex=49, block=true, cb=|objIndex|do
									objAction(objIndex, 23, false)
									sleep(1/15)
									objSetDir(objIndex, 0)
									sleep(1/15)
								end}
							end
							sleep(1)
							setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={19}, refresh=true}
							dialog("TREASURE: Oh, yeah,\nyou wanna pass through here, right?", {bottomOfScreen=true})
							eventFlagSet(1527, true)
							changeMapPalette(15, 17)
							createObj(17)
							sortObjects()
							objSetVisible(17, true)
							objSetVisible(16, false)
							deleteObj(16)
							sortObjects()
							eventFlagSet(1373, false)
							setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={13}, refresh=true}
							sleep(1)
							playSound(106)
							objScript{objIndex=17, block=true, cb=|objIndex|do
								objSetSpeed(objIndex, 2)
								objJump(objIndex)
								objMove(objIndex, 0, 1)
							end}
							dialog("TREASURE: Eh!!\nWhat the…!", {bottomOfScreen=true})
							for i=1,3 do
								playSound(106)
								objScript{objIndex=17, block=true, cb=|objIndex|do
									objSetSpeed(objIndex, 2)
									objJump(objIndex)
									objMove(objIndex, 0, 1)
								end}
							end
							playSound(4)
							objSetVisible(17, false)
							deleteObj(17)
							sortObjects()
							eventFlagSet(1373, true)
							eventFlagSet(1527, false)
							eventFlagSet(505, true)
						end},
					}
					eventVars[7] = 0
				end},
			}
		end,
		||do
			dialog("Skinflint!\nGit outta here!", {bottomOfScreen=true})
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 11, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 0)
				objEnableAnimation(objIndex)
			end}
		end
	)
end

map.touch[5]=||do
	if eventFlagGet(508) or eventFlagGet(412) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("[STRAGO]: That's Hidon!", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	eventFlagSet(508, true)
end

map.npc[3]=||do
	eventBattle{eventBattleOptionsIndex=94, background=63}
	PostBattle()
	eventFlagSet(1374, false)
	objSetVisible(19, false)
	deleteObj(19)
	sortObjects()
	if eventFlagGet(412) then return _0b7410() end
	eventFlagSet(412, true)
	objSetVisible(49, false)
	eventFlagSet(1375, true)
	createObj(20)
	sortObjects()
	objSetVisible(20, true)
	_0b7410()
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 22, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		until false
	end}
	dialog("[STRAGO]: I did it!\nI…I…\n[PAUSE]I actually beat Hidon!", {bottomOfScreen=true})
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
	end}
	for i=1,4 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	dialog("[STRAGO]: I have to tell Gungho he is avenged!", {bottomOfScreen=true})
	setScreenLocked(true)
	objSetSolid(49, false)
	objSetSolid(20, false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
	end}
	fadeOut(4)
	waitForFade()
	fadeOutSong(10)
	eventFlagSet(460, true)
	showLamp(0)
	sleep(26/60)
	objWaitFor(49)
	objWaitFor(20)
	waitForSPC(3)
	objSetSolid(49, true)
	objSetSolid(20, true)
	setScreenLocked(false)
	setMap{mapIndex=1, dir=0, pos={0xfb, 0xe7}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		airshipSetPos(250, 231)
	end}
	setMap{mapIndex=349, setParentMap=true, zUpper=true, dir=0, pos={0x3f, 0x0c}, noFadeIn=true}
	eventFlagSet(460, false)
	playSong(42)
	sleep(6/4)
	fadeIn()
	eventFlagSet(460, true)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 7)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		repeat
			objAction(objIndex, 15, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
		until false
	end}
	dialog"[STRAGO]: Gungho…!"
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	dialog("[STRAGO]: Gungho…!", {async=true})
	for i=1,4 do
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 13, false)
		end}
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 12, false)
		end}
	end
	waitForDialogWindow()
	sleep(3/4)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		repeat
			objAction(objIndex, 23, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
		until false
	end}
	dialog"GUNGHO: What's all the hullabaloo?![CLEAR][STRAGO]: Listen to me!\nI DEFEATED Hidon!"
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(2/15)
		until false
	end}
	dialog"GUNGHO: You WHAT?!\nYou b…beat Hidon?!\n[PAUSE]You're lying! LYING!"
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
	end}
	dialog"[RELM]: No, he's not!\nHe really defeated Hidon."
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(5/4)
	dialog("[STRAGO]: Ho, ho, ho!\nIf I didn't know better, I'd say that Hidon wasn't my only enemy!", {async=true})
	for i=1,8 do
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=32, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	waitForDialogWindow()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"GUNGHO: I don't believe this.\nThis has to be a joke!\n[STRAGO]: Ho, ho, ho!![CLEAR][STRAGO]: …by the way, how are your wounds healing, Gungho?"
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objEnableAnimation(objIndex)
	end}
	sleep(2)
	dialog"GUNGHO: Eh?\n[PAUSE]Oh, they're fine…"
	sleep(3/4)
	fadeOut(4)
	waitForFade()
	setMap{mapIndex=343, dir=0, pos={0x1e, 0x0d}, noFadeIn=true, async=true}
	SetNightPal()	-- thamasa
	fadeIn(4)
	waitForFade()
	sleep(3/4)
	dialog("\n\n[TAB 8]That evening……[END]", {hideBG=true})
	sleep(3/4)
	fadeOut(4)
	waitForFade()
	setMap{mapIndex=349, dir=0, pos={0x2c, 0x16}, noFadeIn=true, async=true}
	objScript{objIndex=35, cb=|objIndex|do
		repeat
			objAction(objIndex, 15, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
		until false
	end}
	fadeIn(4)
	waitForFade()
	sleep(1)
	dialog("[STRAGO]: There I was, in a cave that seemed endless. Then, before I knew it, Hidon appeared!", {bottomOfScreen=true})
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(3/15)
		until false
	end}
	dialog("[STRAGO]: I stared Hidon straight in the eye, lifted my staff, and let him have it![CLEAR]\n   G'Pow!![CLEAR]\n   Thwack!![CLEAR]\n   Crash!!", {bottomOfScreen=true})
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objMove(objIndex, 1, 2)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 1, 2)
		until false
	end}
	dialog("[STRAGO]: I wanted to show my enemy the true meaning of the word, “hero”!", {bottomOfScreen=true})
	objScript{objIndex=35, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("[STRAGO]: And then…… [SLEEP 8][KEYPRESS][END]", {async=true,bottomOfScreen=true})
	sleep(3/4)
	fadeOut(4)
	waitForFade()
	waitForDialogWindow()
	eventFlagSet(1376, true)
	eventFlagSet(1369, false)
	sleep(5/4)
	setMap{mapIndex=340, dir=0, pos={0x1a, 0x11}, noFadeIn=true, async=true}
	SetNightPal()	-- thamasa
	setMapLayer{layer=1, x=29, y=12, w=1, h=2, data={4, 20}, refresh=true}
	playSound(44)
	fadeIn(4)
	waitForFade()
	sleep(1/2)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	dialog"[RELM]: What happened to Grandpa?[CLEAR]GUNGHO: Huh?\nFinally! He nodded off."
	dialog("GUNGHO: However… [PAUSE]\nLet's let him be!\nHe's nice and…quiet…\nNow, about my “wounds”…", {async=true})
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	waitForDialogWindow()
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
		sleep(3/15)
	end}
	dialog"[RELM]: Wait!\nFirst let me thank you.[CLEAR]You gave Grandpa a reason to go and defeat something that had tormented him for decades![CLEAR]Even if YOU were faking, that creature meant business!"
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	dialog"GUNGHO: What a granddaughter he's raised! Amazing![CLEAR][RELM]: And what a terrible actor you are!"
	sleep(3/4)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=31, cb=|objIndex|do
		repeat
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		until false
	end}
	dialog"[RELM]: Only [STRAGO] could have been taken in by that performance!"
	sleep(3/4)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=31, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
		sleep(3/15)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
	end}
	objScript{objIndex=32, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
		repeat
			objJump(objIndex)
			sleep(2/15)
		until false
	end}
	sleep(1)
	dialog"GUNGHO: What the…!"
	fadeOut(4)
	waitForFade()
	eventFlagSet(1372, false)
	eventFlagSet(1375, false)
	eventFlagSet(1376, false)
	eventFlagSet(1369, true)
	eventFlagSet(1377, true)
	eventFlagSet(412, true)
	objSetVisible(49, true)
	eventFlagSet(460, false)
	sleep(1)
	setMap{mapIndex=349, dir=2, pos={0x25, 0x14}, useStartEvent=true, async=true}
	setUserControl(true)
end

map.start=||do
	showLamp(20)
	if not eventFlagGet(505) then return end
	setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={13}, refresh=true}
end

return map
