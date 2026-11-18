local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map30_ ----------------
-- Narshe Indoors

local commonEvents = require 'ff6.event.common'
local _0c9ae0 = commonEvents!._0c9ae0
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local Return = commonEvents!.Return
local SetCharFlagForDir = commonEvents!.SetCharFlagForDir
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local ChooseAScenarioKupo = require 'ff6.event.story-3-fork'!.ChooseAScenarioKupo
local NarsheKefkaBattleRevealNPCsForParty = require 'ff6.event.narshe'!.NarsheKefkaBattleRevealNPCsForParty

local _0cc241=||do
	dialog"Change group members?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			--_0cc1b3
			fadeOut()
			waitForFade()
			NarsheKefkaBattleRevealNPCsForParty()

			setUserControl(true)
		end,
		assert(Return)
	)
	-- callForDialogResult should be gotoForDialogResult
	--setUserControl(true)
end

local _0cc2bb=||do
	dialog"Change group members?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			_0cc2cd()
			setUserControl(true)
		end,
		assert(Return)
	)
	-- callForDialogResult should be gotoForDialogResult
	--setUserControl(true)
end

map.npc[25]=||do
	if not eventFlagGet(184) then	-- 184 = WoRNarshe_GotCursedShield
		dialog"Cough…\nTake…this…"
		sleep(1/2)
		playSound(103)
		_0c9ae0()
	end
	dialog"“Cursed Shld”…\nIf we could break its curse.\nImagine its defensive power!"
	if not eventFlagGet(184) then	-- 184 = WoRNarshe_GotCursedShield
		eventFlagSet(184, true)	-- 184 = WoRNarshe_GotCursedShield
		giveItem(102)
	end
end

map.touch[2]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x12, 0x18}, useStartEvent=true}
end
map.touch[3]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x31, 0x0e}, useStartEvent=true}
end
map.touch[4]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x35, 0x08}, useStartEvent=true}
end
map.touch[5]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x34, 0x27}, useStartEvent=true}
end
map.touch[6]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x20, 0x12}, useStartEvent=true}
end

-- also map24_start, map25_start, map26_start, map27_start, map28_start, map29_start
map.start=||do
	if eventFlagGet(460) then return end
	if eventFlagGet(164) then
		playSong(79)
	else
		playSong(23)
	end
end

map.npc[22]=||do
	dialog"NARSHE'S ELDER: Our battle lies before us. We must make ourselves ready."
end
map.npc[23]=||do
	dialog"BANON: Get the Espers to understand, and we can bring this war to a screeching halt.[CLEAR][TERRA]…\nI know you can do this…"
end
map.npc[24]=||do
	dialog"ARVIS: The sealed gate stands at the eastern edge of the Empire.[CLEAR]There's a base there, but somehow we'll have to slip through…"
end

map.npc[1]=map.npc[5]:=map.npc[6]:=map.npc[7]:=map.npc[8]:=map.npc[9]:=map.npc[10]:=||do
	SetCharFlagForDir()
	charSwitch{
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				objSetDir(objIndex, 1)
			end}
		end},
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 3)
				objSetDir(objIndex, 1)
			end}
		end},
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objSetDir(objIndex, 1)
			end}
		end},
	}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	if eventFlagGet(1) then
