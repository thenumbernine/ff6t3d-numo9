return |env|do setfenv(1, env)
---------------- map1_ ----------------
-- WoR World Map

map1_touch0=map1_touch1:=||do	-- worldScript
	if mapFlagGet(262) then	-- 262 = WoRFigaroCastleIsEast
		setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
	end
end

map1_touch2=map1_touch3:=||do	-- worldScript
	if mapFlagGet(220) then	-- 220 = WoRFigaroCastleIsWest
		setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
	end
end

map1_touch4=||do	-- worldScript
	if mapFlagGet(180) or mapFlagGet(179) then
		setMap{mapIndex=399, setParentMap=true, zUpper=true, dir=0, pos={0x08, 0x1d}, useStartEvent=true}
	end
end

end	-- setfenv
