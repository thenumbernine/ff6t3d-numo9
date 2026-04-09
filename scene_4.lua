scene_4 = {}
scene_4.start = |:|do
	self.stage = loadStage(stageIndexForName!["Narshe Intro Cliff"])

	-- outdoors voxelmap = render all sides (except bottom)
	poke(ramaddr'voxelmapCullSideFlags', 0x20)
end

scene_4.startClient = |:, client|do
	-- init cutscene or whatever
	client.useSunlight = true

	local terra = BattleEnt{
		stage = self.stage,
		magitech = true,
		standPos = vec3(6, 0, 8),
		dirIndex = 1,
		army = client.army,
		job = jobs.BlackMage,
	}

	local vicksArmy = Army{affiliation='good', player=Player()}
	local vicks = BattleEnt{
		stage = self.stage,
		magitech = true,
		job = jobs.Soldier,
		standPos = vec3(7, 0, 8),
		dirIndex = 1,
		--army = client.army,
		army = vicksArmy,
	}

	local wedgeArmy = Army{affiliation='good', player=Player()}
	local wedge = BattleEnt{
		stage = self.stage,
		magitech = true,
		job = jobs.Soldier,
		standPos = vec3(5, 0, 8),
		dirIndex = 1,
		--army = client.army,
		army = wedgeArmy,
	}

	client:skipWithX{||do

		join(
			fork(||do
				vicks:walkTo(3,7,7,'W')
			end),
			fork(||do
				sleep(.5)
				wedge:walkTo(3,5,7,'W')
			end),
			fork(||do
				sleep(1)
				terra:walkTo(3,6,7,'W')
			end)
		)

		client:dialog[[VICKS: There's the town...]]
		client:dialog[[WEDGE: Hard to believe an Esper's been found intact there, 1000 years after the War of the Magi...]]
		client:dialog[[VICKS: Think it's still alive?
WEDGE: Probably...
...judging from the urgency of our orders.
]]
		client:dialog[[VICKS: And this woman, this...sorcerer. Why's she here?]]
		client:dialog[[I heard she fried 50 of our Magitek Armored soldiers in under 3 minutes.]]
		client:dialog[[WEDGE: Not to worry. The Slave Crown on her head robs her of all conscious thought. She'll follow orders.]]
		wedge:walkTo(5,0,8,'S')
		client:dialog[[WEDGE: We'll approach from the east.
Move out!]]
		join(
			fork(||do
				vicks:walkTo(5,0,8,'S')
			end),
			fork(||do
				sleep(.5)
				terra:walkTo(5,0,8,'S')
			end)
		)
	end, finally=||do
		for k in pairs(client.winstack) do client.winstack[k] = nil end	-- erase all
	end}

	local narshe = loadStage(stageIndexForName!["Narshe"])	-- stageArgs[24].exitBorderDestStageIndex
	client.army:moveToStage(narshe, vec3(38, 0, 1))			-- stageArgs[24].exitBorderDestPos
	vicksArmy:moveToStage(narshe, vec3(37, 0, 1))
	wedgeArmy:moveToStage(narshe, vec3(39, 0, 1))
	terra:look'N'
	vicks:look'N'
	wedge:look'N'

	join(
		fork(|| vicks:walkTo(37, 23, 2)),
		fork(|| wedge:walkTo(39, 23, 2)),
		fork(|| do
			sleep(.5)
			terra:walkTo(38, 23, 2)
		end)
	)

	client:dialog[[WEDGE: Let's put her on point.
No sense taking any risks.
Forward!
]]

	join(
		fork(|| vicks:walkTo(terra.standPos:unpack())),
		fork(|| wedge:walkTo(terra.standPos:unpack()))
	)

	client.army:mergeArmy(vicksArmy)
	client.army:mergeArmy(wedgeArmy)

	client.canTurnCamera = true
	client.canControlLeader = true

	--[[
	and now ... throw in some floor triggers that make monsters spawn to fight you ... dogs, soldiers, and mammoths ...
	if you want to use the narshe guard character sprite ... it is sheet 7 sprites 124, 126, 192, 194, 196,... 204 every 2
	small dog sprite is sheet 5 sprites 598..606, 672..678
	mammoth is ???
	or just use the large sprites with no animation?

	monsters to deal with ...
	- first trigger is 2x Guard
	- then if you go right, Lobo
	- then go up further, 2x Lobo
	- then up more, Guard, 2x Lobo
	next stage north ...
	- first set of steps, 2x Guard, 2x Vomammoth
	- then at the mouth of the cave,
	next inside of caves
	- random monsters of rats etc
	- then whelk when you go to walk to the next north cave.
	--]]
end

scene_4.drawBackground = |:, screenWidth, screenHeight| do
	--cls(colors.black)
	local pushPal = peek(ramaddr'paletteBlobIndex', magitechPalette)
	poke(ramaddr'paletteBlobIndex', 26)
	spr(
		33 << 10,
		0, -4,		-- x, y
		32, 32,		-- w, h
		0,
		screenWidth / 256,			-- scaleX
		screenHeight / 256 * 1.25	-- scaleY
	)
	poke(ramaddr'paletteBlobIndex', pushPal)
end
