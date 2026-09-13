return |env|do setfenv(1, env)
---------------- map244_ ----------------
-- Vector Ziggurat Roof

-- used in a few vector maps for talking to soldiers
-- in map244, map250, etc
--_0c88bf:
_0c88bf=||do
	for i=0,23 do
		local flag = i == 0 and 335 or 511 + i
		if not mapFlagGet(flag) then
			mapFlagSet(flag, true)
			eventVars[0] += 1
			-- TODO I don't really know if eventVars[0] holds the # of people talked to...
			dialog("         "..eventVars[0].." person[END]", {hideBG=true})
			return
		end
	end
end

--_0c86eb:
map244_npc20=||do
	dialog"Kefka's scum…\nIt serves him right!"
	if mapFlagGet(544) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(544, true)
end -- return

--_0c86ff:
map244_npc21=||do
	dialog"My whole family was lost in the war…"
	if mapFlagGet(545) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(545, true)
end -- return

--_0c8713:
map244_npc22=||do
	dialog"The war ended before we could use this machine…"
	if mapFlagGet(546) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(546, true)
end -- return

--_0c8727:
map244_npc23=||do
	dialog"Kefka's in jail!"
	if mapFlagGet(547) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(547, true)
end -- return

--_0c87a6:
map244_npc24=||do
	dialog"You're not wanted!"
	if mapFlagGet(549) then return end
	_0c88bf()
	mapFlagSet(549, true)
end -- return

--_0c92b1:
map244_npc25=||do
	dialog"MAJESTY: General Leo's waiting in Albrook. Please head for Crescent Island and look for the Espers…"
end -- return

end	-- setfenv
