local vec3 = require 'vec.vec3'
local Stage = require 'stage'
local anims = require 'anims'
local items = require 'items'
local eventEnv = require 'ff6.event-env'
local setMap = require 'ff6.gamestate'.setMap
local Entity = require 'entity'
local events = require 'ff6.events'
local Treasure = require 'entity.treasure'
local TouchTrigger = require 'entity.touchtrigger'
local gameState = require 'ff6.gamestate'
local getWalkSpeedFromFF6 = gameState!.getWalkSpeedFromFF6
local getDirFromFF6 = gameState!.getDirFromFF6
local vehicleNames = gameState!.vehicleNames
local stageEnv = require 'ff6.stage-env'

return |stageArgs|do
	for mapIndex=0,414 do

		local spawnObjs = table(require('ff6.stage.'..mapIndex))
		local stageArg = assert(spawnObjs:remove(1))
		stageArg = table.union({}, stageArg)
		assert.eq(stageArg.class, 'World')
		stageArg.class = nil
		stageArg.makeAutogenTilemaps = true
		stageArg.voxelmapCullSideFlags = 0
		stageArg.drawBackground = Stage.drawBackground_black

		-- pick which stages to wrap drawing for
		stageArg.drawWrap = ({
			[0] = true,
			[1] = true,
			[2] = true,		-- Serpent Trench
			[56] = true,	-- Figaro Castle: Empty Desert (Figaro Castle excape & Kefka invasion to Narshe)
			[113] = true,	-- Lete River
			[266] = true,	-- Magitek Factory Elevator
		})[mapIndex]

		stageArg.onload = |stage|do
			local npcs = table()
			stage.npcs = npcs
			local doors = table()
			stage.doors = doors
			local treasures = table()
			stage.treasures = treasures
			for _,so in ipairs(spawnObjs) do
				so = table.union({}, so)
				local cl = so.class
				so.class = nil
				so.stage = stage
				if cl == 'NPC' then
					so.standPos = vec3(table.unpack(so.standPos))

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

					local npcID = 'map'..mapIndex..'_npc'..npcIndex
					local events = require 'ff6.events'
					if events[npcID] then
						-- old onAct method
						ent.onAct = |:, ...| stageEnv.npcAct(npcID, self, ...)
					elseif npcIndex then
						-- new onAct method
						local has, mapFuncs = pcall(require, 'ff6.event.'..mapIndex)
						if has
						and type(mapFuncs) == 'table'
						then
							local npcCB = mapFuncs.npc[npcIndex]
							if npcCB then
								ent.onAct = |:, ...| stageEnv.npcAct(npcCB, self, ...)
							end
						end
					end
				elseif cl == 'Treasure' then
					so.standPos = vec3(table.unpack(so.standPos))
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
					treasures:insert(Treasure(so))
				elseif cl == 'TouchTrigger' then
					so.pos = vec3(table.unpack(so.pos))
					so.size = vec3(table.unpack(so.size))

					if so.touchID then
						local touchID = so.touchID
						so.touchID = nil
						so.onPlayerTouch = |...| stageEnv.mapTouch(touchID, ...)
					elseif so.touchIndex then
						local touchIndex = so.touchIndex
						so.touchIndex = nil

						local events = require 'ff6.events'
						local touchCB = events['map'..mapIndex..'_touch'..touchIndex]
						if not touchCB then
							local has, mapFuncs = pcall(require, 'ff6.event.'..mapIndex)
							if has and type(mapFuncs) == 'table' then
								touchCB = mapFuncs.touch![touchIndex]
							end
						end
						if touchCB then
							so.onPlayerTouch = |...| stageEnv.mapTouch(touchCB, ...)
						end
					end

					doors:insert(TouchTrigger(so))
				elseif cl == 'Door' then
					so.pos = vec3(table.unpack(so.pos))
					so.size = vec3(table.unpack(so.size))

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
						eventEnv.addEventThread(|| do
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
					error'idk'
				end
			end
		end

		stageArgs:insert(stageArg)

		local has, mapFuncs = pcall(require, 'ff6.event.'..mapIndex)
		if has
		and mapFuncs
		and type(mapFuncs) == 'table'
		and mapFuncs.start
		then
			events['map'..mapIndex..'_start'] = mapFuncs.start
		end
	end
end
