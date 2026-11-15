local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map7_ ----------------
-- Blackjack: Interior

local commonEvents = require 'ff6.event.common'
local _0b0e1c = commonEvents!._0b0e1c
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return
local ReturnWorld = commonEvents!.ReturnWorld
local CountParty = commonEvents!.CountParty

local airshipEvents = require 'ff6.event.airship'
local SetAirshipCharFlags = airshipEvents !.SetAirshipCharFlags
local ChangePartyPrompt = airshipEvents!.ChangePartyPrompt

-- only map7
local _0b1edb=||do
	CountParty()
	if eventFlagGet(417) then return end
	if not eventFlagGet(419) then
		setCharSwitchFlags(0xde)
		if not eventFlagGet(420) then return end
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
			sleep(4/15)
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		sleep(1/4)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			objSetDir(objIndex, 3)
			objAction(objIndex, 34, false)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetDir(objIndex, 0)
			objAction(objIndex, 33, false)
			sleep(6/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 3)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 1)
		end}
		return
	end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(420) then return end
	if not eventFlagGet(418) then
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
			sleep(4/15)
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		sleep(1/4)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			objSetDir(objIndex, 3)
			objAction(objIndex, 34, false)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetDir(objIndex, 0)
			objAction(objIndex, 33, false)
			sleep(6/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 3)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 1)
		end}
		return
	end
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		objSetDir(objIndex, 3)
		objAction(objIndex, 34, false)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 0)
		objAction(objIndex, 33, false)
		sleep(6/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	sleep(1/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
	end}
end

map.start=||do
	if eventFlagGet(438) then return end

	--_0af493
	eventFlagSet(1110, false)
	deleteObj(16)
	sortObjects()
	objSetVisible(16, false)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(425) and not eventFlagGet(761) then
		eventFlagSet(1110, true)
		createObj(16)
		sortObjects()
		objSetVisible(16, true)
		eventFlagSet(1152, false)
	end

	SetAirshipCharFlags()

	--_0b2379
	if eventFlagGet(125) and not eventFlagGet(157) then
		eventFlagSet(582, false)
		setCharSwitchFlags(0xde)
		if not eventFlagGet(425) then
			createObj(16)
			objSetVisible(16, true)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetPos(objIndex, 56, 13)
				changeLayerPriority(3)
			end}
			eventFlagSet(1152, false)
			if not eventFlagGet(129) then
				eventFlagSet(1138, true)
			end
			if eventFlagGet(129) then
				objScript{objIndex=16, block=true, cb=|objIndex|do
					objSetPos(objIndex, 39, 12)
					objSetDir(objIndex, 2)
				end}
			end
			setCharSwitchFlags(0xde)
			if not eventFlagGet(416) then
				objScript{objIndex=16, block=true, cb=|objIndex|do
					objSetPos(objIndex, 39, 12)
					objSetDir(objIndex, 2)
				end}
				eventFlagSet(1138, false)
			end
		end
		setCharSwitchFlags(0xde)
		if eventFlagGet(425) then
			eventFlagSet(1152, false)
			eventFlagSet(1110, false)
		end
		if eventFlagGet(157) then
			deleteObj(16)
			deleteObj(31)
			sortObjects()
			objSetVisible(16, false)
			objSetVisible(31, false)
		end
	end

	--_0af506
	if eventFlagGet(122) and not eventFlagGet(157) then
		playSong(16)
		setMapAnimationSpeed{tile=0, speed=0}
		setMapAnimationSpeed{tile=1, speed=0}
		setMapAnimationSpeed{tile=2, speed=0}
		setMapAnimationSpeed{tile=3, speed=0}
		setMapAnimationSpeed{tile=4, speed=0}
	else
		playSong(16)
		setMapAnimationSpeed{tile=0, speed=32}
		setMapAnimationSpeed{tile=1, speed=32}
		setMapAnimationSpeed{tile=2, speed=32}
		setMapAnimationSpeed{tile=3, speed=32}
		setMapAnimationSpeed{tile=4, speed=32}
	end
end

map.touch[1]=||do
	if not eventFlagGet(582) then
		if eventFlagGet(94) and not eventFlagGet(112) then
			eventFlagSet(582, false)
			setMap{mapIndex=511, dir=2, pos={0x00, 0x00}}
			if not eventFlagGet(374) then return ReturnWorld() end
		end
		if eventFlagGet(119) and not eventFlagGet(157) then
			eventFlagSet(582, false)
			setMap{mapIndex=511, dir=2, pos={0x00, 0x00}}
			if not eventFlagGet(374) then return ReturnWorld() end
		end
		if eventFlagGet(122) and not eventFlagGet(157) then
			spcInterrupt(0xff0081)
			eventFlagSet(460, false)
			eventFlagSet(582, false)
			setMap{mapIndex=511, dir=2, pos={0x00, 0x00}}
			endScript()
			return
		end
	end
	if not eventFlagGet(437) then
		dialog("\nCan't open or shut during flight", {bottomOfScreen=true})
		eventFlagSet(437, true)
	end
