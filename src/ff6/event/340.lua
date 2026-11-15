local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map340_ ----------------
-- Thamasa: Exterior (WoB)

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local Return = commonEvents!.Return
local DogBark = commonEvents!.DogBark

map.npc[2] = DogBark
map.npc[19] = DogBark

-- also map344_npc5
map.npc[17]=||do
	if math.random() < 7/8 then
		dialog"GUNGHO: Everything okay?"
	else
		dialog"GUNGHO: Hidon's appeared at Ebot's Rock again!"
		eventFlagSet(1374, true)
	end
end

-- also map344_npc1
map.npc[8]=||do
	dialog"\n    Locked…"
end

-- also map344_npc6
map.npc[18]=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	if eventFlagGet(218) then
		dialog("After the end of the world,\nI awoke all alone in Doma Castle.[CLEAR]When I would try to sleep there, demons would come for me. Oh! I don't want to remember that!", {bottomOfScreen=true})
		return
	end
	dialog("During the past year I've traveled the world over.[CLEAR]Wanna hear some of my stories?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			dialog("North of the Veldt is a small, triangular island.", {bottomOfScreen=true})
			eventFlagSet(460, true)
			fadeOut(4)
			waitForFade()
			setMap{mapIndex=1, dir=2, pos={0xcb, 0x60}, vehicle=1, async=true}
			vehicleScript{cb=|objIndex|do
				objSetVisible(objIndex, false)
				miniMapVisible = false
				changeCameraDir(330)
				changeMoveDir(330)
				vehicleMove(32, 48)
				sleep(8/60)
				vehicleMove(4, 16)
				sleep(48/60)
				vehicleMove(2, 32)
				vehicleMove(8, 48)
				sleep(32/60)
			end}
			setMap{mapIndex=344, zUpper=true, dir=0, pos={0x0a, 0x16}, noFadeIn=true, useStartEvent=true}
			fadeIn(4)
			waitForFade()
			eventFlagSet(460, false)
			sleep(1/2)
			dialog("The island is home to a monster that could suck up an entire ocean.[CLEAR]What do you suppose might happen if it sucked you inside? That much I don't know!", {bottomOfScreen=true})
		end,
		assert(Return)
	)
end

map.npc[12]=||do
	if eventFlagGet(376) then
		dialog("GUNGHO: What a buffoon!!", {bottomOfScreen=true})
		return
	end
	dialog("I am Gungho.\nWarrior extraordinaire from the town of Thamasa.", {bottomOfScreen=true})
	if not eventFlagGet(164) then
		dialog("First time I've been back in a while, and the village looks trashed.\nWhat on earth happened?", {bottomOfScreen=true})
	end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(423) then
		dialog("I've got [STRAGO] on my side now, but what a monumental bag of hot air!", {bottomOfScreen=true})
		dialog("When you were younger you hunted Hidon, the legendary monster. But you quit before you found it…", {bottomOfScreen=true})
		return
	end
	--_0b77e8
	MoveToFaceUpAtNPC()
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objSetVisible(7, true)
	PartySetNotSolid()
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	dialog("[STRAGO]: G…Gungho?!", {bottomOfScreen=true})
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("GUNGHO: Is that you,\n[STRAGO]?\nHave you come back to hunt Hidon?", {bottomOfScreen=true})
	objScript{objIndex=7, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 2)
		sleep(7/15)
		objAction(objIndex, 32, false)
		sleep(16/15)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(8/15)
	end}
	dialog("GUNGHO: He'll never change.\nThat's who he is!", {bottomOfScreen=true})
	dialog("When you were younger you hunted Hidon, the legendary monster. But you quit before you found it…", {bottomOfScreen=true})
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(8/15)
		objAction(objIndex, 34, true)
	end}
	dialog("[STRAGO]: I didn't really quit![CLEAR]It's just that, well, the monster lives only on Ebot's Rock, which has been submerged for some time.[CLEAR]GUNGHO: You never could give me an honest answer.", {bottomOfScreen=true})
	objScript{objIndex=7, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 2)
		sleep(16/15)
		objAction(objIndex, 32, false)
		sleep(16/15)
	end}
	dialog("GUNGHO: What a buffoon!!", {bottomOfScreen=true})
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
	end}
	eventFlagSet(376, true)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
end

-- also map344_start
map.start=||do
	setMapLayer{layer=2, x=54, y=17, w=1, h=1, data={34}}
	setMapLayer{layer=1, x=50, y=18, w=2, h=7, data={2, 2, 2, 2, 2, 2, 61, 61, 240, 240, 240, 59, 240, 240}}
	setMapLayer{layer=2, x=50, y=18, w=2, h=7, data={207, 174, 159, 190, 201, 205, 153, 157, 169, 173, 185, 189, 201, 201}}
	refreshMapLayerChanges()
	if eventFlagGet(164) then return end
	playSong(29)
end

-- also map344_touch0
map.touch[0]=||do
	if not eventFlagGet(436) or not eventFlagGet(432) then return end
	dialog("General Leo…", {bottomOfScreen=true})
end

-- also map344_npc2
map.npc[9]=||do
	if not eventFlagGet(164) then
		dialog"Curse the Empire…Curse Kefka!"
	elseif not eventFlagGet(415) then
		dialog"I saw a monster floating in the sky! It looked just like a fish."
	elseif not eventFlagGet(163) then
		dialog"If you're looking for the man dressed all in black, he left for the colosseum."
	else
		dialog"One day, a man working for an aristocrat in Jidoor came and took that young woman back with him!"
		eventFlagSet(1392, true)
	end
end

-- also map344_npc3
map.npc[10]=||do
	if eventFlagGet(164) then
		dialog"All the fun places are gone now."
	else
		dialog"It hurts…"
	end
end

-- also map344_npc4
map.npc[11]=||do
	if eventFlagGet(164) then
		dialog"For the first time in 50 years, Ebot's Rock is above water!\nHead north of town if you want to see it."
	else
		dialog"The Espers…are they all…?"
	end
end

return map
