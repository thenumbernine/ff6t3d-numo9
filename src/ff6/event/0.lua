local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map0_ ----------------
-- WoB World Map

local ReturnWorld = require 'ff6.event.common'!.ReturnWorld

map.touch[0]=||do	-- worldScript
	if mapFlagGet(55) then return ReturnWorld() end
	setMap{mapIndex=117, zUpper=true, showTitle=true, dir=2, pos={0x24, 0x02}, useStartEvent=true}
	endScript()
end

map.touch[1]=map.touch[2]:=||do	-- worldScript
	if not mapFlagGet(267) then return ReturnWorld() end
	setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
end

map.touch[3]=map.touch[4]:=||do	-- worldScript
	if not mapFlagGet(268) then return ReturnWorld() end
	setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
end

map.touch[5]=||do	-- worldScript
	if mapFlagGet(156) then
		setMap{mapIndex=340, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	else
		setMap{mapIndex=343, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	end
end

map.touch[6]=map.touch[7]:=||do	-- worldScript
	if mapFlagGet(121) then
		--_0a5edc
		setMap{mapIndex=253, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x20, 0x3d}, useStartEvent=true}
	else
		setMap{mapIndex=242, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x20, 0x3d}, useStartEvent=true}
	end
end

map.touch[8]=||do	-- worldScript
	if mapFlagGet(26) then
		setMap{mapIndex=69, setParentMap=true, zUpper=true, dir=0, pos={0x10, 0x2a}, useStartEvent=true}
	else
		setMap{mapIndex=72, setParentMap=true, zUpper=true, dir=0, pos={0x10, 0x2a}, useStartEvent=true}
	end
end

-- this isn't the start event associated with map0.
-- I think there is no start event.
-- this is WorldMod for world 0:
-- ported from everything8215/ff6/src/world/world_mod.asm
map.start=||do
	for _,info in ipairs{
		{	-- show figaro castle in figaro desert
			mapFlag=0x10b,
			x=64, y=75,
			w=2, h=2,
			data={
				0x37,0x38,
				0x47,0x48,
			},
		},
		{	-- show figaro castle near kohlingen
			mapFlag=0x10c,
			x=30, y=47,
			w=2, h=2,
			data={
				0x37,0x38,
				0x47,0x48,
			},
		},
		{	-- remove mountains blocking nikeah
			mapFlag=0x044,
			x=116, y=47,
			w=5, h=5,
			data={
				0x18,0x42,0x42,0x42,0x42,
				0x18,0x18,0x18,0x18,0x18,
				0x18,0x18,0x18,0x26,0x28,
				0x18,0x18,0x18,0x19,0x06,
				0x18,0x18,0x18,0x19,0x06,
			},
		},
		{	-- show esper mountain
			mapFlag=0x098,
			x=229, y=130,
			w=1, h=2,
			data={
				0x41,
				0x18,
			},
		},
		{	-- hide floating continent (part 1)
			mapFlag=0x09e,
			x=168, y=170,
			w=10, h=15,
			data=table{6}:rep(10*15),
			--.res    10 * 15, 6
		},
		{	-- hide floating continent (part 2)
			mapFlag=0x09e,
			x=168, y=185,
			w=10, h=8,
			data=table{6}:rep(10*8),
			--.res    10 * 8, 6
		},
		{	-- hide floating continent (part 3)
			mapFlag=0x09e,
			x=178, y=180,
			w=8, h=13,
			data=table{6}:rep(8*13),
			--.res    8 * 13, 6
		},
		{	-- hide floating continent (part 4)
			-- this is the part with the bridge
			mapFlag=0x09e,
			x=166, y=193,
			w=15, h=15,
			data=table{
				0x19,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
				0x8d,0x8e,0x8e,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
				0x19,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
				0x29,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
			}:append(
				table{6}:rep(15*11)
				--.res    15 * 11, 6
			),
		},
		{	-- hide floating continent (part 5)
			mapFlag=0x09e,
			x=166, y=208,
			w=8, h=15,
        	data=table{6}:rep(8*15),
			--.res    8 * 15, 6
		},
		{	-- hide floating continent (part 6)
			mapFlag=0x09e,
			x=167, y=223,
			w=6, h=4,
			data=table{6}:rep(6*4),
			--.res    6 * 4, 6
		},
		{	-- hide floating continent (part 7)
			mapFlag=0x09e,
			x=174, y=208,
			w=12, h=12,
			data=table{6}:rep(12*12),
			--.res    12 * 12, 6
		},
		{	-- hide floating continent (part 8)
			mapFlag=0x09e,
			x=181, y=193,
			w=15, h=15,
        	data=table{6}:rep(15*15),
			--.res    15 * 15, 6
		},
		{	-- hide floating continent (part 9)
			mapFlag=0x09e,
			x=196, y=193,
			w=1, h=4,
			data=table{6}:rep(1*4),
			--.res    1 * 4, 6
		},
		{	-- hide floating continent (part 10)
			mapFlag=0x09e,
        	x=181, y=208,
			w=5, h=1,
        	data=table{6}:rep(1*5),
			--.res    5 * 1, 6
		},
		{	-- unused WoB entrance to Umaro's cave
			mapFlag=0x279,
			x=112, y=6,
			w=1, h=2,
			data={
				0x41,
				0x18,
			},
		},
	} do
		info.layer=1
		if mapFlagGet(info.mapFlag) then
			setMapLayer(info)
		end
	end
end

return map
