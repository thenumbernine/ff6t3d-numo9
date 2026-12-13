local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map41_ ----------------
-- Narshe Caves: Intro North Mines & West Cave to south exit

local gameState = require 'ff6.gamestate'

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

local voxelmapSetBarrier = |vox|do
	local voxelmap = gameState.client.stage.voxelmap
	if not voxelmap then return end
	local y = 32
	for x=14,16 do
		for z=1,3 do
			vset(voxelmap, x,y,z, vox)
		end
	end
end

map.touch[3] = commonEvents!.SavePoint

--_0c9e23:
map.touch[0]=||do
	if eventFlagGet(300) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(14, 15, 0, 255)
	objSetVehicle(14, 2, true)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(14, true)
	createObj(15)
	objSetSolid(0, false)
	objSetSolid(15, false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 42, 9)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 42, 9)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(0, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(0, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"VICKS: I'll handle this.\nStand back!"
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
	end}

	-- 2D version:
	setMapLayer{layer=1, x=41, y=5, w=3, h=4, data={17, 13, 17, 17, 146, 17, 146, 146, 146, 146, 146, 146}}
	setMapLayer{layer=2, x=41, y=5, w=3, h=3, data={28, 135, 12, 135, 135, 28, 146, 146, 146}}

	-- 3D version:
	voxelmapSetBarrier(0xffffffff)

	playSound(25)
	refreshMapLayerChanges()
	shakeScreen(243)
	objScript{objIndex=15, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVisible(14, false)
	objSetVisible(15, false)
	sortObjects()
	objSetSolid(0, true)
	objSetSolid(15, true)
	eventFlagSet(300, true)
end

--_0c9ef2:
map.start=||do
	if not eventFlagGet(300) then
		-- 2D version:
		setMapLayer{layer=1, x=41, y=5, w=3, h=4, data={29, 13, 13, 150, 146, 12, 91, 91, 91, 17, 17, 17}, refresh=true}
		setMapLayer{layer=2, x=41, y=5, w=3, h=4, data={95, 95, 95, 95, 95, 95, 146, 146, 146, 146, 146, 146}, refresh=true}

		-- 3D version:
		voxelmapSetBarrier(0x40000b9e)
	end
	if eventFlagGet(1) then return end
	objSetVehicle(0, 2, true)
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
end

map.touch[1]=||do
	if eventFlagGet(1) then return end
	setMap{mapIndex=39, dir=2, pos={0x1f, 0x16}}
end

map.touch[2]=||do
	if eventFlagGet(309) then return end
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"GUARD: We won't hand over the Esper!!"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objSetVisible(16, false)
	sortObjects()
	dialog"GUARD: Whelk! Get them!"
	eventFlagSet(700, false)
	eventBattle{eventBattleOptionsIndex=64, background=63}
	PostBattle()
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	eventFlagSet(309, true)
end

return map
