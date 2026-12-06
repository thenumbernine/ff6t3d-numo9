local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local box3 = require 'vec.box3'
local Stage = require 'stage'
local anims = require 'anims'
local items = require 'items'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local voxelmapIndexForName = require 'blobs'.voxelmapIndexForName
local eventEnv = require 'ff6.event-env'
local setMap = require 'ff6.gamestate'.setMap
local Entity = require 'entity'
local Treasure = require 'entity.treasure'
local TouchTrigger = require 'entity.touchtrigger'
local gameState = require 'ff6.gamestate'
local getWalkSpeedFromFF6 = gameState!.getWalkSpeedFromFF6
local getDirFromFF6 = gameState!.getDirFromFF6
local vehicleNames = gameState!.vehicleNames
local stageEnv = require 'ff6.stage-env'


local initVoxelmapStage = |stageArgs, Stages, mapIndex|do
	local srcStageArg = stageArgs![Stages.stageIndexForOriginalIndex[mapIndex]]
	local stageArg = table.union({}, srcStageArg)
	stageArg.name ..= ' - voxelmap version'
	stageArg.makeAutogenTilemaps = false
	stageArg._2Dto3D_xyofs = vec2()
	return stageArg, srcStageArg
end

local finalizeVoxelmapStage = |stageArgs, Stages, stageArg, srcStageArg|do
	local mapIndex = srcStageArg!.originalIndex
	local autogenPalette = srcStageArg.palette
	local autogenPaletteOffset = srcStageArg.paletteOffset
	local autogenSize = srcStageArg.size:clone()
	local oldOnLoad = srcStageArg.onload

	stageArg.onload = |stage, reload|do
		-- stil keep track of aux for tile props stuff
		local mapAuxInfo = require 'ff6.autogen-stage-aux'
		stage.aux = mapAuxInfo![1+stage!.originalIndex]
		local AutogenStage = require 'ff6.autogen-stage'

		-- (this is in AutogenStage ctor but not (voxelmap) Stage ctor...)
		stage.randomBattleIndex = stageArg.randomBattleIndex
		stage.worldRandomBattles = stageArg.worldRandomBattles

		-- (same as AutogenStage:init)
		-- currently only for autogen stages, so I'll use some generated-stage-specific stuff here ...
		if stage.randomBattleIndex then
			stage.getRandomBattleIndexAndRateModifier = AutogenStage.getRandomBattleIndexAndRateModifier_nonWorld
		elseif stage.worldRandomBattles then
			-- mapIndex = 0 or 1
			assert(stage.originalIndex == 0 or stage.originalIndex == 1, "worldRandomBattles only works for mapIndex 0 or 1, got "..tostring(stage.originalIndex))
			stage.getRandomBattleIndexAndRateModifier = AutogenStage.getRandomBattleIndexAndRateModifier_world
		end

		-- step handles random battles
		stage.doRandomBattleIndex = AutogenStage.doRandomBattleIndex
		stage.doRandomBattle = AutogenStage.doRandomBattle
		stage.onClientStep = AutogenStage.onClientStep
		stage.getTile = AutogenStage.getTile
		stage.setTile = AutogenStage.setTile	-- setting tile will also set props, and those determine passability for now, so do this for now
		stage.getTilePropsForTile55 = AutogenStage.getTilePropsForTile55
		-- this calls getTileProps, which will transform coords
		stage.blocksMovement = AutogenStage.blocksMovement
		-- input is object x,y,z
		-- calls 'canStand' and 'getTileProps' so no need to permute its coords
		stage.canWanderOnto = AutogenStage.canWanderOnto
		-- input is object x,y,z
		-- if we are querying blocked-ness or not then we want to offset
		-- TODO is there any other time we call getTileProps?
		stage.getTileProps = |:, layer, x, y|do
			x, y, z = self:_3Dto2D(x, y, z)
			return AutogenStage.getTileProps(self, layer, x, y)
		end

		-- for debugDraw2D3D
		stage.autogenPalette = autogenPalette
		stage.autogenPaletteOffset = autogenPaletteOffset
		stage.autogenSize = autogenSize
		oldOnLoad(stage, reload)
	end

	stageArgs:insert(stageArg)
	Stages.mixing3DStageIndexForOriginalIndex[mapIndex] = #stageArgs
