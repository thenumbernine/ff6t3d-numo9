local vec3 = require 'vec.vec3'
local ClientAbs = require 'clientabs'
local stageIndexForName = require 'stages'.stageIndexForName
local jobs = require 'jobs'
local items = require 'items'
local charBaselineStats = require 'charstats'.charBaselineStats
local expForLevelUp = require 'charstats'.expForLevelUp
local BattleEnt = require 'entity.battle'
local Army = require 'army'


local scene_3 = {}

-- also in scene_1.lua
local makeGoodNPC = |stage, standPos|do
	local npc
	npc = BattleEnt(
		table(
			charBaselineStats[math.random(1,14)],
			{
				stage = stage,

				addExp = table.sub(expForLevelUp, 1, 20):sum(),
				standPos = standPos,
				wanderIdle = true,
				dirIndex = math.random(0, 3),
				anim = require 'anims'[math.random(21)],
				job = table.pickRandom(jobs),
				onAct = BattleEnt.recruitableOnAct,
				army = Army{
					affiliation = 'good',	-- TODO more affiliations than this, like teams
					client = ClientAbs(),		-- dummy client for battle-able NPCs
				},
			}
		)
	)
	return npc
end

scene_3.start = |:| do
	local loadStage = require 'stages'.loadStage
	self.stage = loadStage(stageIndexForName!["World of Balance Cube Side 1"])
	self.stage.useSunlight = true

	-- daytime lighting
	pokef(ramaddr'lightAmbientColor', .6)
	pokef(ramaddr'lightAmbientColor'+4, .5)
	pokef(ramaddr'lightAmbientColor'+8, .4)

	-- TODO also change the sunlight ortho size to just fit the 144x144
end

scene_3.startClient = |:, client, loaded|do
	client.canTurnCamera = true
	client.canControlLeader = true

	client.view.angle = 270
	client.view.destAngle = 270

	-- new game?
	if not loaded then
		client:addItems(items)
		-- 60, 34, 0 = standPos just south side of Narshe
		local npc = makeGoodNPC(self.stage, vec3(60, 34, 0))
		client.army:mergeArmy(npc.army)
		assert.eq(npc, npc.army.leader)
	end
end

return scene_3
