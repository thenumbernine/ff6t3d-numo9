--[[
TODO
- convert aux zAndLayers into object entries in src/ff6/stage/#.lua
... bake 'layers' into 'zAndLayers'
... prepares it for the numo9 object-editor tab I haven't got around to making yet
--]]
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local Stage = require 'stage'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local rgba_5551_to_4ch = require 'util'.rgba_5551_to_4ch
local rgba_4ch_to_5551 = require 'util'.rgba_4ch_to_5551
local mapAuxInfo = require 'ff6.autogen-stage-aux'
local getMonsterRandomBattleArgs = require 'monsterstats'.getMonsterRandomBattleArgs
local worldSectorRandomBattlesPerTerrain = require 'ff6.monster-formations'.worldSectorRandomBattlesPerTerrain

local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local tilemapBlobNameForIndex = require 'blobs'.tilemapBlobNameForIndex
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName

local baseSheetIndex = sheetBlobIndexForName['generated map sheet worldmap_0']
local tilePropsDataBlobBaseIndex = dataBlobIndexForName!['generated world 0 tile props']


-- clear opera seats or else you get stuck in it...
-- tile-props 27 is used by maps 231, 233, 234, 235, 239 ... probably all opera?
pokew(blobaddr('data', 27 + tilePropsDataBlobBaseIndex) + (0xee << 1), 0x8f02)


local paletteDynamicBlobIndex = paletteBlobIndexForName.map_dynamic

local tile55to44 = |tile55| (((tile55 >> 1) & 0xf) | ((tile55 >> 2) & 0xf0))
local tile44to55 = |tile44| (((tile44 & 0xf) << 1) | ((tile44 & 0xf0) << 2))

local terrainForBattleBG = {[0]=0, 1, 2, 1, 0, 3, 0, 0}
-- 0-3: <-> {normal, low, high, none}
local rateModifierForEncounterRate = {[0]=1, .5, 2, 0}

local getVeldtRandomBattle = ||do
	-- pick a random formation flag that has been set
	local gameState = require 'ff6.gamestate'
	local formationFlags = table()
	--for i=0,575 do	-- all formations ever
	for i=0,383 do		-- is 384 the limit in vanilla game?
		local formation = require 'ff6.monster-formations'.formations[1+i]
		if gameState.formationFlag[i]
		and not (formation and formation.notOnVeldt)
		then
			formationFlags:insert(i)
		end
	end
	local randomBattleIndex = formationFlags:pickRandom()
	return randomBattleIndex
end


--[[
aux:
.size is size of all tilemaps.
	it is taken from the vanilla layer1 size
.origSize is the vanilla map size, where 0 entries means it wraps
then each .layers own .size is taken from the vanilla layer size (such that .size should always match .layers[1].size)


TODO needs a scripted layer 3 even though it doesn't use one:
map 53 is 64x32
map 55 is 64x64
--]]

local AutogenStage = Stage:subclass()

AutogenStage.initData = |:, args|do
	-- vec3 to be voxelmap-stage-compat
	self.size = vec3(args!.size!.x, args!.size!.y, 0)
	local aux = mapAuxInfo![1+self!.originalIndex]
	self.aux = aux

	-- fill in missing layers with our temp tilempa
	-- don't bother with 0,1,2 because they are 256x256 so I'd need 2 temp tilemaps for them
	-- but nothing is setting their layers 2 & 3 anyways (right?)
	-- TODO don't always do this, because it adds garbage to some scenes ...
	-- ... some scenes (244) will have a garbage tile as tile #0, so drawing a 0'd layer will show garbage on top.
	-- I guess a test of whether we need it or not would be if there's layout data or not?
	-- nah?
	-- hmmm....
	--if self.originalIndex >= 3 then
	if self.originalIndex == 54
	or self.originalIndex == 55
	or self.originalIndex == 59
	then
		for layer=1,3 do
			if not self.aux.layers[layer] then
				self.aux.layers[layer] = {
					pos = {0,0},
					size = {self.size:unpack()},
					tilemap = tilemapBlobNameForIndex.temp,
					tilemapOfsX = ((layer-1) & 1) << 7,
					tilemapOfsY = ((layer-1) & 2) << 6,
				}
			end
		end
	end

	-- store here so we can dynamically update, separate of layerPos and layerVel
	self.layersPos = table.map(self.aux.layers, |layer| vec2(layer.pos))
	self.layersVel = table.map(self.aux.layers, |layer| vec2())

	self.palAnimFrames = {0,0}


	-- me moving stage battle stuff into here (and out of stages, why it was there idk...)

	self.randomBattleIndex = args.randomBattleIndex
	self.worldRandomBattles = args.worldRandomBattles

	-- autogen stage battle stuff
	-- TODO move to autogen map class?
	if self.randomBattleIndex
	or self.worldRandomBattles
	then
		-- currently only for autogen stages, so I'll use some generated-stage-specific stuff here ...
		if self.randomBattleIndex then
			self.getRandomBattleIndexAndRateModifier = self.getRandomBattleIndexAndRateModifier_nonWorld
		elseif self.worldRandomBattles then
			-- mapIndex = 0 or 1
			assert(self.originalIndex == 0 or self.originalIndex == 1, "worldRandomBattles only works for mapIndex 0 or 1, got "..tostring(self.originalIndex))
			self.getRandomBattleIndexAndRateModifier = self.getRandomBattleIndexAndRateModifier_world
		end
	end
