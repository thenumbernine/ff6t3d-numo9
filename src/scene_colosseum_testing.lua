--[[
TODO rename 'scene' to 'gamemode' or something
--]]
local range = require 'ext.range'
local vec3 = require 'vec.vec3'
local ClientAbs = require 'clientabs'
local charBaselineStats = require 'charstats'.charBaselineStats
local expForLevelUp = require 'charstats'.expForLevelUp
local items = require 'items'
local jobs = require 'jobs'
local fork = require 'util'.fork
local Army = require 'army'
local Treasure = require 'entity.treasure'
local Monster = require 'entity.monster'
local BattleEnt = require 'entity.battle'


local scene = {}
-- just a random voxelmap / battle tester

-- only call after/within :start
-- (so that stage is set)
local findPos = |canStands| do
	local stage = scene!.stage
	for try=1,100 do
		local x,y,z = canStands:pickRandom():unpack()
		local entsAtPos = stage:entsAtPos(x,y,z)
		if #entsAtPos == 0 then
			return vec3(x,y,z)
		end
	end
	error'failed to find a place to stand'
end

scene.treasureCount = 10
scene.npcCount = 20

local makeGoodNPC = |stage, canStands|do
	local npc
	npc = BattleEnt(
		table(
			charBaselineStats[math.random(1,14)],
			{
				stage = stage,

				-- TODO why isn't it growing hp/mp?
				-- I think setting level will short-circuit setting exp-for-leve
				-- because the exp-for-level hp-mp up compmares current level with should-be level for the exp...
				--level = 20,
				addExp = table.sub(expForLevelUp, 1, 20):sum(),
				standPos = findPos(canStands),
				wanderIdle = true,
				dirIndex = math.random(0, 3),
				anim = require 'anims'[math.random(21)],
				job = table.pickRandom(jobs),
				jobInfo = table.mapi(jobs, |job,i|do
					local jp = 10000
					return {
						unlocked = true,
						jp = jp,
						jpTotal = jp,
					}, job.name
				end):setmetatable(nil),
				onAct = BattleEnt.recruitableOnAct,
				army = Army{
					affiliation = 'good',		-- TODO more affiliations than this, like teams
					client = ClientAbs(),		-- dummy client for battle-able NPCs
				},
			}
		)
	)
	return npc
end

scene.stageName = "Colosseum"

scene.isDay = true

scene.start = |:| do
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

	self.enterCanStands = self.stage.canStands:filteri(|v| v.y < 32)

	-- TODO enumerate stand-able-surfaces, or flood-fill by movement ...
	for i=1,self.treasureCount do
		local e = Treasure{
			stage = self.stage,
			standPos = findPos(self.enterCanStands),
			gold = math.random(100) + 10,
			items = {table.pickRandom(items)},
		}
	end

	for i=1,self.npcCount do
		makeGoodNPC(self.stage, self.enterCanStands)
	end

	local Entity = require 'entity'

	Entity{
		stage = self.stage,
		standPos = vec3(33, 11, 2),
		anim = require 'anims'.merchant,
		onAct = |ent, otherEnt, client|do
			if not client then return end
			local vehicle = client:prompt({'none', 'magitek', 'chocobo'}, 'Require a vehicle?')
			if vehicle then
				for _,e in ipairs(client.army.ents) do
					if e then
						e.vehicle = vehicle
					end
				end
			end
		end,
	}

	Entity{
		stage = self.stage,
		standPos = vec3(32, 11, 2),
		anim = require 'anims'.merchant,
		onAct = |ent, otherEnt, client|do
			if not client then return end

			local monsterStats = require 'monsterstats'.monsterStats
			local sep = ''
			local formationNames = table()
			local formations = require 'ff6.monster-formations'.formations
			for formationIndex=0,0x23f do	-- numMonsterBattleFormations
				-- this is all still very ugly.
				-- maybe I should just allocate the Monster objects and get their name...
				-- but that'd be very bloated
				-- hmmmmmmmm
				local formation = formations![1+formationIndex]
				local s = '#'..formationIndex..': '
				-- add monsters
				for formationIndex=0,5 do
					local monsterIndex = formation.monsters[formationIndex]
					if monsterIndex
					and monsterIndex < 384	-- filter out inactive monsters
					then
						local monsterArgs = monsterStats[1+monsterIndex]
						s ..= sep .. monsterArgs.name
						sep = ', '
					end
				end
				-- add characters
				if formation.battleChars then
					for i=1,4 do
						local info = formation.battleChars.chars[i]
						if info and info.enemy then
							local name = monsterStats[1+info.monster].name
							if name == '' and info.graphics then
								local charStats = require 'ff6.charstats'!.characterStats[1+info.graphics]
								if charStats then
									name = charStats.name or ''
								end
							end
							s ..= sep .. name
							sep = ', '
						end
					end
				end
				formationNames:insert(s)
			end
			fork(||do
				local formationIndexPlus1
				formationName, formationIndexPlus1 = client:prompt(formationNames)
				if not formationIndexPlus1 then return end
				local formationIndex = formationIndexPlus1-1

				-- warp client team to colosseum
				for i,ent in ipairs(client.army.ents) do
					if ent then
						local dest = vec3(30+i, 47, 0)
						ent.standPos:set(dest:unpack())
						ent.pos:set((dest + .5):unpack())
						ent:setStandPos(dest:unpack())
					end
				end

				-- start battle
				-- formation battle with our formation index...
				Stage.battleAgainstFormation(client, formationIndex)
			end)
		end,
	}
end

scene.startClient = |:, client, loaded| do
	-- give client background, voxel flags, etc
	client:refreshStage(self.stage)

	client.canTurnCamera = true
	client.canControlLeader = true

	-- maybe this should be stageArgs:startClient?
	-- maybe scene should turn into stageArgs, or stageArgs turn into sceneArgs?
	client.useSunlight = self.isDay
	--client.useSunlight = stageArgs[stageIndexForName!["Narshe"]].useSunlight
	if not self.isDay then
		--client.useTorch = 1	-- point light around client
		client.useTorch = 2	-- spot light on client
	end

	-- new game?
	if not loaded then
		--client:addItems(range(20):mapi(|| table.pickRandom(items)))
		client:addItems(items)

		local npc = makeGoodNPC(self.stage, table{vec3(32,0,0)})
		client.army:mergeArmy(npc.army)
		assert.eq(npc, npc.army.leader)
	end
end

return scene
