local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map0_ ----------------
-- WoB World Map

local gameState = require 'ff6.gamestate'

local ReturnWorld = require 'ff6.event.common'!.ReturnWorld

map.touch[0]=||do	-- worldScript
	if eventFlagGet(55) then return ReturnWorld() end
	setMap{mapIndex=117, zUpper=true, showTitle=true, dir=2, pos={0x24, 0x02}, useStartEvent=true}
	endScript()
end

map.touch[1]=map.touch[2]:=||do	-- worldScript
	if not eventFlagGet(267) then return ReturnWorld() end
	setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
end

map.touch[3]=map.touch[4]:=||do	-- worldScript
	if not eventFlagGet(268) then return ReturnWorld() end
	setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
end

map.touch[5]=||do	-- worldScript
	if eventFlagGet(156) then
		setMap{mapIndex=340, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	elseif eventFlagGet(153) then
		setMap{mapIndex=341, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	else
		setMap{mapIndex=343, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	end
end

map.touch[6]=map.touch[7]:=||do	-- worldScript
	if eventFlagGet(121) then
		--_0a5edc
		setMap{mapIndex=253, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x20, 0x3d}, useStartEvent=true}
	else
		setMap{mapIndex=242, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x20, 0x3d}, useStartEvent=true}
	end
end

map.touch[8]=||do	-- worldScript
	if eventFlagGet(26) then
		setMap{mapIndex=69, setParentMap=true, zUpper=true, dir=0, pos={0x10, 0x2a}, useStartEvent=true}
	else
		setMap{mapIndex=72, setParentMap=true, zUpper=true, dir=0, pos={0x10, 0x2a}, useStartEvent=true}
	end
end

local tc5 = |x,y| ((x<<1)|(y<<6))
local voxels = {
	empty = 0xffffffff,
	grass = tc5(8,1),
	desert = tc5(14,1),
}

local voxelmapSet = |voxelmapIndex, srcx, srcy, ...|do
	local sizez = peekl(blobaddr('voxelmap', voxelmapIndex)+8)
	for z=0,sizez-1 do
		local vox = select(z+1, ...)
		if type(vox) == 'string' then vox = voxels![vox] end
		vset(voxelmapIndex, srcx, 255-srcy, z, vox or voxels.empty)
	end
end
local voxelmapSetGrass = |voxelmapIndex, srcx, srcy, ...|
	voxelmapSet(voxelmapIndex, srcx, srcy, 'grass', 'grass', ...)

local voxelmapShowFigaroCastle = |voxelmapIndex, srcx, srcy|do
	local mesh = 10 << 10
	local dstx, dsty = 4, 13	-- Figaro tiles
	voxelmapSet(voxelmapIndex, srcx+0, srcy+0,
		'desert', 'desert',
		0x88000000 | mesh | tc5(dstx+0,dsty+1),
		0x88000000 | mesh | tc5(dstx+0,dsty+0))
	voxelmapSet(voxelmapIndex, srcx+1, srcy+0,
		'desert', 'desert',
		0x0c000000 | mesh | tc5(dstx+1,dsty+1),
		0x0c000000 | mesh | tc5(dstx+1,dsty+0))
	voxelmapSet(voxelmapIndex, srcx+0, srcy+1,
		'desert', 'desert',
		0x8c000000 | mesh | tc5(dstx+0,dsty+1),
		0x8c000000 | mesh | tc5(dstx+0,dsty+0))
	voxelmapSet(voxelmapIndex, srcx+1, srcy+1,
		'desert', 'desert',
		0x08000000 | mesh | tc5(dstx+1,dsty+1),
		0x08000000 | mesh | tc5(dstx+1,dsty+0))
end

local voxelmapRegionSetWater = |info, voxelmapIndex|do
	for y=0,info.h-1 do
		for x=0,info.w-1 do
			voxelmapSet(voxelmapIndex, info.x+x, info.y+y, tc5(6,0))
		end
	end
end

-- this isn't the start event associated with map0.
-- I think there is no start event.
-- this is WorldMod for world 0:
-- ported from everything8215/ff6/src/world/world_mod.asm
map.start=||do
	for _,info in ipairs{
		{	-- show figaro castle in figaro desert
			eventFlag=0x10b,
			x=64, y=75,
			w=2, h=2,
			data={
				0x37,0x38,
				0x47,0x48,
			},
			_3D = |info, voxelmapIndex|
				voxelmapShowFigaroCastle(voxelmapIndex, info.x, info.y),
		},
		{	-- show figaro castle near kohlingen
			eventFlag=0x10c,
			x=30, y=47,
			w=2, h=2,
			data={
				0x37,0x38,
				0x47,0x48,
			},
			_3D = |info, voxelmapIndex|
				voxelmapShowFigaroCastle(voxelmapIndex, info.x, info.y),
		},
		{	-- remove mountains blocking nikeah
			eventFlag=0x044,
			x=116, y=47,
			w=5, h=5,
			data={
				0x18,0x42,0x42,0x42,0x42,
				0x18,0x18,0x18,0x18,0x18,
				0x18,0x18,0x18,0x26,0x28,
				0x18,0x18,0x18,0x19,0x06,
				0x18,0x18,0x18,0x19,0x06,
			},
			_3D = |info, voxelmapIndex|do
				for _,loc in ipairs{
					{116, 47}, {117, 47}, {118, 47}, {119, 47}, {120, 47},
					{116, 48}, {117, 48}, {118, 48}, {119, 48}, {120, 48},
					{116, 49}, {117, 49}, {118, 49},
					{116, 50}, {117, 50}, {118, 50},
					{116, 51}, {117, 51}, {118, 51},
					{116, 52}, {117, 52}, {118, 52},	-- this is grass anyways but it will be a slope
				} do
					voxelmapSetGrass(voxelmapIndex, loc[1], loc[2])
				end
			end,
		},
		{	-- show esper mountain
			eventFlag=0x098,
			x=229, y=130,
			w=1, h=2,
			data={
				0x41,
				0x18,
			},
			_3D = |info, voxelmapIndex|do
				voxelmapSetGrass(voxelmapIndex, info.x, info.y, tc5(1,4))
				voxelmapSetGrass(voxelmapIndex, info.x, info.y+1)
			end,
		},
		{	-- hide floating continent (part 1)
			eventFlag=0x09e,
			x=168, y=170,
			w=10, h=15,
			data=table{6}:rep(10*15),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 2)
			eventFlag=0x09e,
			x=168, y=185,
			w=10, h=8,
			data=table{6}:rep(10*8),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 3)
			eventFlag=0x09e,
			x=178, y=180,
			w=8, h=13,
			data=table{6}:rep(8*13),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 4)
			-- this is the part with the bridge
			eventFlag=0x09e,
			x=166, y=193,
			w=15, h=15,
			data=table{
				0x19,0x06,0x06, 0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
				0x8d,0x8e,0x8e, 0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
				0x19,0x06,0x06, 0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
				0x29,0x06,0x06, 0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,0x06,
			}:append(
				table{6}:rep(15*11)
			),
			_3D = |info, voxelmapIndex|do
				for y=0,info.h-1 do
					-- skip the first 2 cols
					for x=3,info.w-1 do
						voxelmapSet(voxelmapIndex, info.x+x, info.y+y, tc5(6,0))
					end
				end
			end,
		},
		{	-- hide floating continent (part 5)
			eventFlag=0x09e,
			x=166, y=208,
			w=8, h=15,
        	data=table{6}:rep(8*15),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 6)
			eventFlag=0x09e,
			x=167, y=223,
			w=6, h=4,
			data=table{6}:rep(6*4),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 7)
			eventFlag=0x09e,
			x=174, y=208,
			w=12, h=12,
			data=table{6}:rep(12*12),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 8)
			eventFlag=0x09e,
			x=181, y=193,
			w=15, h=15,
        	data=table{6}:rep(15*15),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 9)
			eventFlag=0x09e,
			x=196, y=193,
			w=1, h=4,
			data=table{6}:rep(1*4),
			_3D = voxelmapRegionSetWater,
		},
		{	-- hide floating continent (part 10)
			eventFlag=0x09e,
        	x=181, y=208,
			w=5, h=1,
        	data=table{6}:rep(1*5),
			_3D = voxelmapRegionSetWater,
		},
		{	-- unused WoB entrance to Umaro's cave
			eventFlag=0x279,	-- WoB_UnusedUmaroCave
			x=112, y=6,
			w=1, h=2,
			data={
				0x41,
				0x18,
			},
			_3D = |info, voxelmapIndex|do
				voxelmapSetGrass(voxelmapIndex, info.x, info.y, tc5(1,4))
				voxelmapSetGrass(voxelmapIndex, info.x, info.y+1)
			end,
		},
	} do
		info.layer=1
		if eventFlagGet(info.eventFlag) then
			setMapLayer(info)
			local voxelmapIndex = gameState.client.stage.voxelmapIndex
			if voxelmapIndex then
				info?:_3D(voxelmapIndex)
			end
		end
	end
end

return map
