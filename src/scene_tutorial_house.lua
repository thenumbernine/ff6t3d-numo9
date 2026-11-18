local vec3 = require 'vec.vec3'
local BattleEnt = require 'entity.battle'
local loadStage = require 'stages'.loadStage
local stageIndexForName = require 'stages'.stageIndexForName
local jobs = require 'jobs'
local charBaselineStats = require 'charstats'.charBaselineStats


local scene_tutorial_house = {}

scene_tutorial_house.startClient = |:, client|do
	self.stage = loadStage(stageIndexForName!["Narshe Tutorial House"])
	client:refreshStage(self.stage)

	-- init cutscene or whatever
	local terra = BattleEnt(table.union({},
		charBaselineStats[1],
		{
			stage = self.stage,
			anim = require 'anims'!.terra,
			job = jobs.BlackMage,
			standPos = vec3(26, 2, 0),
			dirIndex = 1,
			army = client.army,
		}
	))

	client.canTurnCamera = true
	client.canControlLeader = true

	-- [[ I'm losing track of where I am putting all these vars ...
	pokef(ramaddr'lightAmbientColor', .1)
	pokef(ramaddr'lightAmbientColor'+4, .2)
	pokef(ramaddr'lightAmbientColor'+8, .3)
	--]]
end

return scene_tutorial_house
