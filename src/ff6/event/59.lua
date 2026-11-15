local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map59_ ----------------
-- Figaro Castle Indoors

local commonEvents = require 'ff6.event.common'
local _0acfbd = commonEvents!._0acfbd
local InnFadeIn = commonEvents!.InnFadeIn
local InnFadeOut = commonEvents!.InnFadeOut
local InnNoDream = commonEvents!.InnNoDream
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local Return = commonEvents!.Return
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local figaroCastleEvents = require 'ff6.event.figaro-castle'
local _0ad037 = figaroCastleEvents!._0ad037
local _0a652b = figaroCastleEvents!._0a652b

local map55_start = require 'ff6.event.55'!.start

-- map59 only:
local _0a6790=||do
	dialog"Submerged, this castle could even travel under a mountain range!"
end

map.npc[0]=||do
	if eventFlagGet(72) then return _0a6790() end
	dialog"I heard the Empire is using something called “magic”…"
end
map.npc[1]=||do
	if eventFlagGet(72) then return _0a6790() end
	dialog"Gestahl has harnessed the power of magic.\nWho can stop him now?!"
end

map.npc[2] = require 'ff6.event.58'.npc![4]

local _0ad043=||do
	setMapLayer{layer=1, x=22, y=24, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
end

-- notice this calls into map55_start()
map.npc[3]=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("[LOCKE]: Don't you worry 'bout a thing! I'll…[CLEAR][TERRA]: You're [LOCKE], right? [EDGAR] told me about you.\nIs it true you're a thief?", {bottomOfScreen=true})
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: That's TREASURE HUNTER!"
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
	end}
	dialog"[LOCKE]: On the surface, [EDGAR] pretends to support the Empire.[CLEAR]The truth is, he's collaborating with the Returners, an organization opposed to the Empire.[CLEAR]I am his contact with that group…"
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog"[LOCKE]: The old man you met in Narshe is one of us.[CLEAR][TERRA]: Empire…but I'm a soldier of the Empire…!"
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/4)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	dialog"[LOCKE]: That's not true!\nThey were using you!\nThings are different now."
	for i=1,3 do
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
		end}
	end
	dialog"[TERRA]: I don't understand…\nWhat should I do?"
	sleep(1/4)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	dialog"[LOCKE]: I can't tell you what to do.[CLEAR]You don't have to decide right now.\nYou'll soon find your way…"
	fadeOutSong(160)
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(48/15)
		objAction(objIndex, 32, false)
	end}
	sortObjects()
	sleep(2)
	dialog"[TERRA]: But how will I know which way is right…"
	sleep(2)
	eventFlagSet(787, false)
	eventFlagSet(8, false)
	fadeOut()
	waitForFade()
	createObj(4)
	charSetParty(4, 1)
	charSetParty(0, 0)
	deleteObj(0)
	eventFlagSet(460, true)
	partySetChars(4, 255, 255, 255)
	sleep(10/4)
	playSong(27)
	sleep(24/4)
	setMap{mapIndex=57, zUpper=true, dir=2, pos={0x3a, 0x0e}, noFadeIn=true, async=true}
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(4, true)
	sortObjects()
	fadeIn(2)
	sleep(16/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 4)
		sleep(8/15)
		objAction(objIndex, 35, true)
	end}
	dialog"[EDGAR]: …?[CLEAR]What the…?!"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	eventFlagSet(1022, true)
	eventFlagSet(779, false)
	eventFlagSet(222, true)
	setMap{mapIndex=55, zUpper=true, dir=2, pos={0x1c, 0x09}, noFadeIn=true, useStartEvent=true}
	map55_start()
	setScreenLocked(true)
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 1)
		until false
	end}
print('!!!!! SETTING OBJINDEX=19 <-> NPCS[4] TO 28, 15 (FLIPPED 48)')
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 28, 15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 24)
	end}
	sleep(1)
	fadeIn()
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
		sleep(48/15)
		objSetPos(objIndex, 25, 17)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	_0ad043()
	objSetVisible(4, true)
	sortObjects()
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 5)
	end}
	dialog("[EDGAR]: What's happening?[CLEAR]SOLDIER: It's the Empire!\nIt's Kefka!", {bottomOfScreen=true})
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 3, 4)
		repeat
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	setScreenLocked(false)
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 27, 31)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 29, 31)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetPos(objIndex, 28, 31)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[EDGAR]: What are you doing?"
	eventFlagSet(504, true)
	setUserControl(true)
end

