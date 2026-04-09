scene_4 = {}
scene_4.start = |:|do
	self.drawBackground = drawBackground_narsheIntro

	self.stage = loadStage(stageIndexForName!["Narshe Intro Cliff"])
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

	local ths = table()
	client:skipWithX{||do

		ths = table{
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
		}
		join(ths:unpack())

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

		ths = table{
			fork(||do
				vicks:walkTo(5,0,8,'S')
			end),
			fork(||do
				sleep(.5)
				terra:walkTo(5,0,8,'S')
			end),
		}
		join(ths:unpack())
	end, finally=||do
		-- close all windows
		for k in pairs(client.winstack) do client.winstack[k] = nil end
		-- also stop walkTo threads / any thread created within the skipWithX block ... hmm ... auto tracking or manual?
		ths?:mapi(|th| threads:remove(th))
	end}

	self.stage = loadStage(stageIndexForName!["Narshe"])	-- stageArgs[24].exitBorderDestStageIndex
	client.army:moveToStage(self.stage, vec3(38, 0, 1))			-- stageArgs[24].exitBorderDestPos
	vicksArmy:moveToStage(self.stage, vec3(37, 0, 1))
	wedgeArmy:moveToStage(self.stage, vec3(39, 0, 1))
	terra:look'N'
	vicks:look'N'
	wedge:look'N'

print'TODO TODO TODO get rid of the Entrances'
-- and replace with our own onload for the next stage that loads the next stage's scripted whateve
-- whatever
-- I shouldn't use stage onload, i should use unique scenes so that I don't get myself into this very situation.

	client:skipWithX{||do

		ths = table{
			fork(|| vicks:walkTo(37, 23, 2)),
			fork(|| wedge:walkTo(39, 23, 2)),
			fork(|| do
				sleep(.5)
				terra:walkTo(38, 23, 2)
			end)
		}
		join(ths:unpack())

		client:dialog[[WEDGE: Let's put her on point.
No sense taking any risks.
Forward!
]]

		ths = table{
			fork(|| vicks:walkTo(terra.standPos:unpack())),
			fork(|| wedge:walkTo(terra.standPos:unpack())),
		}
		join(ths:unpack())
	end, finally=||do
		-- close all windows
		for k in pairs(client.winstack) do client.winstack[k] = nil end
		-- also stop all walkTo's
		ths?:mapi(|th| threads:remove(th))
	end}

	terra:setStandPos(38, 23, 2)
	vicks:setStandPos(38, 23, 2)
	wedge:setStandPos(38, 23, 2)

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

	-- TODO ... touch triggers dont want to stand, they will need to float in the air or something
	TouchTrigger{
		stage = self.stage,
		pos = vec3(37, 25, 2),
		size = vec3(3, 1, 2),
		once = true,
		onPlayerTouch = |triggerEnt,playerEnt|do
			playerFightRandomPlacement(client, 'Guard', 'Guard')	-- TODO use formation #? meh.
		end,
	}

	TouchTrigger{
		stage = self.stage,
		pos = vec3(42, 24, 2),
		size = vec3(1, 2, 2),
		once = true,
		onPlayerTouch = |triggerEnt,playerEnt|do
			playerFightRandomPlacement(client, 'Lobo')
		end,
	}

	TouchTrigger{
		stage = self.stage,
		pos = vec3(37, 37, 5),
		size = vec3(3, 3, 2),
		once = true,
		onPlayerTouch = |triggerEnt, playerEnt|do
			playerFightRandomPlacement(client, 'Lobo', 'Lobo')
		end,
	}

	TouchTrigger{
		stage = self.stage,
		pos = vec3(37, 46, 6),
		size = vec3(3, 1, 2),
		once = true,
		onPlayerTouch = |triggerEnt, playerEnt|do
			playerFightRandomPlacement(client, 'Guard', 'Lobo', 'Lobo')
		end,
	}
end
