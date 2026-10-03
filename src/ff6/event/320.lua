return |env|do setfenv(1, env)
---------------- map320_ ----------------
-- Cyan's Dream: Caves

map320_start = assert(map320_start )

map320_touch0=||do
	if not mapFlagGet(388) and not mapFlagGet(496) then
		mapFlagSet(496, true)
		mapFlagSet(1349, true)
	end
end

end	-- setfenv
