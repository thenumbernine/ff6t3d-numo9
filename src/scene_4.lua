local vec3 = require 'vec.vec3'
local threads = require 'util'.threads
local fork = require 'util'.fork
local sleep = require 'util'.sleep
local join = require 'util'.join
local Player = require 'player'
local loadStage = require 'stages'.loadStage
local stageIndexForName = require 'stages'.stageIndexForName
local Army = require 'army'
local BattleEnt = require 'battleent'
local jobs = require 'jobs'
local charBaselineStats = require 'charstats'.charBaselineStats


local scene_4 = {}

scene_4.startClient = |:, client|do
	self.stage = loadStage(stageIndexForName!["Narshe Intro Cliff - Intro"])
	client:refreshStage(self.stage)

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

	local vicksArmy = Army{affiliation='good', player=Player()}
	local vicks = BattleEnt(table.union({},
		charBaselineStats[33],
		{
			stage = self.stage,
			--name = 'Vicks',	-- TODO full baseline
			--job = jobs.Knight,
			paletteOffset = 1 << 4,
			magitech = true,
			standPos = vec3(7, 0, 8),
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
			standPos = vec3(5, 0, 8),
			dirIndex = 1,
			army = wedgeArmy,
		}
	))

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

	self.stage = loadStage(stageIndexForName!["Narshe - Intro"])	-- stageArgs[24].exitBorderDestStageIndex
	client.army:moveToStage(self.stage, vec3(38, 0, 1))			-- stageArgs[24].exitBorderDestPos
	vicksArmy:moveToStage(self.stage, vec3(37, 0, 1))
	wedgeArmy:moveToStage(self.stage, vec3(39, 0, 1))
	terra:look'N'
	vicks:look'N'
	wedge:look'N'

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

	.. those are all implemented as touch-triggers in each of the intro stages
	--]]
end

return scene_4
