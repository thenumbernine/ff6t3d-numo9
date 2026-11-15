local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map151_ ----------------
-- Phantom Train: Hallway

local phantomTrainEvents = require 'ff6.event.phantom-train'
local LookOut = phantomTrainEvents!.LookOut
local InviteGhost = phantomTrainEvents!.InviteGhost

map.touch[4]=||do
	if eventFlagGet(382) then
		--_0ba6d7
		setMap{mapIndex=153, dir=0, pos={0x17, 0x0b}, useStartEvent=true}
	else
		setMap{mapIndex=153, dir=0, pos={0x08, 0x1c}, useStartEvent=true}
	end
end

map.touch[5]=||do
	if eventFlagGet(382) then
		--_0ba6de
		setMap{mapIndex=153, dir=0, pos={0x17, 0x1c}, useStartEvent=true}
	else
		setMap{mapIndex=153, dir=0, pos={0x17, 0x0b}, useStartEvent=true}
	end
end

map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(382) then
		--_0ba7d9
		eventFlagSet(382, false)
		setMap{mapIndex=141, dir=1, pos={0x43, 0x08}}
	elseif eventFlagGet(384) then
		--_0ba815
		eventFlagSet(384, false)
		setMap{mapIndex=141, dir=1, pos={0x26, 0x08}}
	else
		eventFlagSet(1286, false)
		setMap{mapIndex=141, dir=1, pos={0x53, 0x08}}
	end
end

map.touch[2]=map.touch[3]:=||do
	if eventFlagGet(382) then
		--_0ba7fd
		eventFlagSet(382, false)
		eventFlagSet(1287, false)
		setMap{mapIndex=141, dir=3, pos={0x3a, 0x08}}
	elseif eventFlagGet(384) then
		--_0ba7a8
		eventFlagSet(384, false)
		setMap{mapIndex=141, dir=3, pos={0x1b, 0x08}}
	else
		setMap{mapIndex=141, dir=3, pos={0x4a, 0x08}}
	end
end

map.npc[1]=||InviteGhost(17)

map.npc[2]=||do
	LookOut()
	objSetVisible(18, false)
end
map.npc[3]=||do
	LookOut()
	objSetVisible(19, false)
end
map.npc[4]=||do
	LookOut()
	objSetVisible(20, false)
end
map.npc[5]=||do
	LookOut()
	objSetVisible(21, false)
end

map.npc[0]=||do
	dialog"IMPRESARIO: Wanna stop the train? Just use the controls in the engineer's compartment!"
end

return map
