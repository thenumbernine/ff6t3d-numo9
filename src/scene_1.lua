local range = require 'ext.range'
local vec3 = require 'vec.vec3'
local Player = require 'player'
local Treasure = require 'treasure'
local Monster = require 'monster'
local monsterStats = require 'monsterstats'.monsterStats
local Army = require 'army'
local BattleEnt = require 'battleent'
local charBaselineStats = require 'charstats'.charBaselineStats
local expForLevelUp = require 'charstats'.expForLevelUp
local items = require 'items'
local jobs = require 'jobs'


local scene_1 = {}
-- just a random voxelmap / battle tester

-- only call after/within :start
-- (so that stage is set)
local findPos = |canStands| do
	local stage = scene_1!.stage
	for try=1,100 do
		local x,y,z = canStands:pickRandom():unpack()
		local entsAtPos = stage:entsAtPos(x,y,z)
		if #entsAtPos == 0 then
			return vec3(x,y,z)
		end
	end
	error'failed to find a place to stand'
end

scene_1.monsterCount = 10
scene_1.treasureCount = 5
scene_1.npcCount = 20

local makeGoodNPC = |stage, canStands|do
	local npc
	npc = BattleEnt(
		table(
			charBaselineStats[math.random(1,14)],
			{
				stage = stage,

				--level = 20,
				exp = table.sub(expForLevelUp, 1, 20):sum(),
				standPos = findPos(canStands),
				wanderIdle = true,
				dirIndex = math.random(0, 3),
				job = table.pickRandom(jobs),
				onAct = BattleEnt.recruitableOnAct,
				army = Army{
					affiliation = 'good',	-- TODO more affiliations than this, like teams
					player = Player(),		-- dummy player for battle-able NPCs
				},
			}
		)
	)
	return npc
end

scene_1.stageName = "Narshe"
--self.stage = loadStage(stageIndexForName!["Sabin's House"])
--self.stage = loadStage(stageIndexForName!["Thamasa"])
--self.stage = loadStage(stageIndexForName!["Orbonne Monestary"])
--self.stage = loadStage(stageIndexForName!["Temp Procedural World"])
--self.stage = loadStage(stageIndexForName!["Figaro Castle Library"])
--self.stage = loadStage(stageIndexForName!["Narshe"])
--self.stage = loadStage(stageIndexForName!["World of Balance Cube Side 1"])

scene_1.isDay = true

scene_1.start = |:| do
	-- set the global here
	local loadStage = require 'stages'.loadStage
	local stageIndexForName = require 'stages'.stageIndexForName

	-- TODO instead of a global, have main collect stages , create and destroy as clients request them.

	self.stage = loadStage(stageIndexForName![self.stageName])

	local Stage = require 'stage'
	self.stage.drawBackground = Stage.drawBackground_sky

	-- this is for rnadom monster generation ... hmm ...
	-- ...
	-- how to do random monters on the world map?
	self.stage.canStands ??= self.stage:buildCanStands()
	--[[ world map
	self.stage = loadStage(stageIndexForName!["World of Balance Cube"])
	-- don't buildCanStands here
	-- insetad just make a grid of them. much faster.
	HD2DFlags=0
	--]]

	if self.isDay then
		pokef(ramaddr'lightAmbientColor', .6)
		pokef(ramaddr'lightAmbientColor'+4, .5)
		pokef(ramaddr'lightAmbientColor'+8, .4)
	else
		pokef(ramaddr'lightAmbientColor', .4)
		pokef(ramaddr'lightAmbientColor'+4, .3)
		pokef(ramaddr'lightAmbientColor'+8, .2)
	end

	for i=1,self.monsterCount do
		local monsterIndex = math.random(0, #monsterStats-1)	-- 0-based
		local e = Monster(
			table.union(
				{},
				monsterStats![1+monsterIndex],
				{
					-- TODO copy over attacks somehow
					-- how to even register them as jobs?
					-- as a spell? in one of the magic skills?
					-- hmm

					--level = 20,
					exp = table.sub(expForLevelUp, 1, 20):sum(),

					stage = self.stage,
					standPos = findPos(self.stage.canStands),
					dirIndex = math.random(0, 3),
					army = Army{
						affiliation = 'evil'..math.random(4),
						player = Player(),	-- dummy player for enemies
					},
				}
			)
		)
		-- TODO monster jobs
		-- until then, just clear the anim to use the spriteIndex
		e.anim = nil
	end

	-- TODO enumerate stand-able-surfaces, or flood-fill by movement ...
	for i=1,self.treasureCount do
		local e = Treasure{
			stage = self.stage,
			standPos = findPos(self.stage.canStands),
			gold = math.random(100) + 10,
			items = {table.pickRandom(items)},
		}
	end

	for i=1,self.npcCount do
		makeGoodNPC(self.stage, self.stage.canStands)
	end

	if self.formationIndex then
		local formationPos = self.stage.canStands:pickRandom()
print('making formation npc at', formationPos)
		local Entity = require 'entity'
		Entity{
			stage = self.stage,
			standPos = formationPos,
			anim = require 'anims'.merchant,
			palette = 0,
			paletteOffset = 0,--256 - 16,
			onAct = |ent, otherEnt, client|do
				if not client then return end
				-- formation battle with our formation index...
				Stage.battleAgainstFormation(client, self.formationIndex)
			end,
		}
	end
end

scene_1.startClient = |:, client, loaded| do
	-- give client background, voxel flags, etc
	client:refreshStage(self.stage)

	client.canTurnCamera = true
	client.canControlLeader = true

	-- maybe this should be stageArgs:startClient?
	-- maybe scene should turn into stageArgs, or stageArgs turn into sceneArgs?
	client.useSunlight = self.isDay
	--client.useSunlight = stageArgs[stageIndexForName!["Narshe"]].useSunlight
	if not self.isDay then
		--client.useTorch = 1	-- point light around player
		client.useTorch = 2	-- spot light on player
	end

	-- new game?
	if not loaded then
		--client.player:addItems(range(20):mapi(|| table.pickRandom(items)))
		client.player:addItems(items)

		local npc = makeGoodNPC(self.stage, self.stage.canStands)
		client.army:mergeArmy(npc.army)
		assert.eq(npc, npc.army.leader)
	end
end

return scene_1
