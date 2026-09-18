return |env|do setfenv(1, env)
---------------- map0_ ----------------
-- WoB World Map

map0_touch0=||do	-- worldScript
	if mapFlagGet(55) then return ReturnWorld() end
	setMap{mapIndex=117, zUpper=true, showTitle=true, dir=2, pos={0x24, 0x02}, useStartEvent=true}
	endScript()
end

map0_touch1=map0_touch2:=||do	-- worldScript
	if not mapFlagGet(267) then return ReturnWorld() end
	setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
end

map0_touch3=map0_touch4:=||do	-- worldScript
	if not mapFlagGet(268) then return ReturnWorld() end
	setMap{mapIndex=55, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x1c, 0x2a}, useStartEvent=true}
end

map0_touch5=||do	-- worldScript
	if mapFlagGet(156) then
		setMap{mapIndex=340, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	else
		setMap{mapIndex=343, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x17, 0x2e}, useStartEvent=true}
	end
end

map0_touch6=map0_touch7:=||do	-- worldScript
	if mapFlagGet(121) then
		--_0a5edc
		setMap{mapIndex=253, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x20, 0x3d}, useStartEvent=true}
	else
		setMap{mapIndex=242, setParentMap=true, zUpper=true, showTitle=true, dir=0, pos={0x20, 0x3d}, useStartEvent=true}
	end
end

map0_touch8=||do	-- worldScript
	if mapFlagGet(26) then
		setMap{mapIndex=69, setParentMap=true, zUpper=true, dir=0, pos={0x10, 0x2a}, useStartEvent=true}
	else
		setMap{mapIndex=72, setParentMap=true, zUpper=true, dir=0, pos={0x10, 0x2a}, useStartEvent=true}
	end
end

end	-- setfenv
