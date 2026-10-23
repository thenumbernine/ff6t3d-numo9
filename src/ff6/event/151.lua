return |env|do setfenv(1, env)
---------------- map151_ ----------------
-- Phantom Train: Hallway

map151_touch4=||do
	if mapFlagGet(382) then
		--_0ba6d7
		setMap{mapIndex=153, dir=0, pos={0x17, 0x0b}, useStartEvent=true}
	else
		setMap{mapIndex=153, dir=0, pos={0x08, 0x1c}, useStartEvent=true}
	end
end
map151_touch5=||do
	if mapFlagGet(382) then
		--_0ba6de
		setMap{mapIndex=153, dir=0, pos={0x17, 0x1c}, useStartEvent=true}
	else
		setMap{mapIndex=153, dir=0, pos={0x17, 0x0b}, useStartEvent=true}
	end
end

map151_touch0=map151_touch1:=||do
	if mapFlagGet(382) then
		--_0ba7d9
		mapFlagSet(382, false)
		setMap{mapIndex=141, dir=1, pos={0x43, 0x08}}
	elseif mapFlagGet(384) then
		--_0ba815
		mapFlagSet(384, false)
		setMap{mapIndex=141, dir=1, pos={0x26, 0x08}}
	else
		mapFlagSet(1286, false)
		setMap{mapIndex=141, dir=1, pos={0x53, 0x08}}
	end
end

map151_touch2=map151_touch3:=||do
	if mapFlagGet(382) then
		--_0ba7fd
		mapFlagSet(382, false)
		mapFlagSet(1287, false)
		setMap{mapIndex=141, dir=3, pos={0x3a, 0x08}}
	elseif mapFlagGet(384) then
		--_0ba7a8
		mapFlagSet(384, false)
		setMap{mapIndex=141, dir=3, pos={0x1b, 0x08}}
	else
		setMap{mapIndex=141, dir=3, pos={0x4a, 0x08}}
	end
end

map151_npc1=||InviteGhost(17)

map151_npc2=||do
	_0baced()
	objSetVisible(18, false)
end
map151_npc3=||do
	_0baced()
	objSetVisible(19, false)
end
map151_npc4=||do
	_0baced()
	objSetVisible(20, false)
end
map151_npc5=||do
	_0baced()
	objSetVisible(21, false)
end

map151_npc0=||do
	dialog"IMPRESARIO: Wanna stop the train? Just use the controls in the engineer's compartment!"
end

end	-- setfenv
