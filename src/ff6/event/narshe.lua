local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- narshe common scripts:

local commonEvents = require 'ff6.event.common'
local _0acb9f = commonEvents!._0acb9f

-- map24_start, map25_start, map26_start, map27_start, map28_start, map29_start, map30_start
M.InitSong=||do
	if eventFlagGet(460) then return end
	if eventFlagGet(164) then
		playSong(79)
	else
		playSong(23)
	end
end

--_0cb1e7:
M.NarsheOpenSecretCave=||do
	setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}}
	setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}}
	refreshMapLayerChanges()
end

-- called from monsters of both multi-party battles ...
-- map51 locke and moogles defending terra -> _0ccb82 -> here
-- map22 all your party defending banon -> _0ccbaa -> here
--_0ccbd2
M.RevealAll3PartiesAndSetToFirst=||do
	partySetActive(1)
	sortObjects()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	partySetActive(2)
	sortObjects()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	partySetActive(3)
	sortObjects()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	partySetActive(1)
	sortObjects()
	updateParty()
end

-- called by map22_npc0, _0cc241 (called by map30)
-- hides party, hides npcs 13-18, proly sets their hidden flags too
--_0cc1b5
M.NarsheKefkaBattleRevealNPCsForParty=||do
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	_0acb9f()
	setUserControl(false)
	eventFlagSet(1557, false)
	eventFlagSet(1558, false)
	eventFlagSet(1562, false)
	eventFlagSet(1559, false)
	eventFlagSet(1560, false)
	eventFlagSet(1561, false)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(32, false)
	objSetVisible(33, false)
	objSetVisible(34, false)
	sortObjects()
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		createObj(29)
		objSetVisible(29, true)
		sortObjects()
		eventFlagSet(1557, true)
	end
	if not eventFlagGet(422) then
		createObj(30)
		objSetVisible(30, true)
		sortObjects()
		eventFlagSet(1558, true)
	end
	if not eventFlagGet(418) then
		createObj(31)
		objSetVisible(31, true)
		sortObjects()
		eventFlagSet(1562, true)
	end
	if not eventFlagGet(420) then
		createObj(32)
		objSetVisible(32, true)
		sortObjects()
		eventFlagSet(1559, true)
	end
	if not eventFlagGet(421) then
		createObj(33)
		objSetVisible(33, true)
		sortObjects()
		eventFlagSet(1560, true)
	end
	if not eventFlagGet(427) then
		setCharSwitchFlags(0xe1)
		if eventFlagGet(427) then
			createObj(34)
			objSetVisible(34, true)
			sortObjects()
			eventFlagSet(1561, true)
		end
	end
	setMap{mapIndex=30, dir=2, pos={0x3c, 0x25}, noFadeIn=true, async=true}
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn(8)
	waitForFade()
end

return M
