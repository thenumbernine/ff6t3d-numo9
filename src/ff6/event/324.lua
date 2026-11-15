local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map324_ ----------------
-- Albrook: Exterior (WoR)

map.start=||do
	setMapLayer{layer=1, x=19, y=8, w=2, h=3, data={237, 237, 189, 221, 222, 38}}
	setMapLayer{layer=1, x=12, y=9, w=2, h=3, data={237, 237, 254, 189, 237, 66}}
	setMapLayer{layer=2, x=12, y=7, w=3, h=3, data={64, 207, 65, 189, 97, 207, 1, 1, 114}}
	setMapLayer{layer=1, x=49, y=8, w=2, h=1, data={222, 189}}
	setMapLayer{layer=2, x=48, y=6, w=4, h=3, data={202, 100, 254, 100, 220, 205, 205, 206, 162, 0, 0, 162}}
	setMapLayer{layer=1, x=37, y=5, w=4, h=4, data={237, 237, 237, 7, 221, 254, 80, 221, 237, 189, 237, 37, 221, 238, 237, 114}}
	setMapLayer{layer=2, x=37, y=4, w=4, h=2, data={220, 205, 206, 66, 1, 1, 1, 206}}
	refreshMapLayerChanges()
	if eventFlagGet(438) then return end
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 4)
			sleep(8/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objAction(objIndex, 44, false)
			sleep(32/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objMove(objIndex, 1, 4)
		until false
	end}
end

-- also map map353_npc6
map.npc[0]=||do
	playSound(22)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		sleep(1/15)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	setUserControl(true)
end
map.npc[1]=||do
	dialog"Did you see that tower…?"
end
map.npc[2]=||do
	dialog"Kefka's up there, 'n he's using the power of the Statues…\nHe's like a god…"
end
map.npc[3]=||do
	dialog"Everything changed on that day…"
end
map.npc[4]=||do
	dialog"Anyone who opposes Kefka gets his or her town fried by the “Light of Judgment.”"
end
map.npc[5]=||do
	dialog"On THAT day, debris from all over the world floated eerily to the center of this land mass, and formed that tower…"
end
map.npc[6]=||do
	dialog"How can ya make a GP in a world like this?"
end
map.npc[7]=||do
	dialog"When the world was ripped apart, many long-sealed monsters were released…[CLEAR]Phunbaba…Doom Gaze…\nAnd the 8 Dragons…"
end
map.npc[8]=||do
	dialog"I saw Doom Gaze soaring through the sky!\nI'd rather take an acid bath than fight that thing!"
end
map.npc[9]=||do
	dialog"Uh? You again…?\n[PAUSE]Oh, sorry. You look just like a man who was here searching for his friends…[CLEAR]He said he was going north, to Tzen."
end
map.npc[10]=||do
	dialog"You…the sparkle in your eye.\nYou're the spittin' image of a man who came through here recently."
end
map.npc[11]=||do
	dialog"I found this in a 1000 year-old text:\n8 dragons seal away this awesome beast.[CLEAR]Its name is Crusader…\nDefeat these dragons, and its power can be released…"
end

return map
