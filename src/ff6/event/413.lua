local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map413_ ----------------
-- Colosseum

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local _0acfbd = commonEvents!._0acfbd
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty

-- only 413
local _0b7972=||do
	fadeIn(4)
	waitForFade()
end

map.npc[8]=||do
	if math.random() < .5 then
		dialog"This is my colosseum.[CLEAR]Finally, the whole world is at war! I'm so happy!\nAnd I owe it all to Kefka!"
	else
		dialog"Ultros is your receptionist?[CLEAR]He couldn't pay his debt, so I put him to work!\nI figure he'll be here about another 100 years."
	end
end

map.npc[2]=||do
	dialog("400 GP per night.\nWanna rest?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			takeGP(400)
			if eventFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 4)
				objMove(objIndex, 0, 2)
			end}
			playSound(44)
			setMapLayer{layer=1, x=48, y=14, w=1, h=2, data={6, 22}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 8)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 4)
				objSetDir(objIndex, 2)
			end}
			InnNormal()
			setMap{mapIndex=413, zUpper=true, dir=2, pos={0x34, 0x07}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 54, 5)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
		end,
		assert(Return)
	)
end
map.npc[3]=||do
	dialog("Creatures from all over the world come here to compete.", {bottomOfScreen=true})
end
map.npc[4]=||do
	dialog"Get a load of the crowds!"
end
map.npc[5]=||do
	if not eventFlagGet(495) then return map.npc[4]() end
	dialog"There's some guy here who's dressed all in black!\nHe's looking for a blade known as the Striker…"
end
map.npc[10]=||do
	dialog"The more precious the item wagered, the better your prize will be!"
end
map.npc[7]=||do
	dialog"Battles at the colosseum are one-on-one."
end
map.npc[12]=map.npc[13]:=||do
	dialog"This is Dragon's Neck Colosseum. Champions from all over the world come here to fight for prizes."
end
map.npc[9]=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"Care to fight in the colosseum?\n[PROMPT](With pleasure.)\n[PROMPT](No thanks.)\n[PROMPT](Explanation, please!)"
	return callForDialogResult(
		||do
			fadeOut(8)
			waitForFade()
			openColosseumMenu()
			if not eventFlagGet(494) then
				return _0b7972()
			end
			if not eventFlagGet(495) then
				--_0b796c
				colosseumBattle()
				return _0b7972()
			end
			colosseumBattle()
			if not eventFlagGet(415) or eventFlagGet(755) or not eventFlagGet(699) then
				return _0b7972()
			end
			setScreenLocked(true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 3)
			end}
			eventFlagSet(1527, true)
			createObj(27)
			sortObjects()
			objSetVisible(27, true)
			fadeIn(4)
			waitForFade()
			eventFlagSet(1366, false)
			eventFlagSet(1371, false)
			sleep(5/4)
			dialog("“What're you doing here?”\n[SHADOW]: The only thing I know how to do is fight…", {async=true})
			sleep(3/4)
			for i=1,2 do
				objScript{objIndex=27, block=true, cb=|objIndex|do
					objAction(objIndex, 36, false)
				end}
				objScript{objIndex=27, block=true, cb=|objIndex|do
					objAction(objIndex, 37, false)
				end}
			end--for
			waitForDialogWindow()
			sleep(1)
			objScript{objIndex=27, cb=|objIndex|do
				objAction(objIndex, 35, false)
				sleep(4/15)
				objSetDir(objIndex, 1)
			end}
			dialog"“Why not come with us?”\n[SHADOW]: Well…"
			objWaitFor(27)
			sleep(3/4)
			objSetSolid(27, false)
			objSetSolid(49, false)
			dialog"[SHADOW]: First I need to see how far I can get here…"
			objScript{objIndex=27, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=49, cb=|objIndex|do
				objMove(objIndex, 3, 1)
			end}
			objWaitFor(27)
			objWaitFor(49)
			objSetVisible(27, false)
			deleteObj(27)
			sortObjects()
			eventFlagSet(495, false)
			CountParty()
			if not eventFlagGet(419) then
				createObj(3)
				charSetParty(3, 1)
				sortObjects()
			end
			--_0b7954
			objSetFullHPMP(3)
			objStatusOr(3, 0x4000)
			eventFlagSet(755, true)
			_0acfbd()
			objSetSolid(27, true)
			objSetSolid(49, true)
			eventFlagSet(1527, false)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			setScreenLocked(false)
		end,
		assert(Return),
		||do
			dialog"We fight for items, etc. here. First choose the thing you want to wager.[CLEAR]Next, your opponent will appear. Choose someone from your party to fight this opponent.[CLEAR]A one-on-one auto-battle will then take place. The item you wagered covers your participation fee.[CLEAR]If you win, you'll be rewarded with an even better item! That's all there is to it!"
		end
	)
end

map.npc[1]=||do
	dialog("ULTROS: Look at me!\nI'm a receptionist!\nG'fa, ha, ha![CLEAR]Now, you'd better watch what ya bet, or master Chupon'll just come and take it from ya!", {bottomOfScreen=true})
end
map.npc[6]=||do
	dialog"SIGFRIED: Someone's been pretending to be me!\nDon't be fooled!"
end
map.npc[0]=||do
	dialog"I'm an Imperial Trooper! [PAUSE]\nProbably, the last of 'em…\nI have some valuable information for you![CLEAR]“Talk to the Emperor twice.”\nUse this when you've found the place where the Emperor hid a secret treasure."
end

return map
