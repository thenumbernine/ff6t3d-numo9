local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map120_ ----------------
-- Doma Castle: Exterior (Imperial Siege)

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local _0acfbd = commonEvents!._0acfbd

map.start=||do
	setMapAnimationSpeed{tile=0, speed=0}
	setMapAnimationSpeed{tile=1, speed=0}
	setMapAnimationSpeed{tile=2, speed=0}
	setMapAnimationSpeed{tile=3, speed=0}
	setMapAnimationSpeed{tile=4, speed=0}
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	dialog"[CYAN]: Thou musn't give up the fight!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
end
map.npc[12]=map.npc[13]:=||do
	dialog"DOMA SENTRY: Sir [CYAN]!\nLet their commander have it!"
end
map.touch[3]=map.touch[4]:=map.touch[5]:=||do
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"DOMA SENTRY: Sir [CYAN]!\nLet their commander have it!"
	objScript{objIndex=29, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end
map.npc[0]=||do
	dialog"[CYAN]: I am [CYAN],\nretainer to the King of Doma.\nI am your worst nightmare."
	eventBattle{eventBattleOptionsIndex=46, background=63}
	PostBattle()
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 29, 50)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 40, 50)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 36, 53)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 28, 51)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 42, 52)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 38, 50)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 26, 50)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 25, 51)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	fadeIn(4)
	waitForFade()
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog"TROOPER: The general's been defeated! Run!!!"
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	sleep(1/4)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 7)
		objMove(objIndex, 2, 5)
		objSetDir(objIndex, 3)
		objAction(objIndex, 31, false)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 6)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(32/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(32/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(37/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[CYAN]: Walled up in there, we can wait out our enemy!"
	for i=1,2 do
		objScript{objIndex=28, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
			sleep(2/15)
		end}
		objScript{objIndex=29, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
			sleep(2/15)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
	end
	_0acfbd()
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	objSetVisible(25, false)
	objSetVisible(26, false)
	objSetVisible(27, false)
	eventFlagSet(460, false)
	fadeOut(4)
	waitForFade()
	sleep(5/4)

	--_0b0bc4
	if eventFlagGet(755) then
		createObj(3)
		charSetParty(3, 1)
	end
	createObj(5)
	charSetParty(5, 1)
	charSetParty(2, 0)
	deleteObj(2)
	sortObjects()
	updateParty()
	waitForFade()
	sleep(1/4)
	setMap{mapIndex=117, dir=2, pos={0x24, 0x02}, noFadeIn=true, useStartEvent=true, async=true}
	fadeIn(8)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	setUserControl(true)
end

map.npc[1]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(17, false)
end
map.npc[2]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(18, false)
end
map.npc[3]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(19, false)
end
map.npc[4]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(20, false)
end
map.npc[5]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(21, false)
end
map.npc[6]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(22, false)
end
map.npc[7]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(23, false)
end
map.npc[8]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(24, false)
end
map.npc[9]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(25, false)
end
map.npc[10]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(26, false)
end
map.npc[11]=||do
	eventBattle{eventBattleOptionsIndex=43, background=63}
	PostBattle()
	fadeIn(4)
	objSetVisible(27, false)
end

return map
