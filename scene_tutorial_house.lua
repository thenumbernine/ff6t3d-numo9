scene_tutorial_house = {}

scene_tutorial_house.start = |:|do
	self.drawBackground = drawBackground_black
end

scene_tutorial_house.startClient = |:, client|do
	self.stage = loadStage(stageIndexForName!["Narshe Tutorial House"], client)

	-- init cutscene or whatever
	local terra = BattleEnt{
		stage = self.stage,
		name = charBaselineStats[1],--'Terra',	-- TODO full baseline?
		job = jobs.BlackMage,
		standPos = vec3(26, 2, 0),
		dirIndex = 1,
		army = client.army,
	}

	client.canTurnCamera = true
	client.canControlLeader = true

	-- [[ I'm losing track of where I am putting all these vars ...
	pokef(ramaddr'lightAmbientColor', .1)
	pokef(ramaddr'lightAmbientColor'+4, .2)
	pokef(ramaddr'lightAmbientColor'+8, .3)
	--]]
end