end


return |stageArgs, Stages|do
	Stages.stageIndexForOriginalIndex = {}
	Stages.mixing3DStageIndexForOriginalIndex = {}

	for isVox=0,1 do
		for mapIndex=0,414 do
			local found, srcSpawnObjs = pcall(require, 'ff6.stage.'..(isVox==1 and 'vox-' or '')..mapIndex)
			if found then
				local spawnObjs = table(srcSpawnObjs)
				local stageArg = assert(spawnObjs:remove(1))
				stageArg = table.union({}, stageArg)
				assert.eq(stageArg.class, 'World')
				stageArg.class = nil
				stageArg.voxelmapCullSideFlags = stageArg.voxelmapCullSideFlags or 0
				stageArg.drawBackground = Stage[stageArg.drawBackground]
				stageArg.size = vec2(stageArg.size)

-- but if I set it here then voxelmap will get it too...
stageArg.palette = paletteBlobIndexForName.map_dynamic
stageArg.paletteOffset = 0

				if isVox == 0 then
					-- Stage only calls this upon load, not upon changing stages
					-- ff6.gamestate calls this upon changing maps (setMap) because it has a lot more vanilla behavior in setMap
					stageArg.onload = |stage, reload|do
						local convertPosAndSize=|soPos, soSize|do
							local pos2D = vec3(soPos)
							local pos3D = vec3(stage:_2Dto3D(pos2D:unpack()))
							local size3D
							if soSize then
								-- TODO if there's piecewise mappings then size won't transform very well...
								local size2D = vec3(soSize)
								local posmax2D = pos2D + size2D - 1
								local posmax3D = vec3(stage:_2Dto3D(posmax2D:unpack()))
								size3D = posmax3D - pos3D + 1
							end
			--print('convertPosAndSize', pos3D, size3D)
							return pos3D, size3D
						end

						local npcs = table()
						stage.npcs = npcs
						local doors = table()
						stage.doors = doors
						local treasures = table()
						stage.treasures = treasures

						--local mapFuncs = pcall(require, 'ff6.event.'..mapIndex) -> (|a,b| a and b)
						local mapFuncs
						xpcall(||do
							mapFuncs = require('ff6.event.'..mapIndex)
						end, |err|do
							if not err:match'module.*not found$' then
								print('failed to require ff6.event.'..mapIndex)
								print(err)
								print(traceback())
							end
						end)

						for _,so in ipairs(spawnObjs) do
							so = table.union({}, so)
							local cl = so.class
							so.class = nil
							so.stage = stage
							if cl == 'NPC' then
								so.standPos = convertPosAndSize(so.standPos)

								so.anim = anims[so.animIndex]
								so.animIndex = nil

								-- "animated" npcs don't have a dir so just use down
								so.dirIndex = getDirFromFF6(so.ff6DirIndex or 2)
								so.ff6DirIndex = nil

								so.walkSpeed = getWalkSpeedFromFF6(so.ff6WalkSpeed)
								so.ff6WalkSpeed = nil

								local npcIndex = so!.npcIndex
								so.npcIndex = nil

								if so.eventVehicle then
									so.eventVehicle = vehicleNames[so.eventVehicle]
								end

								so.solid = true

								local ent = Entity(so)
								npcs:insert(ent)

								-- keep track of this for the sake of push/pop object-scripts when you talk to this npc
								ent.npcIndex = npcIndex

								--local npcCB = mapFuncs?.npc[npcIndex]
								local npcCB = mapFuncs and mapFuncs.npc[npcIndex]
								if npcCB then
									ent.onAct = |:, ...| stageEnv.npcAct(npcCB, self, ...)
								end
							elseif cl == 'Treasure' then
								so.standPos = convertPosAndSize(so.standPos)
								local soItems = so.items
								if soItems then
									so.items = table()
									for i,itemName in ipairs(soItems) do
										local item = items[itemName]
										if item then
											so.items:insert(item)
										else
											print("!!! WARNING !!! couldn't find item "..tostring(itemName))
										end
									end
								end
								local t = Treasure(so)
								-- hide treasures, rely on map
								-- TODO .hidden for vanilla only? "scriptHidden" or "ff6Hidden"
								--  and then another for ".invisible" for just show-nothing.
								t.draw = ||do end
								treasures:insert(t)
							elseif cl == 'TouchTrigger' then
								local touchIndex = so!.touchIndex
								so.touchIndex = nil
								if not mapFuncs then
									print('!!! ERROR !!! map '..mapIndex..' TouchTrigger '..tostring(touchIndex)..' needs mapFuncs')
								elseif not mapFuncs.touch then
									print('!!! ERROR !!! map '..mapIndex..' TouchTrigger '..tostring(touchIndex)..' needs mapFuncs.touch')
								elseif not mapFuncs.touch[touchIndex] then
									print('!!! ERROR !!! map '..mapIndex..' TouchTrigger '..tostring(touchIndex)..' needs mapFuncs.touch['..tostring(touchIndex)..']')
								else
									-- use pos instead of standPos because size is >1x1x1 so position is arbitrary (not dependent on the tile it is "standing" on)
									-- this means z will be 0 instead of -1 for tilemaps
									so.pos, so.size = convertPosAndSize(so.pos, so.size)
									so.bbox = box3(vec3(), so.size)
									so.size = nil

									-- if there's a touch-trigger then there has to be a script for it
									local touchCB = mapFuncs.touch![touchIndex] -- ![] because touch always needs a callback
									so.onPlayerTouch = |...| stageEnv.mapTouch(touchCB, ...)

									doors:insert(TouchTrigger(so))
								end
							elseif cl == 'Door' then
								so.pos, so.size = convertPosAndSize(so.pos, so.size)
								so.bbox = box3(vec3(), so.size)
								so.size = nil

								-- notice doorInfo.pos is not flipped (i.e. in original game coords) so setMap() can flip it
								local doorInfo = so.doorInfo
								so.doorInfo = nil
								doorInfo.entrance = true
								so.onPlayerTouch = |touchTriggerEnt, who| do
									-- only operate on human players
									local client = who.client
									if not client then return end

									-- airship can't trigger doors in world map
									if (who.vehicle or who.eventVehicle) == 'airship' then return end

									-- wait neither this nor its start wont count as an event-script thread...
									-- ... and that means, when start is done, it wont reveal your party
									-- ... and that means we can't just reveal them here either because start might fork and then start's fork would get bad non-leader positions...
									-- but to fix this ...
									-- ... we can
									-- 1) set visibility here
									-- 2) run the start-event on a new thread ...
									-- ... but it is supposed to block sometimes, so bad idea?

									local parentMapPos = gameState.view.standPos:clone()
									eventEnv.run(|| do
										-- TODO setMap is going to change the player stage
										-- and then move the player
										-- but then its touch will continue and keep hitting things from the old stage...

										-- wait for other position setters to finish, esp if you just ended a battle
										--for i=1,5 do yield() end
										setMap(doorInfo)
										-- but doing so messes up view.standPos for assining to parentMapPos so ...
										-- so reset it here
										--[[
										if doorInfo.setParentMap then
											gameState.parentMapPos:set(
												parentMapPos.x,
												gameState.client.stage.size.y-1-parentMapPos.y
											)
										end
										--]]
									end)
								end

								local door = TouchTrigger(so)
								doors:insert(door)
								-- save for debugging
								door.doorInfo = doorInfo
							else
								error('idk what kind of class is '..tostring(cl))
							end
						end
					end


					stageArgs:insert(stageArg)
					Stages.stageIndexForOriginalIndex[mapIndex] = #stageArgs
				elseif isVox == 1 then
					local srcStageArg = stageArgs![Stages.stageIndexForOriginalIndex[mapIndex]]
					finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
				end
			end
		end
	end