end

AutogenStage.getRandomBattleIndexAndRateModifier_nonWorld = |:, playerEnt|(self.randomBattleIndex, nil)

AutogenStage.getRandomBattleIndexAndRateModifier_world = |:, playerEnt|do
--print'stage.getRandomBattleIndexAndRateModifier...'
	local x = math.floor(math.clamp(playerEnt.standPos.x, 0, 255))
	-- y-flip for sector calc
	local y = math.floor(math.clamp(255 - playerEnt.standPos.y, 0, 255))
--print('vanilla pos', x, y)

	-- y-flip again since autogen map expects in numo9 y-coords and it y-flips
	local tileProps = self:getTileProps(1, x, 255-y)
--print('tileProps', getfenv(0).require 'ext.number'.bin(tileProps))
	local enemyEncounters = 0 ~= 0x0040 & tileProps
	if not enemyEncounters then return end

	-- this is {grass, forest, desert, dirt}
	-- and now I have to export the terrain/tile data of the original world maps ...
	local battleBG = 0xf & (tileProps >> 8)
--print('battleBG', battleBG)
	local terrainIndex = terrainForBattleBG![battleBG]
--print('terrainIndex for battleBG', terrainIndex)
	local sectorIndex = (x >> 5) | ((y >> 5) << 3) | (self.originalIndex << 6)
--print('sectorIndex', sectorIndex)
	local worldSectorRandomBattleInfo = worldSectorRandomBattlesPerTerrain![1+sectorIndex]

--print('encounter rate flags for all terrain types:', getfenv(0).require 'ext.number'.bin(worldSectorRandomBattleInfo![5]))
	local encounterRate = 3 & (worldSectorRandomBattleInfo![5] >> (terrainIndex << 1))
--print('encounterRate for this terrain:', encounterRate, 'rate modifier', rateModifierForEncounterRate![encounterRate])
	-- 0-255: lookup into randomBattleOptions / game.monsterRandomBattles
	local randomBattleIndex = worldSectorRandomBattleInfo![1+terrainIndex]
--print('randomBattleIndex', randomBattleIndex)	-- index into random battle options [4] list of formations
	local isVeldt = 0 ~= 0x2000 & tileProps
--print('isVeldt?', isVeldt)
	return randomBattleIndex, rateModifierForEncounterRate![encounterRate], isVeldt
end


-- helper for all autogen stages:
AutogenStage.doRandomBattleIndex = |:, randomBattleIndex, isVeldt|do
	local formationIndex
	if isVeldt then
		formationIndex = getVeldtRandomBattle()
--print('got veldt formation', formationIndex)
	else
		if not randomBattleIndex then return end
		formationIndex, chooseNextFour = getMonsterRandomBattleArgs(randomBattleIndex)
--print('got formation', formationIndex)
	end
	if not formationIndex then
		print('!!! WARNING !!! doRandomBattleIndex failed to find a formationIndex')
	end
	local gameState = require 'ff6.gamestate'
	gameState.formationBattle(formationIndex, isVeldt)
end

