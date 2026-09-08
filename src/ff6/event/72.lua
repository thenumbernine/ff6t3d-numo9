return |env|do setfenv(1, env)
---------------- map72_ ----------------
-- Cave to South Figaro (Terra/Locke/Edgar)

map72_touch0=||do
	if battleFlagGet(65) then return end
	battleFlagSet(65, false)
end

end	-- setfenv
