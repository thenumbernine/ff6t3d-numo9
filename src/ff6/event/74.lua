local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map74_ ----------------
-- South Figaro: Exterior (WoR)

map.npc[1]=||do
	dialog"Souvenir of the Empire, anyone?!"
end
map.npc[2]=||do
	dialog"We're storming Figaro Castle! That treasure's rightfully ours!"
end
map.npc[3]=map.npc[4]:=||do
	dialog"We mustn't rest now!\nWe have to start rebuilding!"
end
map.npc[5]=||do
	dialog"We may be thieves, but at least we have goals in life!"
end
map.npc[6]=||do
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	dialog"For each life lost, a new one arrives to fill the void![CLEAR]Okay!\nNothing's gonna stop us!"
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(891, false)
end
map.npc[7]=||do
	if eventFlagGet(891) then return end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
	end}
	dialog"Oh…!\nThat person!"
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(892, false)
end
map.npc[8]=||do
	dialog"Whoa!\nAm I dizzy!"
end
map.npc[9]=||do
	dialog"If the “Light of Judgment” should burn our town down 100 times, we'll rebuild it 100 times!"
end
map.npc[10]=||do
	dialog"Did you hear that Duncan's alive? His wife said so!"
end
map.npc[11]=||do
	if not eventFlagGet(894) then
		dialog"The thieves have all left town!"
	else
		dialog"The boss of these thieves is on the second floor."
	end
end
map.start=||do
	if eventFlagGet(438) then return end
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
		until false
	end}
end

return map
