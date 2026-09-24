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

map151_npc1=||do
	dialog"[SABIN]: What is it?\n[CYAN]: Seems to want to come with us.[CLEAR]Bring it along?\n[PROMPT](Sure)\n[PROMPT](No way)"
	return callForDialogResult(
		||do
			_0ac5c1()
			if mapFlagGet(419) then return _0baad9() end
			setCharSwitchFlags(0xde)
			if mapFlagGet(423) then
				--_0bac82
				charResetStats(8, 17)
				createObj(8)
				charSetParty(8, 1)
				objSetSprite(8, 20)
				objSetPal(8, 0)
				charSetName(8, 17)
				objStatusAnd(8, 0x4008)
				objIncHP(8, math.huge)
				objIncMP(8, math.huge)
				objSetVisible(17, false)
			else
				charResetStats(7, 16)
				createObj(7)
				charSetParty(7, 1)
				objSetSprite(7, 20)
				objSetPal(7, 0)
				charSetName(7, 16)
				objStatusAnd(7, 0x4008)
				objIncHP(7, math.huge)
				objIncMP(7, math.huge)
				objSetVisible(17, false)
			end
		end,
		assert(Return)
	)
end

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
