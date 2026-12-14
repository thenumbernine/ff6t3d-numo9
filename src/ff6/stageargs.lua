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

return |stageArgs, Stages|do
	Stages.stageIndexForOriginalIndex = {}
	Stages.mixing3DStageIndexForOriginalIndex = {}

	for mapIndex=0,414 do
		local found, srcSpawnObjs = pcall(require, 'ff6.stage.'..mapIndex)
		if found then
			local spawnObjs = table(srcSpawnObjs)
			local stageArg = assert(spawnObjs:remove(1))
			stageArg = table.union({}, stageArg)
			assert.eq(stageArg.class, 'World')
			stageArg.class = nil
			stageArg.voxelmapCullSideFlags = stageArg.voxelmapCullSideFlags or 0
			stageArg.drawBackground = Stage[stageArg.drawBackground]
			stageArg.size = vec2(stageArg.size)

			-- Stage only calls this upon load, not upon changing stages
			-- ff6.gamestate calls this upon changing maps (setMap) because it has a lot more vanilla behavior in setMap
			stageArg.onload = |stage, reload, overrideSpawnObjs|do
				-- should be equivalent of `not stageArg.makeAutogenTilemaps`
				local isVoxelmap = not not overrideSpawnObjs

				-- allow the voxelmap calling into this to override spawnObjs with its own
				local spawnObjs = overrideSpawnObjs or spawnObjs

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
						so.standPos = vec3(
							math.floor(so.pos[1]),
							math.floor(so.pos[2]),
							math.floor(so.pos[3] or 0) - 1
							-- z-1 cuz standPos
							-- or if I assign args.pos and just trust it to do the z-1 itself?
						)
						so.pos = nil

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
						so.standPos = vec3(
							math.floor(so.pos[1]),
							math.floor(so.pos[2]),
							math.floor(so.pos[3] or 0) - 1
							-- z-1 cuz standPos
							-- or if I assign args.pos and just trust it to do the z-1 itself?
						)
						so.pos = nil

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
						if not isVoxelmap then
							-- hide treasures, rely on map
							-- TODO .hidden for vanilla only? "scriptHidden" or "ff6Hidden"
							--  and then another for ".invisible" for just show-nothing.
							t.draw = ||do end
						end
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
							so.pos = vec3(so.pos[1], so.pos[2], so.pos[3] or 0)
							so.bbox = box3(so.pos, so.pos + vec3(so.size[1], so.size[2], so.size[3] or 1))
							-- recenter for touch distance sorting
							so.pos = so.bbox:center()
							so.bbox -= so.pos
							so.size = nil

							-- if there's a touch-trigger then there has to be a script for it
							local touchCB = mapFuncs.touch![touchIndex] -- ![] because touch always needs a callback
							so.onPlayerTouch = |...| stageEnv.mapTouch(touchCB, ...)

							doors:insert(TouchTrigger(so))
						end
					elseif cl == 'Door' then
						so.pos = vec3(so.pos[1], so.pos[2], so.pos[3] or 0)
						so.bbox = box3(so.pos, so.pos + vec3(so.size[1], so.size[2], so.size[3] or 1))
						-- recenter for touch distance sorting
						so.pos = so.bbox:center()
						so.bbox -= so.pos
						so.size = nil

						-- notice doorInfo.pos is not flipped (i.e. in original game coords) so setMap() can flip it
						local doorInfo = so.doorInfo
						so.doorInfo = nil
						doorInfo.entrance = true
						so.onPlayerTouch = |touchTriggerEnt, who| do
							-- only operate on human players
							local client = who.client
							if not client then return end
							-- first frame when view isn't yet constructed, dont let this run
							if not gameState.view then return end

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
		end
	end

	-- now load vox stages which will pull info from the non-vox stages
	for mapIndex=0,414 do
		for letter=0,27 do
			local found, srcSpawnObjs = pcall(
				require,
				'ff6.stage.vox-'
				..mapIndex
				..(
					letter==0
					and ''
					or string.char(('a'):byte()+letter-1)
				)
			)
			if not found then break end

			-- same as above for srcSpawnObjs
			local spawnObjs = table(srcSpawnObjs)
			local stageArg = assert(spawnObjs:remove(1))
			stageArg = table.union({}, stageArg)
			assert.eq(stageArg.class, 'World')
			stageArg.class = nil
			stageArg.voxelmapCullSideFlags = stageArg.voxelmapCullSideFlags or 0
			stageArg.drawBackground = Stage[stageArg.drawBackground]
			stageArg.size = vec2(stageArg.size)

			-- replace any "2D-to-3D regions" with entries in here:
			stageArg._2Dto3D_regions ??= {}
			setmetatable(stageArg._2Dto3D_regions, table)
			spawnObjs = spawnObjs:filteri(|o|do
				if o.class ~= '2D-to-3D region' then return true end
				local x, y, z = o.pos[1], o.pos[2], o.pos[3]
				local tx, ty = o.tilePos[1], o.tilePos[2]
				local tw, th = o.tileSize[1], o.tileSize[2]
				y -= th
				local region = {tx, ty, x, y, tw, th, z}
				stageArg._2Dto3D_regions:insert(region)
				return false
			end)

			local has2Dto3DdTheSpawnObjs
			local srcStageArg = stageArgs![Stages.stageIndexForOriginalIndex[mapIndex]]

			-- i made this a generated stage arg, but really just use srcStageArg.size so theres no need to store/risk anything failing
			stageArg.autogenSize = vec2(srcStageArg.size)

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


				-- and now that we have our 2D-3D mappings,
				-- redo our spawnObjs to be compatible with the 3D stage
				-- gotta do this after stage is ctor'd so we can use its _2Dto3D method
				-- BUT onload is called multiple times!
				-- SO only do this the first time!
				-- (i can do this before stage ctor if I just move the 2Dto3D functions into this func, but they are also needed in the event-env and gamestate
				if not has2Dto3DdTheSpawnObjs then
					has2Dto3DdTheSpawnObjs = true
					for i=1,#spawnObjs do
						local so = table.union({}, spawnObjs[i])
						spawnObjs[i] = so
						if so.class == 'NPC'
						or so.class == 'Treasure'
						then
							so.pos = {stage:_2Dto3D(
								math.floor(so.pos[1]),
								math.floor(so.pos[2]),
								math.floor(so.pos[3] or 0)
							)}
							-- then leave the default onload to offset by z-1 and wrap in vec3
						elseif so.class == 'TouchTrigger'
						or so.class == 'Door'
						then
							-- used by class=TouchTrigger and class=Door (both use entity.touchtrigger)
							local pos2Df = vec3(so.pos[1], so.pos[2], so.pos[3] or 0)
							local pos2D = pos2Df:clone():floor()
							--local fpart = pos2Df - pos2D
							local pos3D = vec3(stage:_2Dto3D(pos2D:unpack()))
							if so.size then
								-- TODO if there's piecewise mappings then size won't transform very well...
								local size2D = vec3(so.size[1], so.size[2], so.size[3] or 1)
								local posmax2D = pos2D + size2D - 1
								local posmax3D = vec3(stage:_2Dto3D(posmax2D.x, posmax2D.y, math.max(0, posmax2D.z)))
								local posL = vec3(
									math.min(pos3D.x, posmax3D.x),
									math.min(pos3D.y, posmax3D.y),
									math.min(pos3D.z, posmax3D.z))
								local posR = vec3(
									math.max(pos3D.x, posmax3D.x),
									math.max(pos3D.y, posmax3D.y),
									math.max(pos3D.z, posmax3D.z))
								so.size = {(posR - posL + 1):unpack()}
								so.pos = {posL:unpack()}
							else
								so.pos = {pos3D:unpack()}
							end
							-- ... and let the vanilla loader do the bbox centering etc
						end
					end
				end

				oldOnLoad(stage, reload, spawnObjs)
			end

			stageArgs:insert(stageArg)
			Stages.mixing3DStageIndexForOriginalIndex[mapIndex] = #stageArgs
		end
	end
end
