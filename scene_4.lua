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

	local vicks = BattleEnt{
		stage = self.stage,
		magitech = true,
		job = jobs.Soldier,
		standPos = vec3(7, 0, 8),
		dirIndex = 1,
		--army = client.army,
		army = Army{affiliation='good', player=Player()},
	}

	local wedge = BattleEnt{
		stage = self.stage,
		magitech = true,
		job = jobs.Soldier,
		standPos = vec3(5, 0, 8),
		dirIndex = 1,
		--army = client.army,
		army = Army{affiliation='good', player=Player()},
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
		client.canTurnCamera = true
		client.canControlLeader = true
		for k in pairs(client.winstack) do client.winstack[k] = nil end	-- erase all
	end}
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