map.npc[4]=||do
	dialog"Though [EDGAR] showers his attentions on women, most are too smart to pay any attention to him."
	setCharSwitchFlags(0xde)
	if eventFlagGet(420) then
		dialog"Ah! King [EDGAR]!"
	end
end

map.npc[5]=||do
	if eventFlagGet(164) then
		--_0a6c42
		dialog"Several of the castle's citizens left to join the Cult of Kefka.[CLEAR]If a loved one should call out a cult member's name, however…"
	elseif eventFlagGet(72) then
		--_0a6c3a
		dialog"Who'd have thought a person could fly over a mountain range?"
	else
		dialog"He recently tried to hit on the high priestess…\nSurely, he's…talked to you?"
		setCharSwitchFlags(0xde)
		if not eventFlagGet(420) then
			--_0a6c3e
			dialog"[TERRA]: ……"
		else
			dialog"Ah! King [EDGAR]!"
		end
	end
end

map.npc[6]=map.npc[7]:=||do
	dialog"You must be tired!\nHow about a rest?"
end

local _0a67de=||do
	dialog"MERCHANT: I can't take money from the King![CLEAR][EDGAR]: Look, don't you have a family?\nJust shut up and take it."
end
local _0a67e2=||do
	dialog"MERCHANT: Sir [SABIN], I can't take your money![CLEAR][SABIN]: Take it!\nHaven't you heard? My brother says I'm a notorious spendthrift!"
end
map.npc[8]=||do
	setCharSwitchFlags(0xde)
	charSwitch{
		{4, _0a67de},
		{5, _0a67e2},
	}
	if eventFlagGet(164) then
		--_0a67bd
		openShopMenu(64)
	elseif eventFlagGet(72) then
		--_0a67ba
		openShopMenu(47)
	else
		openShopMenu(4)
	end
end
map.npc[9]=||do
	setCharSwitchFlags(0xde)
	charSwitch{
		{4, _0a67de},
		{5, _0a67e2},
	}
	if eventFlagGet(164) then
		--_0a67db
		openShopMenu(84)
	elseif eventFlagGet(72) then
		--_0a67d8
		openShopMenu(83)
	else
		openShopMenu(82)
	end
end

-- also map61_npc6, map62_npc0, map63_npc0
map.npc[10]=||do
	dialog"I…it was awful…"
end

