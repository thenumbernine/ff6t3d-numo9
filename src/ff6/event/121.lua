return |env|do setfenv(1, env)
---------------- map121_ ----------------
-- Doma Castle: Exterior (Poisoning)

-- also map285_start
map121_start=||do
	map120_start()
	if mapFlagGet(50) then return end
	if not mapFlagGet(48) then return end
	for i=1,6 do _0ba26e() end
	if not mapFlagGet(49) then return end
	objScript{objIndex=24, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
end

map121_npc0=||do
	dialog"DOMA SENTRY: To the King, on the double!"
end

end	-- setfenv