--[[
now here separtely, make some 3D versions
for the sake of the new level editor, i should copy args from ff6/stage/*.lua into another location
--]]

	local setIsDay = |stageArg, isDay|do
		if isDay then
			stageArg.drawBackground = Stage.drawBackground_sky
			stageArg.useSunlight = true
			stageArg.useTorch = nil
		else
			stageArg.drawBackground = Stage.drawBackground_black
			stageArg.useSunlight = false
			stageArg.useTorch = 1
		end
	end

	--[[
	local build3Dto2D=|stageArg, srcStageArg|do
		local lookup = {}
		for y=0,srcStageArg.size.y-1 do
			for x=0,srcStageArg.size.x-1 do
				local nx, ny = stageArg:_2Dto3D_xy(x, y, 0)
				if nx ~= x or ny ~= y then
					lookup[nx] ??= {}
					lookup[nx][ny] ??= {}
					lookup[nx][ny] = {x, y}
				end
			end
		end
		stageArg._3Dto2D = |:, x, y, z|do
			local v = lookup[x]?[y]
			if v then return v[1], v[2], 0 end
			return x, y, 0
		end
	end
	--]]

	--[[ WoB
	do
		local mapIndex = 0
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["World of Balance FlatWorld"]
		stageArg.sheet = sheetBlobIndexForName!['World of Balance']
		stageArg.palette = paletteBlobIndexForName!['generated world']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0x20	-- outdoors
		setIsDay(stageArg, true)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end
	--]]

	--[[ Narshe Intro Cliff
	do
		local mapIndex = 18
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe Intro Cliff']
		stageArg.sheet = sheetBlobIndexForName!['Narshe']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0x20	-- outdoors
		setIsDay(stageArg, false)
		stageArg.drawBackground = Stage.drawBackground_narsheIntro
		-- hmmm how to always map directly down to surface of voxelmap?
		-- orig (11,10) -> yflip (11,21) -> 3d (4,12,8)
		-- orig (11,21) -> yflip (11,10) -> 3d (4,1,7)
		stageArg._2Dto3D_xyofs:set(-6, -9)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end
	--]]

	--[[ Narshe
	for _,info in ipairs{
		{Intro=19},
		{WoB=20},
		{WoR=32},
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe']
		stageArg.sheet = sheetBlobIndexForName!['Narshe']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0x20	-- outdoors
		--setIsDay(stageArg, mapIndex ~= 19)	-- intro is night?
		setIsDay(stageArg, true)
		-- orig (37,56) -> yflip (37,7) -> 3d (37,7)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		-- wow this one needs no xyofs ... for the main ground floor at least ....
		-- for the stairs tho ...
		stageArg._2Dto3D_xy = |:, x, y, z|do
			-- stairs to armor shop
			if x == 43 and y >= 43 and y <= 50 then return x, y-4, z end
			-- stairs to Arvis house
			if x == 48 and y >= 35 and y <= 37 then return x, math.clamp(y-1, 34, 35), z end
			if x >= 47 and x <= 48 and y == 38 then return x, y-2, z end
			if x == 47 and y >= 39 and y <= 40 then return x, 37, z end
			if x >= 47 and x <= 50 and y == 41 then return x, y-3, z end
			if x >= 49 and x <= 51 and y >= 39 and y <= 40 then return x, y-3, z end
			if x == 50 and y >= 42 and y <= 43 then return x, y-4, z end
			-- upper ledge
			if x >= 51
			or (x == 50 and y >= 24 and y <= 34)
			or (x == 49 and y >= 24 and y <= 32)
			or (x == 48 and y >= 27 and y <= 31)
			or (x >= 46 and y >= 44)
			-- walkway
			or y == 55
			or (x <= 29 and y >= 51)
			then
				return x, y-4, z
			end
			-- default
			return x, y, z
		end
		-- improvised from the above function
		stageArg._3Dto2D = |:, x, y, z|do
			-- stairs to armor shop
			if x == 43 and y >= 43-4 and y <= 50-4 then return x, y+4, 0 end
			-- stairs to Arvis house
			if x == 48 and y >= 34 and y <= 35 then return x, y+1, 0 end
			if x >= 47 and x <= 48 and y == 36 then return x, y+2, 0 end
			if x == 47 and y == 37 then return x, 39, 0 end
			if x >= 47 and x <= 50 and y == 41-3 then return x, y+3, 0 end
			if x >= 49 and x <= 51 and y >= 39-3 and y <= 40-3 then return x, y+3, 0 end
			if x == 50 and y >= 42-4 and y <= 43-4 then return x, y+4, 0 end
			-- upper ledge
			if x >= 51
			or (x == 50 and y >= 24-4 and y <= 34-4)
			or (x == 49 and y >= 24-4 and y <= 32-4)
			or (x == 48 and y >= 27-4 and y <= 31-4)
			or (x >= 46 and y >= 44-4)
			-- walkway
			or y == 55-4
			or (x <= 29 and y >= 51-4)
			then
				return x, y+4, 0
			end
			-- default
			return x, y, 0
		end
	end
	--]]

	-- Narshe North
	for _,info in ipairs{
		{Intro=39},
		{WoB=21},
		{WoR=33},
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe 2']
		stageArg.sheet = sheetBlobIndexForName!['Narshe']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0x20	-- outdoors
		--setIsDay(stageArg, mapIndex ~= 39)	-- intro is night?
		setIsDay(stageArg, true)
		-- orig (26,52) -> yflip (26,1) -> 3d (10,1)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)

		--stageArg._2Dto3D_xyofs:set(-16, -10)
		stageArg._2Dto3D_xy=|:,x,y,z|do
			if y >= 31 then
				return x-16, y-12, z
			elseif y >= 27 then
				return x-16, y-11, z
			else
				return x-16, y-10, z
			end
		end
		stageArg._3Dto2D=|:,x,y,z|do
			if y >= 31-12 then
				return x+16, y+12, 0
			elseif y >= 27-11 then
				return x+16, y+11, 0
			else
				return x+16, y+10, 0
			end
		end
	end

	-- Narshe North Cave
	for _,info in ipairs{
		-- minecart crossroads:
		{Intro=41},	-- (38, 20)  -> yflip (38, 43)  -> 3d (11, 19)
		{WoB=43},	-- (108, 45) -> yflip (108, 18) -> 3d (11, 19)
		{WoR=36},	-- (108, 45) -> yflip (108, 18) -> 3d (11, 19)
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe North Caves']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		if suffix == 'Intro' then
			stageArg._2Dto3D_xyofs:set(-38+11, -43+19)
		else
			stageArg._2Dto3D_xyofs:set(-108+11, -18+19)
		end
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		-- there's multiple rooms for maps 41,43,36 so we can't only identify them by their map # ...
		stageArg.name = 'Narshe North Cave - '..suffix..' - voxelmap version'
	end

	-- Narshe Tritoch Cave
	for _,info in ipairs{
		-- base of stairs (notice in 2d there's 3 stair tiles while in 3d there's 2 stair tiles)
		{Intro=42},	-- (87, 12) -> y-flipped (87, 51) -> 3d (15,48)
		{WoB=43},	-- (74, 44) -> y-flipped (74, 19) -> 3d (15,48)
		{WoR=36},	-- (74, 44) -> y-flipped (74, 19) -> 3d (15,48)
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe North Caves']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		if suffix == 'Intro' then
			stageArg._2Dto3D_xyofs:set(-87+15, -51+48)
		else
			stageArg._2Dto3D_xyofs:set(-74+15, -19+48)
		end
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		-- there's multiple rooms for maps 42,43,36 so we can't only identify them by their map # ...
		stageArg.name = 'Narshe Tritoch Cave - '..suffix..' - voxelmap version'
	end

	-- Narshe North Cave #2
	for _,info in ipairs{
		{WoB=41},
		{WoR=36},
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe North Caves']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- minecart corner
		-- (63, 11) -> y-flipped (63, 52) -> 3d (28, 19)
		stageArg._2Dto3D_xyofs:set(-63+28, -52+19)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		-- there's multiple rooms for maps 41,36 so we can't only identify them by their map # ...
		stageArg.name = 'Narshe North Cave #2 - '..suffix..' - voxelmap version'
	end

	-- Narshe North Cave #3
	for _,info in ipairs{
		{WoB=41},
		{WoR=36},
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe North Caves']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- corner intersecting exits: (25, 51) -> y-flipped (25, 12) -> 3d (22, 15)
		stageArg._2Dto3D_xyofs:set(-25+22, -12+15)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		-- there's multiple rooms for maps 41,36 so we can't only identify them by their map # ...
		stageArg.name = 'Narshe North Cave #3 - '..suffix..' - voxelmap version'
	end

	-- Narshe North Bridge Cave
	for _,info in ipairs{
		{WoB=41},
		{WoR=36},
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe North Caves']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- box: (114, 12) -> y-flipped (114, 51) -> 3d (27, 31)
		stageArg._2Dto3D_xyofs:set(-114+27, -51+31)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		-- there's multiple rooms for maps 41,36 so we can't only identify them by their map # ...
		stageArg.name = 'Narshe North Bridge Cave - '..suffix..' - voxelmap version'
	end

	-- Narshe Weapon Shop
	do
		local mapIndex = 24
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Weapon Shop"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- table base: (24, 9) -> y-flipped (24, 54) -> 3d (2, 20)
		stageArg._2Dto3D_xyofs:set(-24+2, -54+20)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe Weapon Shop - voxelmap version'
	end

	-- Narshe Weapon Shop Room #2
	do
		local mapIndex = 24
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Weapon Shop"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- pisspot: (47, 49) -> y-flipped (47, 14) -> 3d (10, 12)
		stageArg._2Dto3D_xyofs:set(-47+10, -14+12)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe Weapon Shop Room #2 - voxelmap version'
	end

	-- Narshe Armor Shop
	do
		local mapIndex = 25
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Armor Shop"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- counter corner: (8, 8) -> y-flipped (8, 55) -> 3d (5, 19)
		stageArg._2Dto3D_xyofs:set(-8+5, -55+19)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end

	-- Narshe Item Shop
	do
		local mapIndex = 26
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Item Shop"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- counter corner: (45, 9) -> y-flipped (45, 54) -> 3d (4, 8)
		stageArg._2Dto3D_xyofs:set(-45+4, -54+8)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end

	-- Narshe Relic Shop
	do
		local mapIndex = 27
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Relic Shop"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- counter corner: (65, 8) -> y-flipped (65, 55) -> 3d (11, 10)
		stageArg._2Dto3D_xyofs:set(-65+11, -55+10)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end

	-- Narshe Inn
	do
		local mapIndex = 28
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Inn"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- counter corner: (5, 39) -> y-flipped (5, 14) -> 3d (3, 10)
		stageArg._2Dto3D_xyofs:set(-5+3, -14+10)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end

	-- Narshe Treasure House
	do
		local mapIndex = 30
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Treasure House"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- armor: (76, 9) -> y-flipped (76, 54) -> 3d (1, 12)
		stageArg._2Dto3D_xyofs:set(-76+1, -54+12)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe Treasure House - voxelmap version'
	end

	-- Narshe Arvis' House
	do
		local mapIndex = 30
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Arvis' House"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe Indoors']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- fireplace: (62, 35) -> y-flipped (62, 28) -> 3d (10, 8)
		stageArg._2Dto3D_xyofs:set(-62+10, -28+8)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = "Narshe Arvis' House - voxelmap version"
	end

	-- Narshe Old Man's House
	do
		local mapIndex = 30
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Old Man's House"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- clock: (83, 31) -> y-flipped (83, 32) -> 3d (6, 19)
		stageArg._2Dto3D_xyofs:set(-83+6, -32+19)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = "Narshe Old Man's House - voxelmap version"
	end

	-- Narshe Elder's House
	do
		local mapIndex = 30
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Elder's House"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- fireplace: (109, 13) -> y-flipped (109, 50) -> 3d (7, 16)
		stageArg._2Dto3D_xyofs:set(-109+7, -50+16)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = "Narshe Elder's House - voxelmap version"
	end

	-- Tutorial House Main
	do
		local mapIndex = 104
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Tutorial House"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe Indoors']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- pissbucket: (106, 47) -> y-flipped (106, 16) -> 3d (23, 9)
		stageArg._2Dto3D_xyofs:set(-106+23, -16+9)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end

	-- Tutorial House Rooms #1-#3
	for _,mapIndex in ipairs{105, 106, 107} do
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Narshe Tutorial House"]
		stageArg.sheet = sheetBlobIndexForName!['Narshe Indoors']
		stageArg.palette = paletteBlobIndexForName!['Narshe Indoors']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- pisspot: (61, 28) -> y-flipped (61, 35) -> 3d (9, 21)
		if mapIndex == 105 then
			stageArg._2Dto3D_xyofs:set(-61+9, -35+21)
		elseif mapIndex == 106 then
			stageArg._2Dto3D_xyofs:set(-61+19, -35+21)
		elseif mapIndex == 107 then
			stageArg._2Dto3D_xyofs:set(-61+29, -35+21)
		end
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
	end

	-- Narshe West Cave #1
	for _,info in ipairs{
		{WoB=50},	-- 1:1 with voxelmap
		{WoR=38},	-- many:1 with voxelmap
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe West Caves #1 & #2']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- save point: (66, 41) -> y-flipped (66, 22) -> 3d (39, 31)
		stageArg._2Dto3D_xyofs:set(-66+39, -22+31)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe West Cave #1 - '..suffix..' - voxelmap version'
	end

	-- Narshe Security Checkpoint
	for _,info in ipairs{
		{WoB=49},	-- 1:1 with voxelmap
		{WoR=38},	-- many:1 with voxelmap
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe West Caves #1 & #2']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- beneath door: (111, 12) -> y-flipped (111, 51) -> 3d (10, 44)
		stageArg._2Dto3D_xyofs:set(-111+10, -51+44)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe Security Checkpoint - '..suffix..' - voxelmap version'
	end

	-- Narshe West Cave #2
	for _,info in ipairs{
		{WoB=48},	-- 1:1 with voxelmap
		{WoR=38},	-- many:1 with voxelmap
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe West Caves #1 & #2']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- center of brdige: (86, 22) -> y-flipped (86, 41) -> 3d (17, 12)
		stageArg._2Dto3D_xyofs:set(-86+17, -41+12)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe West Cave #2 - '..suffix..' - voxelmap version'
	end

	-- Narshe Moogle Cave 3-Way Battle
	for _,info in ipairs{
		{WoB=51},	-- 1:1
		{WoR=37},	-- 1:1
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe Moogle Caves']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- terra: (14, 12) -> y-flipped (14, 51) -> 3d (29, 33)
		stageArg._2Dto3D_xyofs:set(-14+29, -51+33)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe Moogle Caves 3-Way Battle - '..suffix..' - voxelmap version'
	end

	-- Narshe Moogle Cave
	for _,info in ipairs{
		{WoB=52},	-- 1:1
		{WoR=44},	-- 1:1
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe Moogle Caves']
		stageArg.sheet = 113	-- 2d level's sheet
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- mog: (121, 46) -> y-flipped (121, 17) -> 3d (29, 54)
		stageArg._2Dto3D_xyofs:set(-121+29, -17+54)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = 'Narshe Moogle Caves - '..suffix..' - voxelmap version'
	end

	-- Narshe West Cave #3
	for _,info in ipairs{
		{WoB=41},
		{WoR=36},
	} do
		local suffix, mapIndex = next(info)
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!['Narshe West Caves']
		stageArg.sheet = sheetBlobIndexForName!['Narshe Mines']
		stageArg.palette = paletteBlobIndexForName!['Narshe Mines']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0xff	-- indoors
		setIsDay(stageArg, false)
		-- tile under switch: (5, 29) -> y-flipped (5, 34) -> 3d (5, 7)
		stageArg._2Dto3D_xyofs:set(-5+5, -34+7)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		-- map 41 & 36 have multiple rooms & voxelmaps so the voxelmap stages need unique names
		stageArg.name = 'Narshe West Cave #3 - '..suffix..' - voxelmap version'
	end


	-- TODO Narshe North Mountain & Cliff

--[[ Figaro Castle stages:
everything8215<->fantasy-console names: layout=tilemap, tileset=16x16-sheet, gfx=8x8-sheet

OUTDOORS:

54 = "submersion mode engaged" map					(layout=105,106;	tileset=0,0;	gfx=0,1,2,3;		palette=0)
55 = figaro castle default outdoors					(layout=11,12;		tileset=0,0;	gfx=0,1,2,3;		palette=0)
56 = kefka marching to narshe through the desert	(layout=159,0;		tileset=0,0;	gfx=0,1,2,3;		palette=0)

INDOORS:

maps=57,58,59,60:									(layout=19,20;		tileset=10,11;	gfx=15,16,17,18;	palette=6)
(top row)
59	figaro left shop
59	figaro room before throneroom
59	figaro right shop
57	figaro matron's room
59	figaro stairs down-left beneath library
60	figaro door right of main, to library
59	figaro stairs up above throneroom
(bottom row)
59	figaro entrance hallway
59	figaro door left of main room with 4 beds.
59	figaro stairs down-right beneath 4 beds
59	figaro stairs up-right: right tower's bedroom
58	figaro throneroom

maps=61,62,63,64,65,66: 							(layout=87,88;		tileset=31,32;	gfx=15,16,17,18;	palette=6)
(top row)
62	figaro basement room before engine
64	figaro basement engine
63	figaro stairs down-left from basement
63	figaro stairs down-right from basement
65	figaro basement engine treasure room
63	figaro basement south treasure room
	(bad gfx) opera changing room
	(bad gfx) opera stairs up-left to rafters
	(bad gfx) opera stairs up-right to switches
(bottom row)
61	figaro "that's danger" room
61	figaro prison
	(bad gfx) opera main room
	south-figaro basement treasure room
	south-figaro prison treasure room
66	figaro basement upper-left regal-crown room

67 = figaro nighttime coin-flipping flashback scene	(layout=105,349;	tileset=0,42;	gfx=0,1,53,64;		palette=0)
--]]

	do
		local mapIndex = 55
		local stageArg, srcStageArg = initVoxelmapStage(stageArgs, Stages, mapIndex)
		stageArg.voxelmapIndex = voxelmapIndexForName!["Figaro Castle"]
		stageArg.sheet = sheetBlobIndexForName!['Figaro Castle']
		stageArg.palette = paletteBlobIndexForName!['Figaro Castle']
		stageArg.paletteOffset = 0
		stageArg.voxelmapCullSideFlags = 0x20	-- outdoors
		setIsDay(stageArg, false)
		finalizeVoxelmapStage(stageArgs, Stages, stageArg, srcStageArg)
		stageArg.name = "Figaro Castle - voxelmap version"

		-- TODO:
		stageArg._2Dto3D_xy=|:,x,y,z|do
			if x >= 26 and x <= 30 and y <= 25 then
				-- front door area, first step, 2d y-flipped (28, 22) -> 3d (39, 15)
				return x-28+39, y-22+15, z
			else
				-- TODO
				return x, y, z
			end
		end
		stageArg._3Dto2D=|:,x,y,z|do
			if x >= 26-28+39 and x <= 30-28+39 and y <= 25-22+15 then
				return x+28-39, y+22-15, 0
			else
				-- TODO
				return x, y, 0
			end
		end
	end
end
