local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map1_ ----------------
-- WoR World Map

map.touch[0]=map.touch[1]:=||do	-- worldScript
	if eventFlagGet(262) then	-- 262 = WoRFigaroCastleIsEast
		setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
	end
end

map.touch[2]=map.touch[3]:=||do	-- worldScript
	if eventFlagGet(220) then	-- 220 = WoRFigaroCastleIsWest
		setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
	end
end

map.touch[4]=||do	-- worldScript
	if eventFlagGet(180) or eventFlagGet(179) then
		setMap{mapIndex=399, setParentMap=true, zUpper=true, dir=0, pos={0x08, 0x1d}, useStartEvent=true}
	end
end

-- like map0, this is not the default start function
-- instead I copied it from WorldMod
map.start=||do
	for _,info in ipairs{
        {	-- show figaro castle in figaro desert
			eventFlag=0x106,
			x=81, y=84,
			w=2, h=2,
			data={
				0x57,0x58,
				0x67,0x68,
			},
		},
		{	-- show figaro castle near kohlingen
			eventFlag=0x0dc,
			x=53, y=57,
			w=2, h=2,
			data={
				0x57,0x58,
				0x67,0x68,
			},
		},
		{	-- show ebot's rock
			eventFlag=0x19a,
			x=249, y=223,
			w=1, h=2,
			data={
				0x41,
				0x64,
			},
		},
	} do
		info.layer=1
		if eventFlagGet(info.eventFlag) then
			setMapLayer(info)
		end
	end
end

return map