-- script calls this to invoke a random-battle
--  so this runs an extra getter on the randomBattleIndex
-- (unlike above with grabs the index and encounter-rate in one fell swoop)
AutogenStage.doRandomBattle = |:| do
	local playerEnt = gameState.client.army.leader
	local randomBattleIndex, rateModifier, isVeldt = self:getRandomBattleIndexAndRateModifier(playerEnt)
	self:doRandomBattleIndex(randomBattleIndex, isVeldt)
end

AutogenStage.onClientStep = |:, playerEnt|do
	-- while we're here, test to see if we opened a door
	-- search tile inf ront of us? or new movement?
	-- what to test for ...
	if self.originalIndex >= 3 then
--print('step')
		local x, y = self:_3Dto2D(playerEnt.standPos.x, playerEnt.standPos.y, 0)
--print('x,y', x, y)
		local tile55 = self:getTile(1, x, y)
--print('tile55', ('0x%02x'):format(tile55))
		if tile55 then
			local tileProps = self:getTilePropsForTile55(tile55)
--print('tileProps', ('0x%02x'):format(tileProps))
			if 0 ~= 0x20 & tileProps then	-- door
				local tile44 = tile55to44(tile55)
--print('tile44', ('0x%02x'):format(tile44))
				if tile44 == 0x15 then
					-- 0x15 (lower center tile) == small door 1 => write 04 / 14
					self:setTile(1, x, y+1, tile44to55(0x04))
					self:setTile(1, x, y, tile44to55(0x14))
				elseif tile44 == 0x17 then
					-- 0x17 (lower center tile) == small door 2 => write 06 / 16
					self:setTile(1, x, y+1, tile44to55(0x06))
					self:setTile(1, x, y, tile44to55(0x16))
				elseif tile44 == 0x1c then
	-- 0x1c (lower center tile) == big door		=> write 08 09 0a / 18 19 1a
					-- big door
					self:setTile(1, x-1, y+1, tile44to55(0x08))
					self:setTile(1, x, y+1, tile44to55(0x09))
					self:setTile(1, x+1, y+1, tile44to55(0x0a))
					self:setTile(1, x-1, y, tile44to55(0x18))
					self:setTile(1, x, y, tile44to55(0x19))
					self:setTile(1, x+1, y, tile44to55(0x1a))
				end
			end
		end
	end

	if self.randomBattleIndex
	or self.worldRandomBattles
	then
		local randomBattleIndex, rateModifier, isVeldt = self:getRandomBattleIndexAndRateModifier(playerEnt)
--print('randomBattleIndex, rateModifier, isVeldt', randomBattleIndex, rateModifier, isVeldt)
		if self:entStepShouldBattle(playerEnt, rateModifier) then
			fork(||do
				self:doRandomBattleIndex(randomBattleIndex, isVeldt)
			end)
		end
	end
end



--[[
all empty for now
accepts floats (vget casts to int)
bbox is int based tho so ...
--]]
AutogenStage.getBlock = |:,x,y,z| do
	z = math.floor(z)
	return z == -1 and 0 or 0xffffffff
end

AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'
AutogenStage.rotateVoxelsX = || error'TODO AutogenStage.rotateVoxelsX'
AutogenStage.rotateVoxelsZ = || error'TODO AutogenStage.rotateVoxelsZ'

AutogenStage.voxeliter = || error'TODO AutogenStage.voxeliter'
AutogenStage.addLightsFor = ||do end

-- for player movement
-- expects integers in numo9 (y-flipped from vanilla) coordinates
AutogenStage.blocksMovement = |:, x, y|do
	local tileProps = self:getTileProps(1, x, y)
	if not tileProps then return end
	if self.originalIndex < 3 then
		return 0 ~= tileProps & 0x10
	end

	-- while we're here,
	-- also cycle thru all doors and touch-triggers
	-- and if any are on solid tiles then clear their solid state
	-- because vanilla ff6 handles door and touch testing before solid movement testing
	for _,d in ipairs(self.doors) do
		-- allow doors to trigger
		if d.standPos.x == x and d.standPos.y == y then
			return false
		end
	end

	-- see if any object is blocking us
	for _,n in ipairs(self.npcs) do
		if not n.scriptDeleted
		and not n.hidden	-- in snes, hidden objects can't block
		and n.solid
		and n.standPos.x == x and n.standPos.y == y
		then
			return true
		end
	end

	return tileProps == 0xfff7
	-- TODO other passable up/down/left/right?
