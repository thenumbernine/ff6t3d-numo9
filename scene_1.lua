scene_1 = {}
-- just a random voxelmap / battle tester
do	-- TODO FILE SCOPE PLEASE

-- only call after/within :start
-- (so that stage is set)
findPos = || do
	local stage = scene_1!.stage
	for try=1,100 do
		local x,y,z = stage.canStands:pickRandom():unpack()
		if #stage:entsAtPos(x,y,z) == 0 then
			return vec3(x,y,z)
		end
	end
	error'failed to find a place to stand'
end

local monsterCount = 5
local treasureCount = 5
local npcCount = 20

local makeGoodNPC = |stage|do
	local npc
	npc = BattleEnt(
		table(
			charBaselineStats[math.random(1,14)],
			{
				stage = stage,

				level = 20,
				exp = table.sub(expForLevelUp, 1, 20):sum(),
				standPos = findPos(),
				wanderIdle = true,
				dirIndex = math.random(0, 3),
				job = table.pickRandom(jobs),
				onAct = recruitableOnAct,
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

	--self.stage = loadStage(0)	-- sabin's house
	--self.stage = loadStage(1)	-- thamasa
	--self.stage = loadStage(2)	-- orbonne
	--self.stage = loadStage(3)	-- world
	--self.stage = loadStage(4)	-- figaro castle library
	self.stage = loadStage(6)	-- narshe
	self.drawBackground = self.drawBackground_black
	--self.drawBackground = self.drawBackground_sky
	--[[ world map
	self.stage = loadStage(5)
	HD2DFlags=0
	-- world of balance as a cube (needs the lightmap to step back a bit)
	-- so i could rotate the voxelmap model and then rotate the stand direction and rotate the surfaces or...
	-- ... or just rotate the voxels inside
	-- rot ident = north side
	-- rot X = idk which longitude side
	-- rot Z X = vector side
	-- rot Z(2) X = veldt side
	-- rot Z(3) X = west / dragon side
	self.stage:rotateVoxelsZ()	-- why doesn't Z(3) do the same as Z three times?
	self.stage:rotateVoxelsZ()
	self.stage:rotateVoxelsZ()
	self.stage:rotateVoxelsX()
	--]]

	-- [[ daytime?
	pokef(ramaddr'lightAmbientColor', .6)
	pokef(ramaddr'lightAmbientColor'+4, .5)
	pokef(ramaddr'lightAmbientColor'+8, .4)
	--]]
	--[[ night time?  below in startClient, set useTorch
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
					stage = self.stage,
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

					level = 20,
					exp = table.sub(expForLevelUp, 1, 20):sum(),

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
			stage = self.stage,
			standPos = findPos(),
			gold = math.random(100) + 10,
			items = {table.pickRandom(items)},
		}
	end

	for i=1,npcCount do
		makeGoodNPC(self.stage)
	end
end

scene_1.startClient = |:, client, loaded| do
	client.canTurnCamera = true
	client.canControlLeader = true
	client.useSunlight = true
	--client.useTorch = 1	-- point light around player
	--client.useTorch = 2	-- spot light on player

	if not loaded then
		--client.player:addItems(range(20):mapi(|| table.pickRandom(items)))
		client.player:addItems(items)

		local npc = makeGoodNPC(self.stage)
		client.army:mergeArmy(npc.army)
		assert.eq(npc, npc.army.leader)
	end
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
