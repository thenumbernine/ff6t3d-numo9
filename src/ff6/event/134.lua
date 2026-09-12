return |env|do setfenv(1, env)
---------------- map134_ ----------------
-- Phantom Forest: Fork

map134_touch0=||do
	if mapFlagGet(58) then return end
	setMap{mapIndex=135, dir=0, pos={0x03, 0x0c}}
end

end	-- setfenv
