local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map219_ ----------------
-- Esper World: Interior

local commonEvents = require 'ff6.event.common'
local MoveToFaceLeftAtNPC = commonEvents!.MoveToFaceLeftAtNPC
local MoveToFaceDownAtNPC = commonEvents!.MoveToFaceDownAtNPC
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local Return = commonEvents!.Return

local _0a9eaa = require 'ff6.event.esperville'!._0a9eaa

map.npc[2]=||do
	if eventFlagGet(279) then
		--_0a9dcb
		dialog"Madonna took [TERRA] to the gate!"
	elseif eventFlagGet(278) then
		--_0a9d88
		MoveToFaceDownAtNPC()
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		dialog("ESPER: This is all because of that human girl![CLEAR]MADUIN: Nonsense![CLEAR]ESPER: I'm sure she helped the others find us!", {bottomOfScreen=true})
		objScript{objIndex=18, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 3)
			objSetDir(objIndex, 3)
		end}
		dialog("MADUIN: Get a grip on yourself![CLEAR]ESPER: No! She's one of them!\nSoon she'll be wearing our hide!", {bottomOfScreen=true})
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 5)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 3)
			objSetVisible(objIndex, false)
		end}
		objSetVisible(21, false)
		sortObjects()
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"MADUIN: Urghhh!"
		eventFlagSet(858, false)
		eventFlagSet(859, false)
		eventFlagSet(279, true)
		eventFlagSet(860, true)
		eventFlagSet(829, false)
		eventFlagSet(823, false)
		eventFlagSet(861, true)
	elseif eventFlagGet(111) then
		--_0a9d84
		dialog"It's dangerous out there!"
	elseif eventFlagGet(110) then
		_0a9eaa()
	else
		dialog"She's pretty weak.\nBetter let her rest for a moment."
	end
end

map.npc[3]=||do
	if eventFlagGet(111) then
		--_0a9de3
		MoveToFaceLeftAtNPC()
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"ELDER: We've no choice…\nWe must do what we've been avoiding…[CLEAR]MADUIN: You mean…\nthe magic barrier?"
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 3)
		end}
		dialog"ELDER: Here's the plan. We'll cause a tempest that'll sweep all the nasty creatures out of our realm.[CLEAR]Then we'll seal the gate…\nI am the last of our kind able to cast this magical seal."
		objScript{objIndex=17, cb=|objIndex|do
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 6)
			objMove(objIndex, 3, 3)
		end}
		sleep(3/4)
		dialog"MADUIN: But in your state, you might just…[CLEAR]ELDER: Pass away…\nbut at least we will finally be safe.\nMADUIN: Madonna……"
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(2)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(3/4)
		fadeOutSong(64)
		dialog"MADONNA: I, for one, will not miss the other side."
		sleep(2)
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1)
		dialog"ELDER: Let's do it.\nWe have no other choice."
		playSong(28)
		objScript{objIndex=18, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objMove(objIndex, 1, 3)
			objMove(objIndex, 0, 6)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			changeLayerPriority(0)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 4)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		eventFlagSet(278, true)
		eventFlagSet(827, false)
	elseif eventFlagGet(108) then
		--_0a9ddf
		dialog"ELDER: Did I hear there was a human here?[CLEAR]MADUIN: Probably…\n…wandered in here by mistake."
	else
		dialog"ELDER: This evening is an ill omen…"
	end
end

map.npc[4]=||do
	if eventFlagGet(279) then
		dialog"Madonna took [TERRA] to the gate!"
	elseif eventFlagGet(111) then
		dialog"Soon the humans will arrive!"
	elseif eventFlagGet(108) then
		dialog"You'd better do away with it. Humans and Espers are incompatible…"
	else
		dialog"You okay, Maduin?"
	end
end

map.npc[6]=||do
	if eventFlagGet(108) then
		dialog"Everyone here's feeling uneasy."
	else
		dialog"You're the Gate Keeper, Maduin?"
	end
end

map.npc[7]=||do
	if eventFlagGet(108) then
		dialog"The link between worlds has surely weakened over the past 1000 years."
	else
		dialog"Strong winds…\nBe careful, Maduin."
	end
end

-- also map231_npc24, map233_npc24, map235_npc14
map.npc[8]=||do
	if eventFlagGet(108) then
		dialog"Do you even know what you've done?"
	else
		dialog"You okay Maduin?"
	end
end

map.npc[0]=||do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
	end}
	MoveToFaceUpAtNPC()
	dialog"MADUIN: Did I awaken you?"
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	objWaitFor(48)
	sleep(6/4)
	dialog"GIRL: You're…an Esper?\nWhat's that pendant for?"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	dialog"MADUIN: It's…yours now!\nIt helps protect the Esper World.[CLEAR]GIRL: Esper World…\nBoy, did I take the low road or what?[CLEAR]MADUIN: The Esper folk are pretty upset, you being a human and all…[CLEAR]GIRL: You the one who…saved me?"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
	end}
	dialog"ESPER: I am Maduin.\nI tired living in the human world…[CLEAR]That world is filled with desire, greed and loathing. It's highly infectious…"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"MADUIN: Are humans and Espers\ntruly…so different?"
	dialog"MADONNA: So…I'm an example of the evil in this world, huh?\nMADUIN: No, I mean…"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"MADONNA: I'll return to my world tomorrow!\nMADUIN: You'll need a guide."
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 50)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	sleep(10/4)
	fadeOut(4)
	eventFlagSet(110, true)
	eventFlagSet(825, false)
	eventFlagSet(827, false)
	eventFlagSet(830, true)
	waitForFade()
	setMap{mapIndex=219, zUpper=true, dir=2, pos={0x1f, 0x0a}, noFadeIn=true, async=true}
	setScreenLocked(false)
	fadeIn(4)
	waitForFade()
end

map.npc[1]=||do
	dialog"MADONNA: [TERRA]'s all right."
end

--map.start=Return

return map