end

map.npc[0]=||do
	if eventFlagGet(93) then
		--_0b1ffd
		if not eventFlagGet(122) then
			dialog"[SETZER]: What's going on?\nThe Empire's becoming paranoid!"
		elseif not eventFlagGet(125) then
			dialog"[SETZER]: I'll have to repair the air ship. Go scout around and let me know what's happening."
		else
			dialog"[SETZER]: Repairs aren't finished yet. You'd better take the boat from Albrook."
		end
	elseif not eventFlagGet(433) then
		if not eventFlagGet(496) then
			eventFlagSet(460, false)
			playSong(144)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(4/15)
				objSetDir(objIndex, 0)
			end}
			dialog"[SETZER]: Phew…\nThe Empire's made me a rich man."
			eventFlagSet(496, true)
		end
		return map.npc[1]()
	end
end

map.npc[1]=||do
	if eventFlagGet(435) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 2)
		end}
	end
	if eventFlagGet(432) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
		end}
	end
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	SetPartyForCharFlag()
	objSetSolid(6, false)

	--_0b1e4d
	CountParty()
	if eventFlagGet(417) then
		objScript{objIndex=6, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
	elseif not eventFlagGet(419) then
		objScript{objIndex=6, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{
			objIndex=eventFlagGet(427) and 11 or 50,
			cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end,
		}
		sleep(1/2)
	elseif not eventFlagGet(427) then
		objSetSolid(51, false)
		objScript{objIndex=6, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 2)
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		objSetSolid(51, true)
	else
		objSetSolid(11, false)
		objScript{objIndex=6, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=11, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 2)
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		objSetSolid(11, true)
	end

	objSetSolid(6, true)

	--_0b1f9f
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[CELES]: Stop thinking of yourself. Many towns and villages have been smashed by the Empire."
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[LOCKE]: The Empire's also totally rotten! It's using magic to enslave the world."
	sleep(3/4)
	setCharSwitchFlags(0xde)
	if eventFlagGet(420) then
		objScript{objIndex=4, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
		end}
		dialog"[EDGAR]: The Empire and my realm were allies…\nuntil recently."
		sleep(1/4)
	end
	if eventFlagGet(421) then
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
		end}
		dialog"[SABIN]: The Empire'll end up owning you!"
		sleep(1/4)
	end
	if eventFlagGet(418) then
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
		end}
		dialog"[CYAN]: …I lost my friends…\nand my family."
	end
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	dialog"[SETZER]: The Empire [PAUSE]…evil…?"
	sleep(1)

	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[CELES]: We all hate the Empire for the same reasons. That's why…[CLEAR][SETZER]: You know…you're even more stunning than Maria.\n[CELES]: ????"
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	if not eventFlagGet(421) then
		for i=1,13 do
			changeSpritePalette{func=4, color=3, intensity=3, 6, 6}
		end
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 1)
		sleep(16/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		sleep(12/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[SETZER]: Enough![CLEAR]If you…\nIf [CELES] becomes my wife, I'll help. Otherwise…"
	if not eventFlagGet(421) then
		for i=1,13 do
			changeSpritePalette{func=1, color=3, intensity=2, 6, 6}
		end
	end
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 2)
		objAction(objIndex, 35, false)
	end}
	dialog"[LOCKE]: WHAT!\nAre you stupid!?"
	sleep(6/4)
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CELES]: We haven't any choice."
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(7/15)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[SETZER]: Yes! It's settled!"
	sleep(1)
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CELES]: But I have conditions…"
	_0b1edb()
	sleep(1/2)
	dialog"We'll decide with a coin toss.[CLEAR]If it's heads, you'll help us. If it's tails, I'll go with you.\nWell, Mr. Gambler…?"
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 29, true)
		sleep(1/15)
		objAction(objIndex, 30, true)
		sleep(2/15)
		objAction(objIndex, 29, true)
		sleep(1/15)
		objAction(objIndex, 30, true)
		objSetDir(objIndex, 1)
	end}
	dialog"[SETZER]: Oho! Fine!\nI accept!"
	dialog"[LOCKE]: Listen to yourself!\n[CELES]…you can't become his wife! You just can't!"
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	setCharSwitchFlags(0xde)
	if eventFlagGet(418) then
		sleep(1/2)
		objScript{objIndex=2, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=6, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 1)
		end}
		dialog"[CYAN]: That man uses people…"
	end
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
		objAction(objIndex, 33, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=1, cb=|objIndex|do
		sleep(6/15)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CELES]: Ready?"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	spcInterrupt(0x321481)
	sleep(1)
	setFixedColorMathSub(3, 1, 3)
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 19, false)
		sleep(16/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 34, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(1111, true)
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	objSetSolid(17, false)
	playSound(141)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	playSound(141)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
	end}
	playSound(141)
	sleep(1)
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	setFixedColorMathAdd(3, 1, 3)
	sleep(5/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		sleep(12/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CELES]: I win!\nNow, honor your part of the bargain!"
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objSetVisible(17, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		sleep(8/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objAction(objIndex, 9, true)
	end}
	spcInterrupt(0xff1e81)
	objSetSolid(16, true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		sleep(4/15)
		objAction(objIndex, 34, true)
		sleep(12/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[SETZER]: How…unusual!\nA coin with identical sides…!"
	if eventFlagGet(421) and eventFlagGet(420) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			sleep(12/15)
			objAction(objIndex, 34, false)
		end}
		dialog"[SABIN]: That coin…!? [PAUSE]\nBIG BROTHER!!! Don't tell me…!"
	end
	objWaitFor(4)
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[CELES]: I think you've been hustled, Mr. Gambler."
	if eventFlagGet(421) and eventFlagGet(420) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	dialog"[SETZER]: Ha!\nHow low can you get?!\nI love it![CLEAR]All right, I'll help you.\nNothing to lose but my life."
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 10, 10)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(17, true)
	objSetSolid(17, false)
	playSound(141)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	playSound(141)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
	end}
	playSound(141)
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	dialog"My life is a chip in your pile! Ante up!"
	eventFlagSet(93, true)
	eventFlagSet(460, true)
	sleep(1)
	fadeOut(8)
	waitForFade()
	eventFlagSet(1111, false)
	deleteObj(17)
	fadeOutSong(192)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(1113, true)
	setMap{mapIndex=6, dir=3, pos={0x17, 0x06}, noFadeIn=true, async=true}

	--_0b22bb
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 6)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 6)
	end}
	SetPartyForCharFlag()
	partySetChars(1, 6, 255, 255)
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 22, 5)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 13, 4)
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetPos(objIndex, 15, 4)
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 7)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)

	--_0b2290
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
	end
	for i=1,5 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 96, 99}
	end
	for i=1,4 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 100, 102}
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 103, 105}
	end
	for i=1,2 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 106, 108}
	end
	for i=1,1 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 109, 111}
	end

	fadeIn(8)
	waitForFade()
	objScript{objIndex=51, cb=|objIndex|do
		sleep(48/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	dialog("[LOCKE]: This unwieldy-looking ship really moves! Could it crash?", {bottomOfScreen=true})
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 17, 8)
		objSetSpeed(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 32, false)
		sleep(12/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(16/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[SETZER]: When things fall, they fall! [PAUSE]It's all a matter of fate.", {bottomOfScreen=true})
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[LOCKE]: This ship's going to stick out like a sore thumb. Better land some distance away.[CLEAR][SETZER]: Right.\nI'll wait on board in case of an emergency.", {bottomOfScreen=true})
	objWaitFor(6)
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 5)
	end}
	fadeOut(4)
	waitForFade()
	objWaitFor(48)
	fadeOutSong(64)
	eventFlagSet(1113, false)
	setScreenLocked(false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	sleep(6/4)
	playSong(27)
	eventFlagSet(94, true)	-- SouthernContinent_Landed
	eventFlagSet(441, true)	-- airshipIsVisible
	eventFlagSet(442, true)	-- airshipIsOnGround
	eventFlagSet(582, false)
	eventFlagSet(460, true)	-- songOverride
	setParentMap{mapIndex=0, dir=2, pos={137, 203}}
	setMap{mapIndex=0, dir=2, pos={0x8c, 0xcb}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		airshipSetPos(137, 202)
		showVectorApproach()
		eventFlagSet(460, false)
	end}
	setMap{mapIndex=0, dir=2, pos={0x89, 0xcb}, async=true}
	endScript()
end

map.npc[3]=||do
	openShopMenu(46)
end
map.npc[2]=||do
	dialog"G'ho! Customers!\nNeed any refreshment?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(assert(map.npc[20]), assert(Return))
end
map.npc[20]=||do
	createObj(36)
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetPos(objIndex, 5, 31)
	end}
	sortObjects()
	objSetSolid(36, false)
	objSetVisible(36, true)
	objScript{objIndex=36, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	playSound(30)
	flashScreenColor(128)
	sleep(6/4)
	objStatusAnd(49, 0x4008)
	objStatusAnd(50, 0x4008)
	objStatusAnd(51, 0x4008)
	objStatusAnd(52, 0x4008)
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objIncMP(49, math.huge)
	objIncMP(50, math.huge)
	objIncMP(51, math.huge)
	objIncMP(52, math.huge)
	deleteObj(36)
	sortObjects()
	objSetVisible(36, false)
end

map.touch[0]=map.npc[4]:=||do
	if not eventFlagGet(125) or eventFlagGet(157) or eventFlagGet(129) then return end
	setCharSwitchFlags(0xde)
	if eventFlagGet(425) then return end
	if not eventFlagGet(416) then return end
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(20)
	for i=1,2 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		playSound(71)
	end
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/4)
		playSound(150)
	end
	sleep(3/4)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(12/15)
		objSetDir(objIndex, 2)
	end}
	playSound(74)
	dialog("CID: Wow, what a ship!\n[SETZER]: That landing really messed up the engine. It'll take a while to fix…", {bottomOfScreen=true})
	objWaitFor(16)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
		sleep(4/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 58, 13)
	end}
	objSetVisible(16, true)
	sleep(1/2)
	playSound(71)
	dialog("CID: I'll help.\nNo machine can stump me!", {bottomOfScreen=true})
	playSound(71)
	sleep(1/2)
	playSound(74)
	dialog("[SETZER]: Don't touch anything!", {bottomOfScreen=true})
	for i=1,2 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/4)
		playSound(150)
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 56, 13)
		objAction(objIndex, 9, false)
	end}
	objSetVisible(16, true)
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	for i=1,5 do
		playSound(150)
		sleep(1/4)
	end
	dialog("CID: Go kill time in the casino! I can speed this crate up!", {bottomOfScreen=true})
	objWaitFor(16)
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objAction(objIndex, 32, false)
		sleep(1/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objAction(objIndex, 24, false)
	end}
	dialog("[SETZER]: ……\nYou little…!!\nGet outta my sight!", {bottomOfScreen=true})
	objWaitFor(16)
	objSetSolid(20, false)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	_0b0e1c()
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(1138, false)
	dialog("CID: But I could really make this thing hum…!", {bottomOfScreen=true})
	objWaitFor(20)
	deleteObj(20)
	sortObjects()
	for i=1,3 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		playSound(71)
	end
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	playSound(74)
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/4)
		playSound(150)
	end
	partySetChars(0, 1, 255, 255)
	SetPartyForCharFlag()
	_0b0e1c()
	objSetVisible(51, false)
	objSetVisible(52, false)
	objSetVisible(1, true)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 2)
	end}
	playSound(74)
	sleep(1/2)
	for i=1,6 do
		playSound(150)
		sleep(1/4)
	end
	objScript{objIndex=0, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(1/15)
		objAction(objIndex, 9, false)
	end}
	dialog"[TERRA]: You love this ship, more than anything, huh?[CLEAR][SETZER]: Actually, when I was young there was something I was mad about…"
	for i=1,2 do
		sleep(1/2)
		playSound(71)
	end
	dialog"[TERRA]: …huh?"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[SETZER]: In my youth I dreamed of having the world's fastest airship."
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[TERRA]: You mean……[CLEAR][SETZER]: At that time there was a young girl who piloted the Falcon, the fastest vessel ever made.[CLEAR]Sometimes we were the worst of rivals…but other times we were the best of friends.[CLEAR]We always egged each other on to go faster and higher. When she disappeared along with her ship…[CLEAR]I felt like I lost my spirit."
	sleep(6/4)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[SETZER]: …\nPoor Daryl…"
	fadeOut(8)
	waitForFade()
	_0b0e1c()
	updateParty()
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(1110, false)
	eventFlagSet(130, true)
	eventFlagSet(129, true)
	eventFlagSet(582, false)
	setMap{mapIndex=7, dir=1, pos={0x2b, 0x39}, async=true}
