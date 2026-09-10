return |env|do setfenv(1, env)
---------------- map112_ ----------------
-- Returner's Hideout: Tunnel to Lete River

map112_start=||do
	playSong(0)
	spcInterrupt(0x641e10)
end

end	-- setfenv
