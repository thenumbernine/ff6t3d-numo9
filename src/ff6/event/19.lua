local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map19_ ----------------
-- Narshe South Exterior Intro

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

--_0c9b1d:
map.touch[0]=||do
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0)	-- terra (what happened to vicks and wedge?)
						-- or maybe when script is done, we restore the party to the char party flags?
						-- then that means partySetChars shouldn't modify those flags?????!??L!JW?KLEJWLK
	objSetVisible(0, true)
	sortObjects()
	createObj(14)
	createObj(15)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 50)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 50)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"WEDGE: The Esper's gotta be in here.\nMove out!"
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(6/15)
		objMove(objIndex, 0, 1)
	end}
	objSetSolid(14, true)
	objSetSolid(15, true)
end

--_0c9b71:
map.touch[1]=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards1) then return end
	createObj(16)
	createObj(17)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 37, 32)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 39, 32)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	dialog("GUARD: Imperial Magitek Armor?\nNot even Narshe's safe anymore!", {bottomOfScreen=true})
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 3)
	end}
	eventBattle{eventBattleOptionsIndex=1, background=63}
	PostBattle()
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards1, true)
	setUserControl(true)
end

--_0c9bb3:
map.touch[2]=map.touch[3]:=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards2) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	createObj(16)
	createObj(18)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 30)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 31)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, true)
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	dialog("GUARD: Machine-riding,\nself-important swine!\nTake this!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	playSound(151)
	sleep(1/4)
	playSound(151)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	eventBattle{eventBattleOptionsIndex=0, background=63}
	PostBattle()
	objSetVisible(18, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	mapFlagSet(mapFlagIndex.NarsheGuards2, true)
	setUserControl(true)
end

--_0c9c08:
map.touch[4]=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards3) then return end
	createObj(16)	-- getObj(16) <-> npcs[0]
	createObj(17)
	createObj(18)
	createObj(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 20)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 20)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 7)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
	end}
	dialog"GUARD: Narshe's freedom depends on us!"
	sleep(1/2)
	playSound(151)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	eventBattle{eventBattleOptionsIndex=2, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	sortObjects()
	fadeIn()
	waitForFade()
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
	end}
	eventBattle{eventBattleOptionsIndex=1, background=63}
	PostBattle()
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards3, true)
	setUserControl(true)
end

--_0c9c94:
map.touch[5]=||do
	if mapFlagGet(mapFlagIndex.NarsheGuards4) then return end
	createObj(16)
	createObj(17)
	createObj(18)
	createObj(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 9)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 10)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 24)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 38, 25)
		objSetDir(objIndex, 0)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"GUARD: We've got 'em trapped, now!"
	playSound(151)
	sleep(1/4)
	playSound(151)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	eventBattle{eventBattleOptionsIndex=3, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	mapFlagSet(mapFlagIndex.NarsheGuards4, true)
	setUserControl(true)
end

return map