--_0ca274:
		dialog"OLD MAN: Make your way out through the mines! I'll keep these brutes occupied!"
		return
	end
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objSetSolid(17, false)
	dialog"GIRL: Where am I…?"
	sleep(1/2)
	pixelateScreen(15)
	sleep(1/2)
	dialog"OLD MAN: Whoa!\nAnd I only just removed the crown!\n[CLEAR]GIRL: …head…hurts…"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	for i=1,3 do
		pixelateScreen(15)
		sleep(1/2)
	end
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	createObj(20)
	objSetVisible(20, true)
	sortObjects()
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	dialog"OLD MAN: Easy! This is a Slave Crown. The others had complete control over you while you were wearing it."
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(8/15)
	end}
	dialog"GIRL: I can't remember a thing…\nOLD MAN: Don't worry.\nIt'll all come back to you…in time, that is.[CLEAR]………"
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(8/15)
	end}
	for i=1,3 do
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
			sleep(1/15)
		end}
	end
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(4/15)
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	objSetVisible(17, false)
	objSetVisible(20, false)
	sortObjects()
	_0ad00f()
	dialog("A mysterious young woman, controlled by the Empire, and born with the gift of magic……", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	charSetName(0, 0)
	charNameChange(0)
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 29)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(17, true)
	sortObjects()
	fadeIn()
	waitForFade()
	_0ad015()
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1/2)
	dialog"My name.\n…is…[TERRA]…[CLEAR]OLD MAN: Impressive!\nI've never heard of anyone recovering this fast…!"
	sleep(1)
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=19, zUpper=true, dir=3, pos={0x32, 0x0f}, noFadeIn=true, async=true}
	objSetVisible(0, false)
	fadeIn(8)
	waitForFade()
	sleep(6/4)
	createObj(18)
	createObj(19)
	createObj(16)
	createObj(17)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 22)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 23)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 7)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(4/15)
	end}
	sleep(1)
	playSound(151)
	sleep(1/4)
	playSound(151)
	sleep(1)
	playSound(151)
	sleep(1/4)
	playSound(151)
	sleep(1/4)
	playSound(151)
	objWaitFor(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 22)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 23)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objSetSolid(16, false)
	objSetSolid(17, false)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 7)
		sleep(4/15)
	end}
	playSound(230)
	sleep(1/4)
	playSound(230)
	sleep(1/4)
	playSound(230)
	dialog"SOLDIER: Open up!\nGive us back the girl and the Empire's Magitek Armor!!"
	objSetSolid(16, true)
	objSetSolid(17, true)
	setMap{mapIndex=30, zUpper=true, dir=3, pos={0x3f, 0x1d}, noFadeIn=true}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 29)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(17, true)
	sortObjects()
	fadeIn()
	waitForFade()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	playSound(44)
	setMapLayer{layer=1, x=66, y=33, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 6)
	end}
	playSound(230)
	sleep(1/4)
	playSound(230)
	sleep(1/4)
	playSound(230)
	dialog"SOLDIER: Open this door!\nWe want that girl!\nShe's an officer of the Empire!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 6)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	dialog"[TERRA]: Empire…?\nMagitek Armor…?"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
	end}
	dialog"OLD MAN: Look,\nI have to get you out of here!\nI don't have time to explain!"
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		sleep(4/15)
	end}
	setScreenLocked(false)
	dialog"OLD MAN: Over here!"
	setUserControl(true)
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 7)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(1541, false)
	eventFlagSet(1542, false)
	eventFlagSet(1544, true)
	objSetVisible(18, false)
	sortObjects()
	eventFlagSet(1, true)
	objSetSolid(17, true)
	eventFlagSet(460, false)

	-- terra intro scene over, unlock terra's jobs:
	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'BlackMage'
	gameState.unlockJob'Chemist'
end

map.npc[2]=map.npc[3]:=map.npc[4]:=||do
	if eventFlagGet(1) then
--_0ca268:
		playSound(230)
		sleep(1/4)
		playSound(230)
		sleep(1/4)
		playSound(230)
		dialog"SOLDIER: Open this door!\nWe want that girl!\nShe's an officer of the Empire!"
	else
		dialog"Locked."
	end
end

