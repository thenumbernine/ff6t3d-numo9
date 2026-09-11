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

end	-- setfenv
