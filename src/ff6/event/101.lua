return |env|do setfenv(1, env)
---------------- map101_ ----------------
--- Mt. Kolts: Exit

map101_npc1=||do
	_0a8482()
	setMap{mapIndex=0, dir=2, pos={0x62, 0x5d}}
	endScript()
end

end	-- setfenv