map.touch[0]=||do
	if eventFlagGet(164) then return end
	if not eventFlagGet(25) or eventFlagGet(33) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 55, 31)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	SetPartyForCharFlag()
	setScreenLocked(true)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objSetSolid(14, false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	dialog"ARVIS: Banon! King [EDGAR]!\n…and [TERRA]!!!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	dialog"BANON: Arvis!\nWhat's happening here in Narshe?[CLEAR]ARVIS: The town's neutral.\nI've tried to get the people to side with the Returners, but…[CLEAR]Anyway, why on earth have you come here?"
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[EDGAR]: First, how are your people doing?[CLEAR]ARVIS: They all went…slightly berserk when the Esper was discovered."
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"BANON: We believe this young woman is our only hope of reaching out to that Esper.[CLEAR]ARVIS: My people are dying to know what the Esper looks like.[CLEAR]Maybe [TERRA] can help restore some order to our town…?"
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(6/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"[EDGAR]: That Esper is either going to save us…or dig us an early grave…"
	sleep(1)
	objSetSolid(0, true)
	objSetSolid(4, true)
	objSetSolid(14, true)
	fadeOut(4)
	waitForFade()
	eventFlagSet(33, true)
	eventFlagSet(1577, false)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	setScreenLocked(false)
	eventFlagSet(811, false)
	eventFlagSet(812, false)
	eventFlagSet(813, false)
	return ChooseAScenarioKupo()
end

map.npc[13]=||do
	dialog"[LOCKE]: I promised [TERRA] I'd…keep her safe…"
	_0cc241()
end
map.npc[14]=||do
	dialog"[CELES]: She ripped outta here!\nLooked just like…an Esper…"
	_0cc241()
end
map.npc[15]=||do
	if eventFlagGet(84) then
		dialog"[CYAN]: Can we just march right into the Empire?"
		_0cc2bb()
	else
		dialog"[CYAN]: We have to help her!"
		_0cc241()
	end
end
map.npc[16]=||do
	if eventFlagGet(84) then
		dialog"[EDGAR]: The Empire's Magitek Research Facility…\nCould the secret lie therein?"
		_0cc2bb()
	else
		dialog"[EDGAR]: Find [TERRA]!"
		_0cc241()
	end
end
map.npc[17]=||do
	if eventFlagGet(84) then
		dialog"[SABIN]: Leave Narshe to me!"
		_0cc2bb()
	else
		dialog"[SABIN]: I'll watch over Narshe!\nGo quickly!"
		_0cc241()
	end
end
map.npc[18]=||do
	if eventFlagGet(84) then
		dialog"[GAU]: [GAU]…\n[GAU] do his best!"
		_0cc2bb()
	else
		dialog"[GAU]: [GAU]…\n[GAU] do his best!"
		_0cc241()
	end
end
map.npc[12]=||do
	dialog"BANON: Go find [TERRA]!\nShe holds the future to our survival."
end
map.npc[0]=||do
	dialog"ARVIS: Heard [TERRA] turned into light and streaked away toward the west.[CLEAR]Make your way to Figaro Castle.\nMaybe they can help you, there."
end
map.npc[11]=||do
	dialog"ELDER: I'm troubled…\nI want to avoid fighting…\nBut…"
end
map.npc[20]=||do
	dialog"Only the chest in the back is locked. Can it be opened…?"
end
map.npc[19]=||do
	dialog"Locked…"
end
map.touch[1]=||do
	if eventFlagGet(164) then return end
	if not eventFlagGet(112) or eventFlagGet(569) then return end
	objSetVisible(35, false)
	objSetVisible(36, false)
	sortObjects()
	createObj(37)
	objSetVisible(37, true)
	sortObjects()
	objSetSolid(37, false)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	dialog"G'whoa! I've been made!"
	setUserControl(true)
	sleep(6/4)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/4)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
	end}
	sleep(2)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"I am Lone Wolf, the pickpocket! I wanted that treasure!"
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
	end}
	objSetVisible(37, false)
	sortObjects()
	objSetSolid(37, true)
	eventFlagSet(569, true)
	eventFlagSet(1597, false)
	eventFlagSet(1599, true)
	setUserControl(true)
end

return map
