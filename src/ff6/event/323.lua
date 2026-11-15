local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map323_ ----------------
-- Albrook: Exterior (WoB)

local AlbrookStat = require 'ff6.event.albrook'!.Start

map.start=||do
	AlbrookStart()
	if not eventFlagGet(164) and eventFlagGet(158) then
		for i=1,6 do
			changeBackgroundPalette{func=4, color=7, intensity=3}
		end
	end
	if eventFlagGet(438) then return end
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 5)
			sleep(16/15)
			objMove(objIndex, 0, 5)
			objSetDir(objIndex, 2)
			sleep(16/15)
		until false
	end}
end

map.npc[6]=||do
	if eventFlagGet(158) then
		dialog"How could an island float in the sky?!"
	elseif eventFlagGet(125) then
		dialog"Business is picking up in the port! Maybe economy will make a recovery!"
	else
		dialog"This is Albrook, the occupied city…"
	end
end

map.npc[7]=||do
	if eventFlagGet(158) then
		dialog"People're disappearing,\nislands are flying…\nI have a bad feeling about this…"
	elseif eventFlagGet(125) then
		dialog"I heard some Espers flew outta the mountains near the base and thrashed the troopers there!"
	else
		dialog"They say there's something valuable to the east…\nThe Empire built a base there, and no one may enter."
	end
end

map.npc[8]=||do
	if eventFlagGet(158) then
		dialog"Yeah, thanks to that flying island, this town was shrouded in darkness!"
	elseif eventFlagGet(125) then
		dialog"And they're such TIGHTWADS!\nThey're raking in the cash!"
	else
		dialog"We have to bribe the troopers to do business here."
	end
end

map.npc[9]=||do
	dialog"Vector, capital of the Empire, is at the center of this continent."
end

map.npc[10]=||do
	if eventFlagGet(105) then
		dialog"Some strange guy's tryin' to sell glowing stones…\nWhen I wouldn't take one, he said he was going to Tzen."
	else
		dialog"You'll find some good weapons and items in Tzen and Maranda."
	end
end

map.npc[11]=||do
	dialog"I'm a scholar of magic. Monsters on this continent have only weak magical power."
end
map.npc[5]=||do
	dialog"No entry into the port!"
end

map.npc[0]=||do
	if eventFlagGet(125) then
		dialog"Look out if you're caught working with the Returners."
	else
		dialog"The Empire strings up anyone who opposes it."
	end
end

map.npc[1]=||do
	if eventFlagGet(125) then
		dialog"Now maybe we can get on with our lives."
	else
		dialog"3 cheers for the Empire!"
	end
end

map.npc[3]=||do
	if eventFlagGet(125) then
		dialog"I heard that Espers attacked the Empire."
	else
		dialog"You're in the way! Git!"
	end
end

map.npc[2]=||do
	if eventFlagGet(125) then
		dialog"All's well!"
	else
		dialog"Everything belongs to the Empire!"
	end
end

map.npc[4]=||do
	if eventFlagGet(125) then
		dialog"Wouldn't want to be in their shoes, though!"
	else
		dialog"Mess with the Empire and…!"
	end
end

map.touch[0]=||do
	if eventFlagGet(125) then return end
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	shakeScreen(242)
	playSound(45)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, true)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"No entry into the port!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
		sleep(4/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

map.touch[1]=||do
	if eventFlagGet(125) then return end
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	shakeScreen(242)
	playSound(45)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"No entry into the port!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

return map
