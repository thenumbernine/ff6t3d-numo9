return |env|do setfenv(1, env)
-- narshe common scripts:

--_0cb1e7:
NarsheOpenSecretCave=||do
	setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}}
	setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}}
	refreshMapLayerChanges()
end

-- called from monsters of both multi-party battles ...
-- map51 locke and moogles defending terra -> _0ccb82 -> here
-- map22 all your party defending banon -> _0ccb82 -> here
_0ccbd2=||do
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
_0cc1b5=||do
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	_0acb9f()
	setUserControl(false)
	mapFlagSet(1557, false)
	mapFlagSet(1558, false)
	mapFlagSet(1562, false)
	mapFlagSet(1559, false)
	mapFlagSet(1560, false)
	mapFlagSet(1561, false)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	objSetVisible(32, false)
	objSetVisible(33, false)
	objSetVisible(34, false)
	sortObjects()
	setCharSwitchFlags(0xde)
	if not mapFlagGet(417) then
		createObj(29)
		objSetVisible(29, true)
		sortObjects()
		mapFlagSet(1557, true)
	end
	if not mapFlagGet(422) then
		createObj(30)
		objSetVisible(30, true)
		sortObjects()
		mapFlagSet(1558, true)
	end
	if not mapFlagGet(418) then
		createObj(31)
		objSetVisible(31, true)
		sortObjects()
		mapFlagSet(1562, true)
	end
	if not mapFlagGet(420) then
		createObj(32)
		objSetVisible(32, true)
		sortObjects()
		mapFlagSet(1559, true)
	end
	if not mapFlagGet(421) then
		createObj(33)
		objSetVisible(33, true)
		sortObjects()
		mapFlagSet(1560, true)
	end
	if not mapFlagGet(427) then
		setCharSwitchFlags(0xe1)
		if mapFlagGet(427) then
			createObj(34)
			objSetVisible(34, true)
			sortObjects()
			mapFlagSet(1561, true)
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

-- used by map42_touch0 when you find Tritoch
-- and by map22_npc0, map24_npc2, map331_npc0 etc
_0c9ad5=||do
	for i=1,20 do
		changeBackgroundPalette{func=1, color=1, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=3, color=1, intensity=3}
	end
end

end	-- setfenv
