local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map58_ ----------------
-- Figaro Castle Throneroom

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local _0ac7fe = commonEvents!._0ac7fe
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local _0ad05b = require 'ff6.event.figaro-castle'!._0ad05b

local map55_npc7 = require 'ff6.event.55'.npc![7]

map.npc[0]=||do
	MoveToFaceUpAtNPC()
	if eventFlagGet(4) then
		--_0a6d63
		dialog"[EDGAR]: Well?\nHow do you like my castle?"
		fadeOutSong(8)
		createObj(19)
		objSetVisible(19, true)
		sortObjects()
		objScript{objIndex=0, cb=|objIndex|do
			sleep(20/15)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 6)
		end}
		dialog"King [EDGAR]!\nSomeone from the Empire to see you!"
		playSong(22)
		sleep(1/2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 24, true)
		end}
		dialog"[EDGAR]: Probably Kefka!"
		eventFlagSet(785, true)
		eventFlagSet(1022, true)
		eventFlagSet(789, false)
		eventFlagSet(460, true)
		setMap{mapIndex=55, zUpper=true, dir=2, pos={0x1c, 0x33}, noFadeIn=true}
		charResetStats(4, 4)
		objStatusAnd(4, 0x4008)
		objIncHP(4, math.huge)
		createObj(4)
		charSetParty(4, 1)
		eventFlagSet(740, true)	-- charInit_edgar
		eventFlagSet(756, true)	-- charAvail_edgar

		local gameState = require 'ff6.gamestate'
		gameState.unlockJob'Engineer'
		gameState.unlockJob'Knight'

		objSetVisible(0, false)
		partySetChars(4, 255, 255, 255)
		charSetParty(0, 0)
		deleteObj(0)
		setScreenLocked(true)
		objSetVisible(4, true)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 28, 16)
		end}
		objSetVisible(16, true)
		sortObjects()
		fadeIn(8)
		objScript{objIndex=21, cb=|objIndex|do
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 1)
			sleep(10/15)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 1)
			sleep(10/15)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 6)
			sleep(10/15)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objAction(objIndex, 32, false)
			sleep(2/15)
			objAction(objIndex, 9, false)
		end}
		sleep(2)
		dialog("KEFKA: Phooey!\nEmperor Gestahl's stupid orders!", {bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 25, false)
			objJumpHigh(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 25, false)
			sleep(1/15)
			objAction(objIndex, 24, false)
		end}
		dialog("KEFKA: [EDGAR], you pinhead!\nWhy do you have to live in the middle of nowhere?[CLEAR]These recon jobs are the pits!", {bottomOfScreen=true})
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(6/15)
			objAction(objIndex, 25, false)
			sleep(1/15)
			objAction(objIndex, 26, false)
		end}
		dialog("KEFKA: Ahem…there's SAND on my boots!", {bottomOfScreen=true})
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 10, false)
		end}
		sleep(1/4)
		objScript{objIndex=21, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
		end}
		sleep(1/4)
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
		end}
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		for i=1,8 do
			objScript{objIndex=21, block=true, cb=|objIndex|do
				objAction(objIndex, 27, true)
			end}
			objScript{objIndex=21, block=true, cb=|objIndex|do
				objAction(objIndex, 28, true)
			end}
			playSound(13)
		end
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 3)
			objAction(objIndex, 26, false)
			objSetSpeed(objIndex, 2)
		end}
		sleep(1/4)
		objScript{objIndex=20, cb=|objIndex|do
			objAction(objIndex, 10, true)
		end}
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		for i=1,8 do
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objAction(objIndex, 28, false)
			end}
			playSound(13)
		end
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			objAction(objIndex, 26, false)
			objSetSpeed(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("SOLDIERS: Yes, Sir!\nAll set, Sir!", {bottomOfScreen=true})
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		sleep(3/4)
		playSound(205)
		for i=1,8 do
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objAction(objIndex, 29, false)
			end}
			objScript{objIndex=20, block=true, cb=|objIndex|do
				objAction(objIndex, 30, false)
			end}
		end
		sleep(10/4)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		dialog("KEFKA: Idiots!", {bottomOfScreen=true})
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 2)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			sleep(34/15)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=21, cb=|objIndex|do
			sleep(4/15)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			sleep(4/15)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 2)
		end}
		dialog"Sir Kefka!?\nWhat on earth do…[CLEAR]KEFKA: Outta my way!"
		sleep(1/4)
		objScript{objIndex=16, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetDir(objIndex, 1)
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1/2)
		objWaitFor(48)
		_0ad05b()
		objScript{objIndex=16, cb=|objIndex|do
			sleep(6/15)
			objEnableAnimation(objIndex)
			objSetDir(objIndex, 3)
			sleep(6/15)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=21, cb=|objIndex|do
			changeLayerPriority(3)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 8)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 0, 5)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			changeLayerPriority(3)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 5)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=20, cb=|objIndex|do
			changeLayerPriority(3)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 5)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			sleep(26/15)
			objMove(objIndex, 2, 6)
		end}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 3)
		end}
		setScreenLocked(false)
		setUserControl(true)
		eventFlagSet(776, false)
		return
	end
	SetPartyForCharFlag()
	setScreenLocked(true)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 3)
	end}
	for i=1,3 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		end}
	end
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("MAN: You mean, THIS young woman…?!", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"[TERRA]: Who do you think you are?"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	dialog"MAN: Oh…sorry!"
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 37, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 36, false)
	end}
	dialog"MAN: How rude of me to turn my back to a lady!"
	objSetVisible(0, false)
	objSetVisible(1, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	_0ad00f()
	sleep(1)
	dialog("The young king of Figaro Castle, ally to the Empire, and a master designer of machinery…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	giveItem(170)
	charSetName(4, 4)
	objSetSprite(4, 4)
	objSetPal(4, 0)
	charNameChange(4)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn()
	sleep(1)
	_0ad015()
	objSetVisible(0, true)
	objSetVisible(1, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	sortObjects()
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	dialog("[EDGAR]: I am [EDGAR], King of Figaro.", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
	end}
	dialog("[LOCKE]: Surprised someone like me knows a king?", {bottomOfScreen=true})
	setScreenLocked(false)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	for i=1,3 do
		objScript{objIndex=16, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(3/15)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			sleep(3/15)
			objAction(objIndex, 34, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
		end}
	end
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("[LOCKE]: Talk to you later!", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 35, false)
	end}
	charSetParty(1, 0)
	deleteObj(1)
	sortObjects()
	objStatusAnd(0, 0x4008)
	objIncHP(0, math.huge)
	dialog"[EDGAR]: So…you're an Imperial soldier! No problem. Figaro and the Empire are allies![CLEAR]Please, relax while you're here.\nIt's not in my blood to harm a lady."
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog"[TERRA]: Look, why are you helping me?\nIs it because of my…abilities?"
	for i=1,4 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		end}
	end
	dialog"[EDGAR]: I'll give you 3 reasons:\nFirst of all, your beauty has captivated me![CLEAR]Second…I'm dying to know if I'm your type."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	dialog"I guess your…abilities…would be a distant 3rd."
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		sleep(16/15)
		objAction(objIndex, 35, false)
	end}
	for i=1,2 do _0ac7fe() end
	sleep(1/2)
	dialog"[TERRA]: ……? [PAUSE]\nWhat's with you, anyway?"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		sleep(16/15)
		objAction(objIndex, 32, false)
	end}
	dialog"[EDGAR]: Guess my technique's getting a bit rusty…"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 32, false)
	end}
	dialog"[TERRA]: Hmm…I suppose a normal girl would have found him dashing. [PAUSE]\nBut I'm hardly…normal…"
	eventFlagSet(4, true)
	eventFlagSet(776, false)
	eventFlagSet(781, false)
	eventFlagSet(782, true)
	eventFlagSet(789, true)
end

map.npc[1]=map.npc[2]:=||do
	if eventFlagGet(164) then
		--_0a661b
		dialog"No more Returners…no more Empire. Now who am I gonna side with?"
	elseif eventFlagGet(72) then
		--_0a6617
		dialog"The Empire is no longer our ally!"
	elseif not eventFlagGet(4) then
		return map55_npc7()
	else
		dialog"Feel free to wander about."
	end
end

-- also called by map59_npc2
map.npc[4]=map.npc[5]:=||do
	if eventFlagGet(72) then
		--_0a67f0
		setCharSwitchFlags(0xde)
		charSwitch{
			{4, ||do
				dialog"CHANCELLOR: Welcome back, King [EDGAR]!"
			end},
		}
		charSwitch{
			{5, ||do
				dialog"CHANCELLOR: Huh!?\n[SABIN]…\nWhat a splendid young man you've become!"
			end},
		}
		dialog"CHANCELLOR: Make yourselves at home here."
	else
		dialog"CHANCELLOR: The whole business of the succession was so repugnant to [SABIN], the King's brother, that……[CLEAR]……he fled the castle forever. The succession was settled with a coin toss…"
	end
end

return map