end

map.npc[6]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[TERRA]: …the Espers…\nSomething happened…"
	else
		dialog"[TERRA]: I'm all right.\nI'm sure peace is within our grasp!"
	end
	ChangePartyPrompt()
end
map.npc[7]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[LOCKE]: I'm sure the Espers were headed for Vector…"
	else
		dialog"[LOCKE]: I can't believe we played a major role in it all!"
	end
	ChangePartyPrompt()
end
map.npc[8]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[CYAN]: I could feel the warrior spirits of those Espers!"
	else
		dialog"[CYAN]: The Empire deserves the worst!"
	end
	ChangePartyPrompt()
end -- return
map.npc[9]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[SHADOW]: I think Kefka's out for General Leo's hide!"
	else
		dialog"[SHADOW]: ……\nWhy am I here.? [PAUSE]\nFor the money, I guess."
	end
	ChangePartyPrompt()
end -- return
map.npc[10]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[EDGAR]: Somehow we need to tap in to the power of those Espers…"
	else
		dialog"[EDGAR]: We can't be smug. We must be thinking of our strategy."
	end
	ChangePartyPrompt()
end -- return
map.npc[11]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[SABIN]: Let's see what's become of the Empire! Hurry!"
	else
		dialog"[SABIN]: Let me at the Empire!"
	end
	ChangePartyPrompt()
