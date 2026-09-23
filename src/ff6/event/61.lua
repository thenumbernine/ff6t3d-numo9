return |env|do setfenv(1, env)
---------------- map61_ ----------------
-- Figaro Castle Engine Room

map61_npc0=||do
	if mapFlagGet(735) then
		--_0a681b
		dialog"You found an ancient text at the library, right?"
	elseif mapFlagGet(164) then
		--_0a6817
		dialog"I know someone who deserves to be locked up in here!"
	else
		dialog"These thieves have been\nterrorizing the vicinity.\nStay away from 'em!"
	end
end

map61_npc1=||do
	dialog"I demand to see [EDGAR]!\nHow dare they keep us in this stinking pit!"
end
map61_npc2=||do
	dialog"Hey! Let us outta here!"
end
map61_npc3=||do
	dialog"Relax, they're just blowing off steam. But I'm telling you, there's no sense keeping us here![CLEAR]We're just small potatos compared to the real threat lurking out there! And King [EDGAR] knows it!"
end
map61_npc4=||do
	dialog"I'm Lone Wolf, the pickpocket!"
end

-- called by map61_npc5 & _0a695e (called by map61_npc5 & _0a694f (called by map61_npc5)))
local _0a69ad=|objIndex|do	-- worldScript
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)
	objMoveDiag(objIndex, 1)

	-- TODO this didn't decode, so decoding it manually
	-- has to do with figaroEmerge and return being the same 0xfe command
	-- and that probably means I need to track figaroSubmerge() state when interpreting it...
	figaroEmerge()
	setMap{mapIndex=61, dir=0, zUpper=true, pos={6, 34}, setParentMap=true}
	mapFlagSet(460, false)
	dialog"Next stop, South Figaro.\nWatch your step!"
	mapFlagSet(262, true)
	mapFlagSet(697, true)
end

-- called by map61_npc5
local _0a6931=|objIndex|do	-- worldScript
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)
	objMoveDiag(objIndex, 3)

	-- TODO figaroEmerge() decode bug ...
	figaroEmerge()
	setMap{mapIndex=61, dir=0, zUpper=true, pos={6, 34}, setParentMap=true}
	mapFlagSet(460, false)
	dialog"Next stop, Kohlingen!\nWatch your step!"
	mapFlagSet(220, true)
	mapFlagSet(697, false)
end

-- called by map61_npc5 & _0a694f (called by map61_npc5)
local _0a695e=||do
	dialog"There's something odd about this stratum…[CLEAR]It's as if we've bumped into something…\n[PROMPT] (Continue journey)\n[PROMPT] (Stop and explore)"
	return callForDialogResult(
		||do
			mapFlagSet(695, false)
			mapFlagSet(623, false)
			mapFlagSet(919, false)
			mapFlagSet(460, true)
			setMap{mapIndex=1, dir=0, pos={0x43, 0x47}}
			worldScript{cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objSetVisible(objIndex, false)
				if not mapFlagGet(697) then
					return _0a69ad(objIndex)
				end
				if not mapFlagGet(295) then
					return _0a6931(objIndex)
				end
				endScript()
			end}
		end,
		assert(Return)
	)
end

local _0a694f=|objIndex|do
	-- starts as worldScript ...
	setMap{mapIndex=61, zUpper=true, dir=0, pos={0x06, 0x22}}
	-- ... but this setMap changes us back to eventScript...
	-- ... but mind you, this call is in a worldScript() block and therefore worldScript env...
	-- so TODO do I make an eventScript(...) block that reverts the env back to eventScript here?
	mapFlagSet(460, false)
	mapFlagSet(695, true)
	mapFlagSet(623, true)
	mapFlagSet(919, true)
	sleep(1/2)
	_0a695e()
end

map61_npc5=||do
	--_0a682f
	if mapFlagGet(164) then	-- in WoR
		--_0a68dc
		if not mapFlagGet(198) then
			dialog"I…it was awful…"
			return
		end
		--_0a68e6
		if mapFlagGet(623) then
			return _0a695e()
		end
		if not mapFlagGet(262) then
			--_0a68fd
			dialog"[PROMPT] (Go to Figaro?)\n[PROMPT] (Stop?)"
			return callForDialogResult(
				||do
					objScript{objIndex=21, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 3)
					end}
					dialog("Urgggh!", {bottomOfScreen=true})
					mapFlagSet(220, false)
					mapFlagSet(460, true)
					setMap{mapIndex=1, dir=0, pos={0x35, 0x3a}}
					worldScript{cb=|objIndex|do
						objSetSpeed(objIndex, 1)
						objSetVisible(objIndex, false)
						figaroSubmerge()
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						if mapFlagGet(205) then
							return _0a694f(objIndex)
						end
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						return _0a69ad(objIndex)
					end}
				end,
				assert(Return)
			)
		else
			dialog"[PROMPT] (Go to Kohlingen?)\n[PROMPT] (Stop?)"
			return callForDialogResult(
				||do
					objScript{objIndex=21, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 3)
					end}
					dialog("Urgggh!", {bottomOfScreen=true})
					mapFlagSet(262, false)
					mapFlagSet(460, true)
					setMap{mapIndex=1, dir=0, pos={0x51, 0x55}}
					worldScript{cb=|objIndex|do
						objSetSpeed(objIndex, 1)
						objSetVisible(objIndex, false)
						figaroSubmerge()
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						if mapFlagGet(205) then
							return _0a694f(objIndex)
						end
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						return _0a6931(objIndex)
					end}
				end,
				assert(Return)
			)
		end
	elseif not mapFlagGet(72) then
		--_0a68d8
		dialog"Beyond is the Figaro Castle Engine Room.\nWe're ready to leave at a moment's notice!"
	else
		dialog"Lots of requests this month!\nIf it's your wish, I'll take you beyond the mountains."
		if mapFlagGet(267) then
			dialog"[PROMPT] (Go to Kohlingen?)\n[PROMPT] (Stop?)"
			return callForDialogResult(
				||do
					objScript{objIndex=21, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 3)
					end}
					dialog("Urgggh!", {bottomOfScreen=true})
					mapFlagSet(267, false)
					mapFlagSet(460, true)
					setMap{mapIndex=0, dir=0, pos={0x40, 0x4c}}
					worldScript{cb=|objIndex|do
						objSetSpeed(objIndex, 1)
						objSetVisible(objIndex, false)
						figaroSubmerge()
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 3)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)
						objMoveDiag(objIndex, 10)

