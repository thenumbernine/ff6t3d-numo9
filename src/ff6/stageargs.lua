return |stageArgs|do
	local Stage = require 'stage'

	-- generated with ff6t3d/scripts/build-stages.lua
	setfenv(1, require 'ff6.stage-env')

	for mapIndex=0,414 do

		local spawnObjs = table(require('ff6.stage.'..mapIndex))
		local stageArg = assert(spawnObjs:remove(1))
		stageArg = table.union({}, stageArg)
		assert.eq(stageArg.class, 'World')
		stageArg.class = nil
		stageArg.makeAutogenTilemaps = true
		stageArg.voxelmapCullSideFlags = 0
		stageArg.drawBackground = Stage.drawBackground_black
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

					so.dirIndex = getDirFromFF6(so.ff6DirIndex)
					so.ff6DirIndex = nil

					so.walkSpeed = getWalkSpeedFromFF6(so.ff6WalkSpeed)
					so.ff6WalkSpeed = nil

					local npcID = so!.npcID
					so.npcID = nil
					so.onAct = |...| npcAct(npcID, ...)

					if so.eventVehicle then
						so.eventVehicle = vehicleNames[so.eventVehicle]
					end

					npcs:insert(Entity(so))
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

					local touchID = so.touchID
					so.touchID = nil
					so.onPlayerTouch = |...| mapTouch(touchID, ...)

					doors:insert(TouchTrigger(so))
				elseif cl == 'Door' then
					so.pos = vec3(table.unpack(so.pos))
					so.size = vec3(table.unpack(so.size))

					local doorInfo = so.doorInfo
					so.doorInfo = nil
					so.onPlayerTouch = entranceSetMap(doorInfo)
					doors:insert(TouchTrigger(so))
				else
					error'idk'
				end
			end
		end

		stageArgs:insert(stageArg)
	end
end
