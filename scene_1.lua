scene_1 = {}
-- just a random voxelmap / battle tester
do	-- TODO FILE SCOPE PLEASE

-- only call after/within :start
-- (so that stage is set)
local findPos = |:| do
	for try=1,100 do
		local x,y,z = stage.canStands:pickRandom():unpack()
		if #entsAtPos(x,y,z) == 0 then
			return vec3(x,y,z)
		end
	end
	error'failed to find a place to stand'
end

local monsterCount = 5
local treasureCount = 5
local npcCount = 20

local lastNPCIndex = 0
local makeGoodNPC = |client|do
	lastNPCIndex += 1
	local npc
	npc = BattleEnt(
		table(
			charBaselineStats[math.random(1,14)],
			{
				standPos = findPos(),
				wanderIdle = true,
				dirIndex = math.random(0, 3),
				job = table.pickRandom(jobs),
				onAct = |ent, otherEnt, client| do

					-- if we're in our client's current-army's ents then do nothing, cuz we're following
					-- otherwise, if we're a client, but in a dif army, then let him choose to steal us to the clients current army
					if client.army.ents:find(ent) then return end

					fork(||do
						local pushWanderIdle = ent.wanderIdle
						ent.wanderIdle = false

						if ent.army.affiliation ~= client.army.affiliation then
							client:dialog("TODO start a battle")
						else
							-- TODO how about progressively adding lines?
							ent:lookAt(otherEnt.pos)
							client:dialog("Hello from #"..lastNPCIndex)
							local result = client:prompt(
								{'Yes', 'No'},
								"Can I join your party?"
							)
							if result == 'Yes' then
								if #client.army.ents >= Client.maxArmySize then
									client:dialog"Sorry, your party is full."
								else
									local totalPlayerEnts = client.armies:mapi(|army| #army.ents):sum()
									if totalPlayerEnts >= Client.maxTeamSize then
										client:dialog("Sorry, "..totalPlayerEnts.." is too many mouths to feed.")
									else
										-- TODO don't just add the whole army
										-- only add one ent
										-- and then add items/gold if it's the last ent of the army
										local oldArmy = ent.army
										client.army:addEnt(ent)
										-- all ents gone?
										if #oldArmy.ents == 0 then
											-- add items too
											client.army:mergeArmy(oldArmy)
										end
									end
								end
							end
						end

						ent.wanderIdle = pushWanderIdle
					end)
				end,
				army = Army{
					affiliation = 'good',	-- TODO more affiliations than this, like teams
					player = Player(),		-- dummy player for battle-able NPCs
				},
			}
		)
	)
	return npc
end

scene_1.start = |:| do
	-- set the global here

	-- TODO instead of a global, have main collect stages , create and destroy as clients request them.

	--stage = Stage{index=0}	-- sabin's house
	--stage = Stage{index=1}		-- thamasa
	--stage = Stage{index=2}	-- orbonne
	--stage = Stage{index=3}	-- world
	--stage = Stage{index=4}	-- figaro castle library
	stage = Stage{index=6, sheet=10, palette=2}	-- narshe
	self.drawBackground = self.drawBackground_black
	--[[ world map
	stage = Stage{index=5, sheet=9, palette=1}
	useHardwareLighting=0
	-- world of balance as a cube (needs the lightmap to step back a bit)
	-- so i could rotate the voxelmap model and then rotate the stand direction and rotate the surfaces or...
	-- ... or just rotate the voxels inside
	-- rot ident = north side
	-- rot X = idk which longitude side
	-- rot Z X = vector side
	-- rot Z(2) X = veldt side
	-- rot Z(3) X = west / dragon side
	stage:rotateVoxelsZ()	-- why doesn't Z(3) do the same as Z three times?
	stage:rotateVoxelsZ()
	stage:rotateVoxelsZ()
	stage:rotateVoxelsX()
	--]]
	stage:buildCanStand()

	--[[ daytime?
	makeSunLight()
	pokef(ramaddr'lightAmbientColor', .6)
	pokef(ramaddr'lightAmbientColor'+4, .5)
	pokef(ramaddr'lightAmbientColor'+8, .4)
	--]]
	-- [[ night time?  below in startClient, set useTorch
	pokef(ramaddr'lightAmbientColor', .4)
	pokef(ramaddr'lightAmbientColor'+4, .3)
	pokef(ramaddr'lightAmbientColor'+8, .2)
	--]]

	for i=1,monsterCount do
		local monsterIndex = math.random(0, #monsterStats-1)	-- 0-based
		local stats = monsterStats![1+monsterIndex]
		local sheetInfo = monsterSheetInfo![monsterSheetInfoIndex![1+monsterIndex]]

		local e = Monster(
			table(
				stats,
				{
					spriteIndex =
						sheetInfo.pos[1]
						| (sheetInfo.pos[2] << 5)
						| (sheetInfo.sheet << 10),
					palette = sheetInfo.sheet - 8,
					spriteWidth = sheetInfo.size[1],
					spriteHeight = sheetInfo.size[2],

					-- TODO copy over attacks somehow
					-- how to even register them as jobs?
					-- as a spell? in one of the magic skills?
					-- hmm

					standPos = findPos(),
					dirIndex = math.random(0, 3),
					army = Army{
						affiliation = 'evil'..math.random(4),
						player = Player(),	-- dummy player for enemies
					},

				}
			):setmetatable(nil)
		)
		-- TODO monster jobs
		-- until then, just clear the anim to use the spriteIndex
		e.anim = nil
	end

	-- TODO enumerate stand-able-surfaces, or flood-fill by movement ...
	for i=1,treasureCount do
		local e = Treasure{
			standPos = findPos(),
			gold = math.random(100) + 10,
			items = {table.pickRandom(items)},
		}
	end

	for i=1,npcCount do
		makeGoodNPC()
	end
end

scene_1.startClient = |:, client| do
	client.canTurnCamera = true
	client.canControlLeader = true
	--client.useTorch = 1	-- point light around player
	client.useTorch = 2	-- spot light on player

	--client.army:addItems(range(20):mapi(|| table.pickRandom(items)))
	client.player:addItems(items)

	local npc = makeGoodNPC()
	client.army:mergeArmy(npc.army)

	--[[ test billboard text
	fork(||do
		local lastTime = time() // 1
		while true do
			flip()
			local thisTime = time() // 1
			if thisTime ~= lastTime then
				lastTime = thisTime
				TextObj{
					text = 'testing',
					pos = npc.pos,
				}
			end
		end
	end)
--]]

	assert.eq(npc, npc.army.leader)
trace('created player with sprite', npc.anim.name)
end

-- TODO superclass? since scene_2 uses this too
scene_1.drawBackground_black = |:, screenWidth, screenHeight| do
	cls(colors.black)
end

scene_1.drawBackground_sky = |:, screenWidth, screenHeight| do
	spr(
		716 | (8 << 10),
		0, 0, 20, 10,
		0,
		screenWidth / 160,
		screenHeight / 80
	)
end
scene_1.drawBackground = scene_1.drawBackground_sky

end
