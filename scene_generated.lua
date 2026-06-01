-- TODO get rid of scenes, just use the game script start function
scene_generated = {}

scene_generated.startClient = |:, client|do
	-- load server intro stage <-> #18
	self.stage = loadStage(stageIndexForName!["generated maps #18"])
	-- refresh client for stage
	client:refreshStage(self.stage)

	-- init cutscene or whatever
	local terra = BattleEnt{
		stage = self.stage,
		name = 'Terra',	-- TODO full baseline
		magitech = true,
		standPos = vec3(6, 0, 0),
		dirIndex = 1,
		army = client.army,
		job = jobs.BlackMage,
	}

	local vicksArmy = Army{affiliation='good', player=Player()}
	local vicks = BattleEnt(table.union({},
		charBaselineStats[33],
		{
			stage = self.stage,
			--name = 'Vicks',	-- TODO full baseline
			--job = jobs.Knight,
			paletteOffset = 1 << 4,
			magitech = true,
			standPos = vec3(7, 0, 0),
			dirIndex = 1,
			army = vicksArmy,
		}
	))

	local wedgeArmy = Army{affiliation='good', player=Player()}
	local wedge = BattleEnt(table.union({},
		charBaselineStats[34],
		{
			--name = 'Wedge',
			--job = jobs.Knight,
			paletteOffset = 1 << 4,
			stage = self.stage,
			magitech = true,
			standPos = vec3(5, 0, 0),
			dirIndex = 1,
			army = wedgeArmy,
		}
	))

	client.army:mergeArmy(vicksArmy)
	client.army:mergeArmy(wedgeArmy)

	client.canTurnCamera = true
	client.canControlLeader = true
end
