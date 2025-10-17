scene_1 = {}
-- just a random voxelmap / battle tester


-- only call after/within :start
-- (so that stage is set)
scene_1.findPos = |:| do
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


local battleNPCs = table()
scene_1.start = |:| do
	-- set the global here
	
	-- TODO instead of a global, have main collect stages , create and destroy as clients request them.

	--stage = Stage{index=0}	-- sabin's house
	--stage = Stage{index=1}		-- thamasa
	--stage = Stage{index=2}	-- orbonne
	--stage = Stage{index=3}	-- world
	--stage = Stage{index=4}	-- figaro castle library
	stage = Stage{index=6, sheet=10, palette=2}	-- narshe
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

					standPos = self:findPos(),
					dirIndex = math.random(0, 3),
					army = Army{
						affiliation = 'evil'..math.random(4),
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
			standPos = self:findPos(),
			gold = math.random(100) + 10,
			items = {table.pickRandom(items)},
		}
	end

	for i=1,npcCount do
		local npc
		npc = Player(
			table(
				charBaselineStats[math.random(1,14)],
				{
					standPos = self:findPos(),
					wanderIdle = true,
					dirIndex = math.random(0, 3),
					gold = math.random(10),
					job = table.pickRandom(jobs),
					onAct = |ent, otherEnt, client| do
						-- ent == npc
						-- client == client
						if ent.army == client.army then return end
						fork(||do
							local pushWanderIdle = ent.wanderIdle
							ent.wanderIdle = false

							if ent.army.affiliation ~= client.army.affiliation then
								client:dialog("TODO start a battle")
								return
							end
							-- TODO how about progressively adding lines?
							ent:lookAt(otherEnt.pos)
							client:dialog("Hello from #"..i)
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
										client:dialog"Sorry, "..totalPlayerEnts.." is too many mouths to feed."
									else
										-- TODO don't just add the whole army
										-- only add one ent
										-- and then add items/gold if it's the last ent of the army
										local oldArmy = ent.army
										client.army:addEnt(ent)
										-- all ents gone?
										if #oldArmy.ents == 0 then
											-- add items too
											client.army:addArmy(oldArmy)
										end
									end
								end
							end

							ent.wanderIdle = pushWanderIdle
						end)
					end,
					army = Army{
						affiliation = 'good',	-- TODO more affiliations than this, like teams
						items = range(20):mapi(|| table.pickRandom(items)),
					},
				}
			)
		)
		battleNPCs:insert(npc)
	end
end

scene_1.startClient = |:, client| do
	client.canTurnCamera = true
	client.canControlPlayer = true
	
	--client.army:addItems(range(20):mapi(|| table.pickRandom(items)))
	client.army:addItems(items)

	-- debugging - testing multiple parties
	-- this will fail if run twice
	for _,ent in ipairs(battleNPCs) do
		client.armies:insert(ent.army)
		ent.army.client = client
	end

	local player = Player(
		table(
			charBaselineStats[math.random(1,14)],
			{
				standPos = self:findPos(),
				dirIndex = math.random(0, 3),
				army = client.army,
				job = table.pickRandom(jobs),
			}
		):setmetatable(nil)
	)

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
					pos = player.pos,
				}
			end
		end
	end)
--]]

	assert.eq(player, player.army.leader)
trace('created player with sprite', player.anim.name)
end

scene_1.drawBackground = |:, screenWidth, screenHeight| do
	spr(
		716 | (8 << 10),
		0, 0, 20, 10, nil, nil, nil, nil,
		screenWidth / 160,
		screenHeight / 80
	)
end