end

-- expects integers
AutogenStage.canStand=|:, x,y,z| do
	if z ~= -1 then return false end

--[[ impassible blocks canStand would severely limit mobility in battles...
	local blocks = self:blocksMovement(x, y)
	-- impassible ... pretend the block is tall
	if blocks then return false end
--]]

	return true
end

AutogenStage.getBlockSurfacePlane = |:, x, y, z| do
	if z < 0 then return 0, 0, 1, -.5 end
end

AutogenStage.getSurfaceZ=|:,x,y,z|do
	if z < 0 then return 0 end
end

AutogenStage.buildCanStands=|:|do
	local canStands = table()
	for j=0,self.size.y-1 do
		for i=0,self.size.x-1 do
			canStands:insert(vec3(i,j,-1))
		end
	end
	trace('got', #canStands, 'canStands')
	assert.gt(#canStands, 0, "TODO nowhere to stand, it'll crash")
	return canStands
end

AutogenStage.wavyInfos = {
	{	-- layers 12
		ampl = 4,	-- pixels
		len = 64,	-- pixels
		freq = 32,	-- seconds
	},
	{	-- layer 3
		ampl = 2,	-- pixels
		len = 32,	-- pixels
		freq = 16,	-- seconds
	},
}

-- [[ fully flat, requires lequal depth testing which I think I have set right now
AutogenStage.zOffset = 0
AutogenStage.zScale = 1e-3
--]]
--[[ relatively flat
AutogenStage.zOffset = -.3	-- any higher and it hides the debug tiles ... lowered to -.3 for falling-off-airship fight-with-airforce battle
AutogenStage.zScale = 1/16
--]]
--[[ some depth effect
-- ... any smaller than 1/4 and the billboard npc sprites poke through the ceiling.
-- ... any larger and the parallel becomes obnoxious
-- nah it hides some npcs sometimes, like in cave to sealed gate
AutogenStage.zOffset = -1/4
AutogenStage.zScale = 1/4
--]]
AutogenStage.draw = |:, client|do
	local aux = self.aux
	if #aux.zAndLayers == 0 then return end
	poke(ramaddr'cullFace', 0)

	local t = time()

	local paletteOffset = self.paletteOffset
	--local paletteOffset = 0

	self.animFrameIndex = math.floor(t * 15)

--[[
type==0 <-> none
type==1 <-> cycle

type==2 <-> "ROM" is messing up
... lookup from mapPalAnim.romColorOffset
palAnim 4 (1), used by 398, 400 Solitary Island Beach
palAnim 6 (1 & 2), used by: 120, 210, 285 Doma Exterior ... looks bugged

type==3 <-> "pulse"
used by
palAnim 8 (1): 19, 20, 21, 39: Narshe Outdoors Intro & WoB
palAnim 9 (1&2): 287, 293, 294, 295, 303, 334, 338, 339: Kefka's Tower
palAnim 10 (1): 298, 299, 300: Daryl's Tomb

type==8 <-> "disabled"
... is it ever enabled?

--]]

	-- TODO on update instead of draw?
	if aux.palAnim then
		for palAnim12Index=1,2 do
			local palAnim = aux.palAnim[palAnim12Index]
			if palAnim
			and math.floor(t*60) % math.max(1, palAnim.frameDelay) == 0
			then
				local firstColor = palAnim.firstColor
				local numColors = palAnim.numColors
				if palAnim.frames then
					-- read next frame
					self.palAnimFrames[palAnim12Index] += 1
					self.palAnimFrames[palAnim12Index] %= #palAnim.frames
					local frame = palAnim.frames[1+self.palAnimFrames[palAnim12Index]]
					for i=0,numColors-1 do
						pal(((i + firstColor) & 0xff) | (paletteDynamicBlobIndex << 8), 0x8000 ~ frame[1+i])
					end
				elseif palAnim.pulseData then
					-- pulse
					self.palAnimFrames[palAnim12Index] += 1
					self.palAnimFrames[palAnim12Index] %= #palAnim.pulseData
					local pulseData = palAnim.pulseData
					local intensity = pulseData[1 + self.palAnimFrames[palAnim12Index]] / 15

					for i=0,numColors-1 do
						local ii = ((i + firstColor) & 0xff)
						local rgba5551 = pal((ii + paletteOffset) + (self.palette << 8))	-- should we inc past 128 into the next map palette?
						local r,g,b,a = rgba_5551_to_4ch(rgba5551)
						r *= intensity
						g *= intensity
						b *= intensity
						rgba5551 = rgba_4ch_to_5551(r,g,b,a)
						pal(ii | (paletteDynamicBlobIndex << 8), rgba5551)
					end
				else -- cycle colors
					-- cycle palette colors
					local pi0 = firstColor | (paletteDynamicBlobIndex << 8)
					local rgb = pal(pi0)
					for i=1,numColors-1 do
						local pi = ((i + firstColor) & 0xff) | (paletteDynamicBlobIndex << 8)
						local rgbNext = pal(pi)
						pal(pi, rgb)
						rgb = rgbNext
					end
					pal(pi0, rgb)
				end
			end
		end
	end

	poke(ramaddr'paletteBlobIndex', paletteDynamicBlobIndex)

	-- for layer 3? or for animated layers, which layer 3 is very often?
	-- bake this into build/stages eventually
	local paletteAnimBlobIndex = paletteDynamicBlobIndex

	local view = client.view
	local viewX, viewY = view.center.x, view.center.y
	local sizeX, sizeY = self.size.x, self.size.y

	--[[
	when pos = 145.5, 65.75
	then upper-left is 131.5, 76.25 ... length 17.5?
	and lower-right is 135, 58.5
	--]]
	local radius = 18
	local tminBaseX = viewX - radius
	local tminBaseY = viewY - radius
	local tmaxBaseX = viewX + radius
	local tmaxBaseY = viewY + radius

	-- TODO only wrap for some stages ... world, serpent trench, lete river, leaving figaro castle on chocobo, etc

	local cm = aux.colorMath
	local cmblend = cm and (
		(cm.half and 1 or 0)
		| (cm.subtract and 2 or 0)
	)

	for i,zAndLayer in ipairs(aux.zAndLayers) do
		local sheetBlobIndexOffsets = zAndLayer.sheetBlobIndexOffsets
		local numAnimFrames = #sheetBlobIndexOffsets
		if numAnimFrames > 0 then
			local layer = zAndLayer.layer
			local layerInfo = aux.layers[layer]
			if layerInfo then
				if layer == 3 then
					poke(ramaddr'HD2DFlags', 1)
					poke(ramaddr'paletteBlobIndex', paletteAnimBlobIndex)
				end

				if layer == 3 then --0 ~= cm.layer & (1 << (layer-1)) then
					blend(cmblend)
				else
					blend(-1)
					poke(ramaddr'HD2DFlags', HD2DFlags)
				end

				local scrollX, scrollY = 0, 0
				if layer > 1 then
					local scroll = aux.scroll
					local layerscroll = scroll and scroll[layer-1]
					if layerscroll then
						local vel, parallax = layerscroll.vel, layerscroll.parallax
						scrollX = vel[1] * t - (parallax[1] - 16) / 16 * viewX
						scrollY = vel[2] * t - (parallax[2] - 16) / 16 * viewY
						scrollX = scrollX % sizeX
						scrollY = scrollY % sizeY
					end
				end

				local tminx, tminy, tmaxx, tmaxy
				if aux.origSize[1] == 0 then
					tminx, tmaxx = tminBaseX, tmaxBaseX
				else
					tminx, tmaxx = 0, 0
				end
				if aux.origSize[2] == 0 then
					tminy, tmaxy = tminBaseY, tmaxBaseY
				else
					tminy, tmaxy = 0, 0
				end

				tminx -= scrollX
				tminy -= scrollY
				tmaxx -= scrollX
				tmaxy -= scrollY

				local layerPos = self.layersPos[layer]
				local layerVel = self.layersVel[layer]
--local dt = require 'util'.dt -- 1/60
				local dt = 1/60/8
				layerPos.x += layerVel.x * dt
				layerPos.y += layerVel.y * dt

				local sheetIndex = sheetBlobIndexOffsets[(self.animFrameIndex % numAnimFrames) + 1] + baseSheetIndex
				for ty=math.floor(tminy / sizeY),math.ceil(tmaxy / sizeY) do
					for tx=math.floor(tminx / sizeX),math.ceil(tmaxx / sizeX) do
						matpush()
						mattrans(
							-- if layerInfo exists then layerPos should exist too
							-layerPos.x + (tx + math.floor(scrollX / sizeX)) * sizeX,
							-layerPos.y + (ty + math.floor(scrollY / sizeY) + 1) * sizeY,
							self.zOffset + (i-1) * self.zScale
						)
						matscale(1/16, -1/16, 1/16)

						-- TODO here, ripple effects ...
						--  but you have to do that by splitting up per scanline

						--[[ works ish but it's slow
						if layerInfo.wavy then
							local wavyInfo = layer == 3 and self.wavyInfos[2] or self.wavyInfos[1]
							local waveAmpl = wavyInfo.ampl / 16
							local waveSpeed = 2 * math.pi / (wavyInfo.len / 16)
							local waveAngleFreq = 2 * math.pi * (wavyInfo.freq / 16)
							local lastY = 0
							for y=0,sizeY-1 do
								local y0 = y + waveAmpl * math.sin(waveSpeed * y - waveAngleFreq * t)
								local y1 = (y+1) + waveAmpl * math.sin(waveSpeed * (y+1) - waveAngleFreq * t)
								mattrans(0, 16 * (y0 - lastY), 0)
								matpush()
								matscale(1, y1 - y0, 1)
								-- and do delta between two
								tilemap(
									layerInfo.tilemapOfsX,		-- tileX
									layerInfo.tilemapOfsY+y,	-- tileY
									sizeX, 1,					-- tilesWide, tilesHigh
									0, 0,						-- screenX, screenY
									0,							-- tilemapIndexOffset
									true,						-- draw16x16Sprites
									sheetIndex,					-- sheetIndex
									layerInfo.tilemap			-- tilemapIndex
								)
								matpop()
								lastY = y0
							end
						else
						--]]do
							-- [[
							tilemap(
								layerInfo.tilemapOfsX,		-- tileX
								layerInfo.tilemapOfsY,		-- tileY
								sizeX, sizeY,				-- tilesWide, tilesHigh
								0, 0,						-- screenX, screenY
								0,							-- tilemapIndexOffset
								true,						-- draw16x16Sprites
								sheetIndex,					-- sheetIndex
								layerInfo.tilemap			-- tilemapIndex
							)
							--]]
							--[[ will manual tiles be any better?
							for y=0,sizeY-1 do
								for x=0,sizeX-1 do
									--[=[ horribly slow
									tilemap(
										layerInfo.tilemapOfsX+x,	-- tileX
										layerInfo.tilemapOfsY+y,	-- tileY
										1, 1,						-- tilesWide, tilesHigh
										x<<4, y<<4,					-- screenX, screenY
										0,							-- tilemapIndexOffset
										true,						-- draw16x16Sprites
										sheetIndex,					-- sheetIndex
										layerInfo.tilemap			-- tilemapIndex
									)
									--]=]
									-- [=[ also horribly slow
									local tile = tget(layerInfo.tilemap, layerInfo.tilemapOfsX + x, layerInfo.tilemapOfsY + y)
									local spriteX = tile & 0x1f
									local spriteY = (tile >> 5) & 0x1f
									quad(
										x<<4, y<<4,
										16, 16,
										(spriteX << 5) / 32,
										(spriteY << 5) / 32,
										1/16,
										1/16,
										sheetIndex,
										0,	-- orientation2D
										0,	-- paletteOffset
										-1)	-- transparentIndex
									--]=]
								end
							end
							--]]
						end

						matpop()
					end
				end
				if layer == 3 then
					poke(ramaddr'paletteBlobIndex', paletteDynamicBlobIndex)
				end
			end
		end
	end

	blend(-1)
	poke(ramaddr'HD2DFlags', HD2DFlags)
	poke(ramaddr'cullFace', useCullFace)
	poke(ramaddr'paletteBlobIndex', 0)
end

AutogenStage.onClientExitBorder = |:,ent|do
	-- only remap world map edges?
	if self.originalIndex < 3 then
		local x,y,z = ent.pos:unpack()
		x %= self.size.x
		y %= self.size.y
		ent:setPosv(x,y,z)
		if ent.army then
			for _,e in ipairs(ent.army.ents) do
				if e then
					e.followFirst = 0
					e.followLast = 0
				end
			end
		end
	end
end

-- expects integers in numo9 (y-flipped from vanilla) coordinates
-- returns the numo9 8x8 tile (i.e. 10-bits) ... or should I return the 16x6 (8-bits) tile?
AutogenStage.getTile = |:, layer, x, y|do
	-- oh man what a mess ... the autogenSize stuff is for when my Stage's steal a bunch of methods from AutogenStage's
	-- TODO proper way is NOT THIS but instead to reimplement everything for the stage-of-autogen-stage
	if x < 0 or x >= (self.autogenSize or self.size).x
	or y < 0 or y >= (self.autogenSize or self.size).y
	then return end

	local aux = self!.aux
	if not aux.tilePropsDataRelIndex then return end	-- serpent trench doesn't have

	local layerInfo = aux.layers[layer]
	if not layerInfo then return end

	local tx = layerInfo.tilemapOfsX + x
	-- TODO ever need to wrap?
	local ty = layerInfo.tilemapOfsY + (self.autogenSize or self.size).y - 1 - y
	return tget(layerInfo.tilemap, tx, ty)
end

AutogenStage.setTile = |:, layer, x, y, value|do
	if x < 0 or x >= (self.autogenSize or self.size).x
	or y < 0 or y >= (self.autogenSize or self.size).y
	then return end

	local aux = self!.aux
	if not aux.tilePropsDataRelIndex then return end	-- serpent trench doesn't have

	local layerInfo = aux.layers[layer]
	if not layerInfo then return end

	local tx = layerInfo.tilemapOfsX + x
	-- TODO ever need to wrap?
	local ty = layerInfo.tilemapOfsY + (self.autogenSize or self.size).y - 1 - y
	tset(layerInfo.tilemap, tx, ty, value)
end

AutogenStage.getTilePropsForTile55 = |:, tile55|do
	local tile44 = tile55to44(tile55)

	local tilePropsDataBlobIndex = self!.aux.tilePropsDataRelIndex + tilePropsDataBlobBaseIndex
--assert.eq(bloblen('data', tilePropsDataBlobIndex), 512)
	local tilePropsBlobAddr = blobaddr('data', tilePropsDataBlobIndex)

	return peekw(tilePropsBlobAddr + (tile44 << 1))
end

-- expects integers in numo9 (y-flipped from vanilla) coordinates
-- returns for the world x,y
AutogenStage.getTileProps = |:, layer, x, y|do
	local tile55 = self:getTile(layer, x, y)
	if not tile55 then return end
	return self:getTilePropsForTile55(tile55)
end

-- for idleWander characters i.e. npcs
-- expects integers
AutogenStage.canWanderOnto = |:, e, x, y, z|do
	if x < 0 or x >= (self.autogenSize or self.size).x
	or y < 0 or y >= (self.autogenSize or self.size).y
	then return false end

	if not self.originalIndex then
		if not self:canStand(x, y, z) then return false end
	else
		if self.originalIndex > 3 then	 -- world maps have dif flags
			-- instead of canStand (used for battle placement)
			-- use the npc wander flag of the tilemap
			-- ... which layer is the npc on?

			local tileProps = self:getTileProps(1, x, y)
			if tileProps then
				if tileProps == 0xfff7 then return false end	-- impassible
				if tileProps ~= 7 then	-- thru-tile
					local passableNPC = 0 ~= 0x8000 & tileProps
--print('passable at', x, y, ('0x%04x'):format(tileProps), passableNPC)
					if not passableNPC then return false end
				end
			end
		end
	end

	-- and no solid ents at the position to block you
	return not self:hasBlockingEntAtStandPos(e, x, y, z)
end

-- AutogenStage leaves positions as-is
-- in fact, TODO, don't use this at all, put an 'error' here
AutogenStage._2Dto3D_xy = |:, ...| ...
AutogenStage._2Dto3D_z = |:, ...| ...
AutogenStage._2Dto3D = |:, ...| ...

return AutogenStage
