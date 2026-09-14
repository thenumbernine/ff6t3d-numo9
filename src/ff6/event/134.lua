return |env|do setfenv(1, env)
---------------- map134_ ----------------
-- Phantom Forest: Fork

-- TODO doors[1] entranceSetMap() will run first, and set the map to the world map first.
-- before touchTriggers[0] which spawns a thread, yields, goes here, tests, then sets to the phantom train...
map134_touch0=||do
	if mapFlagGet(58) then return end
	setMap{mapIndex=135, dir=0, pos={0x03, 0x0c}}
end

end	-- setfenv
