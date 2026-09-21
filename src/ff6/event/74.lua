return |env|do setfenv(1, env)
---------------- map74_ ----------------
-- South Figaro: Exterior (WoR)

map74_npc1=||do
	dialog"Souvenir of the Empire, anyone?!"
end
map74_npc2=||do
	dialog"We're storming Figaro Castle! That treasure's rightfully ours!"
end
map74_npc3=map74_npc4:=||do
	dialog"We mustn't rest now!\nWe have to start rebuilding!"
end
map74_npc5=||do
	dialog"We may be thieves, but at least we have goals in life!"
end
map74_npc6=||do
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
	mapFlagSet(891, false)
end
map74_npc7=||do
	if mapFlagGet(891) then return end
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
	mapFlagSet(892, false)
end
map74_npc8=||do
	dialog"Whoa!\nAm I dizzy!"
end
map74_npc9=||do
	dialog"If the “Light of Judgment” should burn our town down 100 times, we'll rebuild it 100 times!"
end
map74_npc10=||do
	dialog"Did you hear that Duncan's alive? His wife said so!"
end
map74_npc11=||do
	if not mapFlagGet(894) then
		dialog"The thieves have all left town!"
	else
		dialog"The boss of these thieves is on the second floor."
	end
end
map74_start=||do
	if mapFlagGet(438) then return end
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

end	-- setfenv
