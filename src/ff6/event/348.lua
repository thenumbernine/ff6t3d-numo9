return |env|do setfenv(1, env)
---------------- map348_ ----------------
-- Thamasa: Elder's House

map348_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	end
end

map348_start=||do
	_0bd65f()
	if mapFlagGet(144) then return end
	if not mapFlagGet(142) then return end
	_0b6a03()
end

map348_npc0 = assert(map343_npc10)

map348_npc1=||do
	if mapFlagGet(164) then
		dialog"MAYOR: It's only been a year\nsince the world changed…\nBut it feels like forever."
	else
		dialog"MAYOR: I can only take some comfort in the fact that there were so few casualties."
	end
end

end	-- setfenv