map.touch[0]=||do
	if eventFlagGet(437) or not eventFlagGet(432) then return end
	eventFlagSet(437, true)
	dialog"Need a rest?\n[PROMPT](Yes)\n[PROMPT](No)"
	return callForDialogResult(
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 3)
			end}
			setCharSwitchFlags(0xde)
			if eventFlagGet(74) or not eventFlagGet(420) or not eventFlagGet(73) then
				--_0a71d4
				return InnNoDream()
			end
			InnFadeOut()
			objSetVisible(49, false)
			objSetVisible(50, false)
			objSetVisible(51, false)
			objSetVisible(52, false)
			createObj(5)
			charSetParty(5, 1)
			partySetChars(5, 255, 255, 255)
			setScreenLocked(true)
			eventFlagSet(460, true)
			setMap{mapIndex=58, zUpper=true, dir=2, pos={0x66, 0x36}, noFadeIn=true, async=true}
			objSetVisible(17, false)
			objSetVisible(18, false)
			objSetVisible(5, true)
			sleep(10/4)
			fadeIn(4)
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 8)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 2)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetPos(objIndex, 102, 48)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 6)
				sleep(24/15)
				objSetDir(objIndex, 3)
				sleep(26/15)
				objAction(objIndex, 34, false)
				sleep(16/15)
			end}
			dialog"[SABIN]: Hmm…\nCastle hasn't changed much…"
			sleep(1)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objSetDir(objIndex, 3)
				sleep(8/15)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
				sleep(4/15)
				objMove(objIndex, 0, 1)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
				sleep(24/15)
			end}
			objWaitFor(48)
			dialog"[SABIN]: And yet it's all different… Mom and Dad are gone… Everyone's gone.\nSince that day…"
			playSong(11)
			sleep(10/4)
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 2, 8)
				objMove(objIndex, 2, 8)
				objMove(objIndex, 2, 2)
			end}
			objScript{objIndex=17, cb=|objIndex|do
				objSetPos(objIndex, 100, 52)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objSetPos(objIndex, 104, 52)
				objSetDir(objIndex, 2)
			end}
			objSetVisible(17, true)
			objSetVisible(18, true)
			createObj(20)
			createObj(21)
			objSetVisible(20, true)
			objSetVisible(21, true)
			sortObjects()
			objScript{objIndex=21, cb=|objIndex|do
				sleep(27/15)
				objMove(objIndex, 0, 3)
				sleep(4/15)
				objSetDir(objIndex, 3)
			end}
			sleep(16/4)
			dialog("…tonight…\n…took a turn for the worse…\n…there's a chance he might… [SLEEP 10][KEYPRESS][END]", {hideBG=true})
			sleep(1/2)
			fadeOut(4)
			waitForFade()
			objWaitFor(48)
			eventFlagSet(1022, true)
			setMap{mapIndex=57, zUpper=true, dir=2, pos={0x4a, 0x1b}, noFadeIn=true, async=true}
			objSetVisible(5, false)
			objSetVisible(16, false)
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
				objMoveDiag(objIndex, 10)
			end}
			fadeIn(8)
			objScript{objIndex=18, cb=|objIndex|do
				sleep(19/15)
				objMove(objIndex, 1, 3)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 1, 2)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 1, 1)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(4/15)
				objMove(objIndex, 2, 2)
				objSetVisible(objIndex, false)
			end}
			objScript{objIndex=19, cb=|objIndex|do
				sleep(48/15)
				objMove(objIndex, 2, 6)
				objMove(objIndex, 3, 3)
			end}
			sleep(1/2)
			dialog("Nooo…!\nY…you're wrong…!\nThis can't be. [SLEEP 10][KEYPRESS][END]", {hideBG=true})
			sleep(3/4)
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			dialog("Matron…\n…The King…he's… [SLEEP 10][KEYPRESS][END]", {hideBG=true})
			objScript{objIndex=17, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			sleep(1)
			fadeOut(8)
			waitForFade()
			objWaitFor(48)
			eventFlagSet(770, false)
			setMap{mapIndex=59, zUpper=true, dir=2, pos={0x42, 0x28}, noFadeIn=true, async=true}
			objScript{objIndex=48, cb=|objIndex|do
				objMove(objIndex, 2, 8)
				objMove(objIndex, 2, 2)
			end}
			objSetVisible(4, true)
			objSetVisible(5, true)
			objScript{objIndex=4, cb=|objIndex|do
				objSetPos(objIndex, 66, 51)
				objSetSpeed(objIndex, 3)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetPos(objIndex, 66, 50)
				objSetSpeed(objIndex, 3)
			end}
			fadeIn(8)
			sleep(3/4)
			objScript{objIndex=5, cb=|objIndex|do
				sleep(8/15)
				objMove(objIndex, 0, 3)
				objMove(objIndex, 1, 1)
				objMove(objIndex, 0, 3)
				objMove(objIndex, 3, 1)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objSetVisible(objIndex, false)
			end}
			objScript{objIndex=4, cb=|objIndex|do
				sleep(15/15)
				objMove(objIndex, 0, 4)
				objMove(objIndex, 1, 1)
				objMove(objIndex, 0, 3)
				objAction(objIndex, 34, false)
				sleep(4/15)
				objSetDir(objIndex, 3)
				sleep(6/15)
				objMove(objIndex, 3, 1)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objSetVisible(objIndex, false)
			end}
			dialog("…[SABIN]…\n…[SABIN]!!!!! [SLEEP 10][KEYPRESS][END]", {hideBG=true})
			sleep(1)
			fadeOut(8)
			waitForFade()
			objWaitFor(48)
			eventFlagSet(782, false)
			eventFlagSet(789, false)
			setMap{mapIndex=55, zUpper=true, dir=2, pos={0x1c, 0x20}, noFadeIn=true, async=true}
			for i=1,8 do
				changeBackgroundPalette{func=4, color=6, intensity=3}
				changeSpritePalette{func=4, color=6, intensity=3}
			end--for
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetPos(objIndex, 28, 20)
				objSetDir(objIndex, 2)
			end}
			objSetVisible(5, true)
			sortObjects()
			fadeIn(8)
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 7)
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 4)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 2)
			end}
			sleep(1/2)
			dialog("…My father…\n…I don't believe this… [SLEEP 10][KEYPRESS][END]", {hideBG=true})
			objWaitFor(48)
			sleep(1)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetPos(objIndex, 28, 13)
				objSetDir(objIndex, 2)
			end}
			_0ad037()
			objSetVisible(4, true)
			sortObjects()
			sleep(1)
			objScript{objIndex=4, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 2, 3)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				sleep(8/15)
				objSetDir(objIndex, 3)
				sleep(16/15)
				objAction(objIndex, 34, false)
				sleep(10/15)
				objAction(objIndex, 32, false)
			end}
			sleep(1/2)
			dialog("[SABIN]: B…brother…\nWaa, ahhh, ahhh…[CLEAR][EDGAR]: So…\nThey went and told you…", {bottomOfScreen=true})
			objScript{objIndex=5, cb=|objIndex|do
				sleep(2/15)
				objAction(objIndex, 32, false)
			end}
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 8)
				objMove(objIndex, 2, 2)
				sleep(2/15)
				objSetDir(objIndex, 1)
			end}
			sleep(6/4)
			createObj(37)
			objSetVisible(37, true)
			sortObjects()
			objScript{objIndex=37, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 3)
			end}
			dialog("MATRON: [EDGAR]!\nHere you are…", {bottomOfScreen=true})
			objScript{objIndex=37, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 2)
			end}
			dialog("MATRON: Your father…\nHe just uttered his last wish that Figaro be divided between you…", {bottomOfScreen=true})
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 24, false)
			end}
			dialog("[SABIN]: This is NONSENSE!!\nEveryone's saying that the Empire poisoned Dad…[CLEAR]And the only thing on your minds is “Who's going to be the next king?!”\nYou're all pathetic!", {bottomOfScreen=true})
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 32, false)
				sleep(7/15)
				objAction(objIndex, 9, false)
			end}
			sleep(1)
			dialog("[SABIN]: No one cared when Mom passed away, either…[CLEAR]MATRON: That's not…", {bottomOfScreen=true})
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objAction(objIndex, 22, false)
				sleep(1/15)
				objSetDir(objIndex, 1)
				objMove(objIndex, 0, 1)
				objDisableAnimation(objIndex)
				objAction(objIndex, 27, false)
			end}
			objSetSolid(37, false)
			objSetSolid(5, false)
			objScript{objIndex=4, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=37, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objMove(objIndex, 0, 1)
				objEnableAnimation(objIndex)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objEnableAnimation(objIndex)
			end}
			dialog("[SABIN]: You were as bad as any of 'em!\n[EDGAR]: [SABIN]…[CLEAR][SABIN]: Empire of murderers…\nThey won't get away with this!", {bottomOfScreen=true})
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			sleep(6/4)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(10/15)
				objAction(objIndex, 34, true)
			end}
			sleep(2)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 4)
			end}
			objScript{objIndex=37, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 1)
				sleep(16/15)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=5, cb=|objIndex|do
				objSetDir(objIndex, 3)
				objSetSpeed(objIndex, 3)
				sleep(1/15)
				objMove(objIndex, 0, 7)
				objSetPos(objIndex, 29, 6)
			end}
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				sleep(7/15)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 0, 4)
				sleep(5/15)
				objSetDir(objIndex, 3)
			end}
			objWaitFor(48)
			dialog"[EDGAR]: Matron…\nPlease leave us…"
			objScript{objIndex=4, cb=|objIndex|do
				objMove(objIndex, 0, 4)
				objSetVisible(objIndex, false)
			end}
			sleep(3/4)
			objScript{objIndex=48, cb=|objIndex|do
				objMove(objIndex, 0, 4)
			end}
			fadeOut(8)
			waitForFade()
			objWaitFor(48)
			setMap{mapIndex=67, zUpper=true, dir=2, pos={0x1c, 0x06}, noFadeIn=true, async=true}
			for i=1,8 do
				changeBackgroundPalette{func=4, color=6, intensity=3}
				changeSpritePalette{func=4, color=6, intensity=3, 0, 15}
			end--for
			_0a652b()
			objSetVisible(5, true)
			objSetVisible(4, true)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetPos(objIndex, 28, 7)
				changeLayerPriority(2)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetPos(objIndex, 29, 6)
				objSetDir(objIndex, 0)
			end}
			fadeIn()
			sleep(2)
			objSetSolid(5, true)
			dialog"[SABIN]: I'm outta here!\nI'm forsaking this war-sick realm for my dignity and freedom.[CLEAR][SABIN]: You said you were sick of it too, right?!\n[EDGAR]: …freedom…"
			sleep(1)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 33, false)
			end}
			sleep(1)
			dialog"[EDGAR]: What'll happen to this realm if we both leave?\nAnd what would Dad say…?"
			objScript{objIndex=4, block=true, cb=|objIndex|do
				changeLayerPriority(2)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 1)
			end}
			sleep(1/2)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
			end}
			sleep(1)
			dialog"[EDGAR]: [SABIN], let's settle this with a toss of a coin."
			sleep(1/4)
			for i=1,3 do
				objScript{objIndex=5, block=true, cb=|objIndex|do
					objAction(objIndex, 21, false)
				end}
				objScript{objIndex=5, block=true, cb=|objIndex|do
					objSetDir(objIndex, 3)
				end}
			end--for
			sleep(3/4)
			dialog"[EDGAR]: If it's heads, you win.[CLEAR]We'll choose whichever path we want, without any regrets. Okay?"
			sleep(6/4)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 34, false)
			end}
			sleep(1)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 10, false)
			end}
			sleep(1/2)
			dialog"[EDGAR]: This is for Dad!"
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
				objDisableAnimation(objIndex)
			end}
			objScript{objIndex=4, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
			end}
			playSound(141)
			objScript{objIndex=16, cb=|objIndex|do
				objSetPos(objIndex, 28, 4)
				objMove(objIndex, 0, 6)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 3)
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 6)
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 3)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
			sleep(16/4)
			fadeOutSong(255)
			fadeOut(4)
			waitForFade()
			objWaitFor(48)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				changeLayerPriority(0)
				objEnableAnimation(objIndex)
				objSetSpeed(objIndex, 2)
			end}
			disableFixedColorMath()
			setMap{mapIndex=58, zUpper=true, dir=2, pos={0x66, 0x2a}, noFadeIn=true, async=true}
			objSetVisible(17, false)
			objSetVisible(18, false)
			objScript{objIndex=5, cb=|objIndex|do
				objSetPos(objIndex, 101, 42)
				objAction(objIndex, 32, false)
			end}
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetPos(objIndex, 106, 43)
			end}
			fadeIn(2)
			sleep(16/4)
			dialog"[EDGAR]: And then, you opted for your freedom."
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 31, false)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			sleep(2)
			objSetVisible(4, true)
			sortObjects()
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 3)
				objMove(objIndex, 3, 2)
				objSetDir(objIndex, 0)
			end}
			sleep(1)
			dialog"[EDGAR]: It's been…10 years.\nThe little shrimp's grown into a whopping lobster![CLEAR][SABIN]: And you're a king crab!"
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 1)
			end}
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 3)
				sleep(4/15)
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			sleep(10/4)
			objWaitFor(48)
			dialog"[EDGAR]: [SABIN]…\nI often wonder if he'd be proud of me."
			sleep(1)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 35, true)
			end}
			sleep(1/2)
			dialog"[SABIN]: Don't you ever doubt that!"
			sleep(1)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
			end}
			sleep(1/2)
			dialog"[EDGAR]: 10 years…\n[SABIN]: Where has the time gone.?"
			sleep(1/2)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 32, false)
			end}
			sleep(5/4)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 32, false)
			end}
			sleep(16/4)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 35, true)
			end}
			dialog"[EDGAR]: Here's to a couple of confused grownups!"
			objScript{objIndex=5, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=48, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 3)
			end}
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 3)
				sleep(10/15)
				objAction(objIndex, 32, false)
				sleep(1/15)
				objAction(objIndex, 25, false)
			end}
			objWaitFor(48)
			dialog"[EDGAR]: Here's to Dad…"
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 3)
				sleep(1/15)
				objAction(objIndex, 25, false)
			end}
			dialog"[SABIN]: …to Mom…\n…and to Figaro."
			sleep(1/4)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 35, true)
			end}
			sleep(1)
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
			end}
			sleep(1)
			fadeOut(2)
			sleep(16/4)
			eventFlagSet(74, true)
			eventFlagSet(770, false)
			eventFlagSet(1022, false)
			setMap{mapIndex=59, zUpper=true, dir=2, pos={0x2f, 0x31}, noFadeIn=true, useStartEvent=true, async=true}
			SetPartyForCharFlag()
			objScript{objIndex=50, cb=|objIndex|do
				objSetPos(objIndex, 45, 47)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetPos(objIndex, 49, 51)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetPos(objIndex, 45, 51)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 49, 47)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
			playSong(10)
			_0acfbd()
			eventFlagSet(460, false)
		end,
		assert(Return)
	)
end

map.start=||do
	if eventFlagGet(438) then return end
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 4)
			objSetDir(objIndex, 3)
			sleep(3/15)
			objMove(objIndex, 0, 4)
			objSetDir(objIndex, 3)
			sleep(3/15)
		until false
	end}
end

return map
