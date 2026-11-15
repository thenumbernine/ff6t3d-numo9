local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map149_ ----------------
-- Phantom Train: Seating Car with Switch

local commonEvents = require 'ff6.event.common'
local _0b6acd = commonEvents!._0b6acd
local _0b6ac3 = commonEvents!._0b6ac3

local phantomTrainEvents = require 'ff6.event.phantom-train'
local LookOut = phantomTrainEvents!.LookOut
local InviteGhost = phantomTrainEvents!.InviteGhost

map.touch[6] = commonEvents!.SavePoint

local map141_touch0 = require 'ff6.event.141'.touch![0]
map.touch[0] = map141_touch0
map.touch[1] = map141_touch0
map.touch[2] = map141_touch0

map.start=||do
	if eventFlagGet(383) then return end
	setMapLayer{layer=1, x=28, y=3, w=1, h=1, data={61}, refresh=true}
	setMapLayer{layer=1, x=26, y=5, w=1, h=4, data={150, 150, 150, 150}, refresh=true}
end

map.touch[3]=map.touch[4]:=||do
	if eventFlagGet(387) then
		--_0ba7a1
		setMap{mapIndex=141, dir=1, pos={0x75, 0x08}}
	else
		dialog"We have to detach the rear train cars!"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
	end
end

map.npc[0]=||InviteGhost(16)

map.npc[1]=||do
	LookOut()
	objSetVisible(17, false)
end
map.npc[2]=||do
	LookOut()
	objSetVisible(18, false)
end

map.touch[5]=||do
	if eventFlagGet(383) then return end
	if eventFlagGet(387) then
		--_0bb7c7
		if not eventFlagGet(432) or not eventFlagGet(436) then return end
		_0b6ac3()
		setMapLayer{layer=1, x=28, y=3, w=1, h=1, data={46}, refresh=true}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 2)
		end}
		eventFlagSet(383, true)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			sleep(10/15)
			objSetDir(objIndex, 2)
		end}
		_0b6acd()
		setMapLayer{layer=1, x=26, y=5, w=1, h=4, data={151, 151, 65, 65}, refresh=true}
		sleep(3/4)
		shakeScreen(248)
		return
	end
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0b6ac3()
	setMapLayer{layer=1, x=28, y=3, w=1, h=1, data={46}, refresh=true}
	eventFlagSet(387, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(6/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 2, 2)
		sleep(1/15)
		objMove(objIndex, 1, 3)
	end}
	setMap{mapIndex=141, dir=1, pos={0x75, 0x08}}
	setMapLayer{layer=1, x=120, y=5, w=8, h=7, data={0, 0, 0, 0, 153, 154, 144, 144, 0, 0, 165, 166, 167, 169, 160, 167, 30, 31, 181, 177, 183, 184, 176, 183, 46, 47, 197, 198, 199, 200, 192, 199, 211, 212, 213, 214, 215, 216, 208, 215, 227, 0, 229, 230, 231, 237, 238, 237, 0, 0, 0, 132, 133, 134, 132, 133}, refresh=true}
	sleep(1)
	playSound(46)
	setMapLayer{layer=1, x=120, y=7, w=2, h=2, data={179, 180, 195, 196}, refresh=true}
	sleep(1)
	playSound(187)
	setMapLayer{layer=1, x=121, y=5, w=7, h=7, data={0, 0, 0, 0, 153, 154, 144, 0, 0, 165, 166, 167, 169, 160, 0, 180, 181, 177, 183, 184, 176, 94, 196, 197, 198, 199, 200, 192, 110, 212, 213, 214, 215, 216, 208, 0, 228, 229, 230, 231, 237, 238, 0, 0, 0, 132, 133, 134, 132}, refresh=true}
	sleep(3/4)
	playSound(187)
	setMapLayer{layer=1, x=122, y=5, w=6, h=7, data={0, 0, 0, 0, 153, 154, 0, 0, 165, 166, 167, 169, 0, 180, 181, 177, 183, 184, 95, 196, 197, 198, 199, 200, 111, 212, 213, 214, 215, 216, 0, 228, 229, 230, 231, 237, 0, 0, 0, 132, 133, 134}, refresh=true}
	sleep(3/4)
	playSound(187)
	setMapLayer{layer=1, x=122, y=5, w=6, h=7, data={0, 0, 0, 0, 0, 153, 0, 0, 0, 165, 166, 167, 0, 0, 180, 181, 177, 183, 0, 95, 196, 197, 198, 199, 0, 111, 212, 213, 214, 215, 0, 0, 228, 229, 230, 231, 0, 0, 0, 0, 132, 133}, refresh=true}
	sleep(3/4)
	playSound(187)
	setMapLayer{layer=1, x=123, y=5, w=5, h=7, data={0, 0, 0, 0, 0, 0, 0, 0, 165, 166, 0, 0, 180, 181, 177, 0, 95, 196, 197, 198, 0, 111, 212, 213, 214, 0, 0, 228, 229, 230, 0, 0, 0, 0, 132}, refresh=true}
	sleep(3/4)
	playSound(187)
	setMapLayer{layer=1, x=122, y=5, w=6, h=7, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
	sleep(3/4)
	eventFlagSet(387, true)
	eventFlagSet(384, false)
	dialog"Can't follow us now."
end

return map
