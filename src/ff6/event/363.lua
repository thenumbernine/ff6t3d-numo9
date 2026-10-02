return |env|do setfenv(1, env)
---------------- map363_ ----------------
-- Fanatics' Tower: 1st Level

map363_start=||do
	battleFlagSet(56, true)
	if not mapFlagGet(732) then return end
	setMapLayer{layer=1, x=10, y=12, w=1, h=3, data={5, 21, 69}, refresh=true}
	setMapLayer{layer=2, x=10, y=12, w=1, h=3, data={19, 1, 243}, refresh=true}
end

end	-- setfenv