end -- return
map.npc[12]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[CELES]: Kefka's sure to come up with another demented plan. We need to do something FAST!"
	else
		dialog"[CELES]: I was one of the Empire's generals, but I still know evil when I see it."
	end
	ChangePartyPrompt()
end -- return
map.npc[13]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[STRAGO]: …I've never seen anyone so sleazy as Kefka."
	else
		dialog"[STRAGO]: In all my travels, and in all my years…"
	end
	ChangePartyPrompt()
end -- return
map.npc[14]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[RELM]: I'm sure those Espers are all very kind!"
	else
		dialog"[RELM]: I know.\nLet me draw their portraits!"
	end
	ChangePartyPrompt()
end -- return
map.npc[15]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[SETZER]: Urghh!\nFor the time being, I don't own the skies…"
	else
		dialog"[SETZER]: What's the most important thing in life?\nBeing free of obligations![CLEAR]Otherwise, you lose the ability to gamble."
	end
	ChangePartyPrompt()
end -- return
map.npc[16]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[MOG]: …puuh…"
	else
		dialog"[MOG]: Kupoppo!!"
	end
	ChangePartyPrompt()
end -- return
map.npc[17]=||do
	if eventFlagGet(122) and not eventFlagGet(125) then
		dialog"[GAU]: …ooh…\n[GAU]…high place.\nNot good…don't like."
	else
		dialog"[GAU]: [GAU] become stronger on the Veldt."
	end
	ChangePartyPrompt()
