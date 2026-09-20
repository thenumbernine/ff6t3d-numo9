return |env|do setfenv(1, env)
---------------- map346_ ----------------
-- Thamasa: Inn

map346_npc2 = assert(map147_npc2)

map346_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x0c, 0x15}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x0c, 0x15}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x0c, 0x15}, useStartEvent=true}
	end
end

map346_start=||do
	_0bd65f()
	if mapFlagGet(144) then return end
	if not mapFlagGet(142) then return end
	_0b6a03()
end

map346_npc0=||do
	if not mapFlagGet(141) or not mapFlagGet(125) then
		dialog("You're strangers…[CLEAR]1500 GP if you wanna stay.\n[PROMPT] (Well, okay.)\n[PROMPT] (No way!)", {bottomOfScreen=true})
		return callForDialogResult(
			||do
				takeGP(1500)
				if mapFlagGet(446) then return NotEnoughGP() end
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMove(objIndex, 3, 3)
					objMove(objIndex, 0, 2)
					objMove(objIndex, 3, 5)
					objMove(objIndex, 2, 1)
					objMove(objIndex, 3, 3)
					objSetDir(objIndex, 2)
				end}
				InnNormal()
				setMap{mapIndex=346, zUpper=true, dir=2, pos={0x0d, 0x10}, noFadeIn=true, async=true}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetPos(objIndex, 15, 14)
					objSetDir(objIndex, 2)
				end}
				InnFadeIn()
			end,
			assert(Return)
		)
	elseif mapFlagGet(144) then
		dialog("1 GP per night.\nWhy not relax for a spell?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
		return callForDialogResult(assert(_0bd7ac), assert(Return))
	elseif mapFlagGet(142) then
		dialog("FIRE!!", {bottomOfScreen=true})
	else
		dialog("1 GP per night.\nWhy not relax for a spell?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
		return callForDialogResult(assert(assert(_0bd7ac)), assert(Return))
	end
end

map346_npc1=map349_npc2:=||do
	dialog"[STRAGO]: What a beautiful day."
end

end	-- setfenv
