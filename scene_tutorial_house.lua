scene_tutorial_house = {}

scene_tutorial_house.start = |:|do
	self.drawBackground = drawBackground_black
end

scene_tutorial_house.startClient = |:, client|do
	self.stage = loadStage(stageIndexForName!["Narshe Tutorial House"], client)

	-- init cutscene or whatever
	local terra = BattleEnt{
		stage = self.stage,
		name = 'Terra',	-- TODO full baseline
		magitech = true,
		standPos = vec3(6, 0, 8),
		dirIndex = 1,
		army = client.army,
		job = jobs.BlackMage,
	}

	client.canTurnCamera = true
	client.canControlLeader = true
end