end -- return
map.npc[18]=||do
	dialog"[GOGO]: ……"
	ChangePartyPrompt()
end
map.npc[19]=||do
	dialog"[UMARO]: Uhhhh…"
	ChangePartyPrompt()
end

-- also map12_npc14, map189_npc8
map.npc[21]=||do
	dialog"Unequip some party members?\n[PROMPT] Those not now in your party.\n[PROMPT] All members.\n[PROMPT] Don't do a thing!"
	return callForDialogResult(
		||do
			setUserControl(false)
			playSound(79)
			sleep(1/2)
			playSound(79)
			sleep(1/2)
			for _,i in ipairs{
				0,1,4,5,2,11,6,9,7,8,3,10, --12
			} do
				setCharSwitchFlags(0xe1)
				if eventFlagGet(416+i) then
					setCharSwitchFlags(0xde)
					if not eventFlagGet(416+i) then
						objUnequipAll(i)
					end
				end
			end

			-- weird that for the last one they 'return' early
			-- ... which would skip the sleep(1/2) & setUserControl(true) ...
			setCharSwitchFlags(0xe1)
			if not eventFlagGet(428) then return end
			setCharSwitchFlags(0xde)
			if eventFlagGet(428) then return end
			objUnequipAll(12)

			sleep(1/2)
			setUserControl(true)
		end,
		||do
			setUserControl(false)
			playSound(79)
			sleep(1/2)
			playSound(79)
			sleep(1/2)

			for _,i in ipairs{
				0,1,4,5,2,11,6,9,7,8,3,10, --12
			} do
				setCharSwitchFlags(0xe1)
				if eventFlagGet(416+i) then
					objUnequipAll(i)
				end
			end

			-- same as above for #12...
			setCharSwitchFlags(0xe1)
			if not eventFlagGet(428) then return end
			objUnequipAll(12)
			sleep(1/2)
			setUserControl(true)
		end,
		assert(Return)
	)
end

return map
