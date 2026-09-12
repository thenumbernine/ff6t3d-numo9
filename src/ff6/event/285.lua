return |env|do setfenv(1, env)
---------------- map285_ ----------------
-- Doma Castle: Exterior (WoB)

map285_start = assert(map121_start)

map285_npc0=map285_npc1:=map285_npc2:=||do
	dialog"TROOPER: This is off limits."
end

end	-- setfenv