-- TODO here should be ... (but didn't decode...)
-- TODO ... looks like world-script 'return' keeps decoding the event-script
						figaroEmerge()
						setMap{mapIndex=61, zUpper=true, dir=0, pos={6, 34}, setParentMap=true}
					end}
					mapFlagSet(460, false)
					dialog"Next stop, Kohlingen!\nWatch your step!"
					mapFlagSet(268, true)

				end,
				assert(Return)
			)
		else
			--_0a684f
			dialog"[PROMPT] (Go to Figaro?)\n[PROMPT] (Stop?)"
			return callForDialogResult(
				||do
					objScript{objIndex=21, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 3)
					end}
					dialog("Urgggh!", {bottomOfScreen=true})
					mapFlagSet(268, false)
					mapFlagSet(460, true)
					setMap{mapIndex=0, dir=0, pos={0x1f, 0x30}}
					worldScript{cb=|objIndex|do
						objSetSpeed(objIndex, 1)
						objSetVisible(objIndex, false)
						figaroSubmerge()
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 1)
						objMoveDiag(objIndex, 6)
						objMoveDiag(objIndex, 6)
						objMoveDiag(objIndex, 6)
						objMoveDiag(objIndex, 6)
						objMoveDiag(objIndex, 6)
						objMoveDiag(objIndex, 6)

-- TODO here should be ... (but didn't decode...)
						figaroEmerge()
						setMap{mapIndex=61, zUpper=true, dir=0, pos={6, 34}, setParentMap=true}
					end}
					mapFlagSet(460, false)
					dialog"Next stop, South Figaro.\nWatch your step!"
					mapFlagSet(267, true)

				end,
				assert(Return)
			)
		end
	end
end

map61_npc6 = assert(map59_npc10)

map61_touch0=||do
	if mapFlagGet(198) and not mapFlagGet(199) then
		--_0a69fd
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 2)
			objSetDir(objIndex, 3)
		end}
		dialog"Nonsense!\nIt's been fixed!\nNext stop, the surface!"
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 5)
		end}
		setMap{mapIndex=1, dir=0, pos={0x51, 0x54}}
		worldScript{cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objSetVisible(objIndex, false)
		end}
		return
	end
	if mapFlagGet(164) then return end
	objSetSolid(49, false)
	objSetSolid(21, false)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	dialog"That's dangerous!"
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objSetSolid(49, true)
	objSetSolid(21, true)
end

map61_touch1=||do
	if mapFlagGet(622) then return end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	dialog"GERAD: You all right?\nYou were almost a goner."
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetVisible(objIndex, false)
	end}
	mapFlagSet(622, true)
	mapFlagSet(899, false)
end

map61_touch2=||do
	if mapFlagGet(205) then
		--_0a5f32
		setMap{mapIndex=401, zUpper=true, dir=2, pos={0x2a, 0x05}, useStartEvent=true}
	else
		setMap{mapIndex=53, zUpper=true, dir=0, pos={0x15, 0x37}, useStartEvent=true}
	end
end

map61_start=||do
	if not mapFlagGet(857) then
		setMapLayer{layer=1, x=35, y=35, w=1, h=2, data={1, 166}, refresh=true}
		setMapLayer{layer=2, x=35, y=35, w=1, h=1, data={0}, refresh=true}
	end
	if mapFlagGet(695) then
		setMapLayer{layer=1, x=35, y=40, w=1, h=2, data={4, 20}, refresh=true}
	end
	if mapFlagGet(438) then return end
	if not mapFlagGet(4) then return end
	if not mapFlagGet(897) then return end
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			repeat
				objMove(objIndex, 2, 2)
				repeat
					objMove(objIndex, 3, 3)
					sleep(2/15)
					objMove(objIndex, 3, 3)
					sleep(2/15)
					objSetDir(objIndex, 2)
					sleep(4/15)
					objMove(objIndex, 1, 8)
					objMove(objIndex, 1, 1)
					sleep(2/15)
					objMove(objIndex, 1, 3)
					sleep(2/15)
					objSetDir(objIndex, 2)
					sleep(4/15)
					objMove(objIndex, 3, 6)
				until math.random() < 1/8
				objMove(objIndex, 0, 2)
				objSetDir(objIndex, 2)
				sleep(16/15)
			until math.random() < .5
			sleep(192/15)
		until false
	end}
end

end	-- setfenv
