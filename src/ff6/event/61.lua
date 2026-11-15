local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map61_ ----------------
-- Figaro Castle Engine Room

local commonEvents = require 'ff6.event.common'
local Return = commonEvents!.Return

map.npc[0]=||do
	if eventFlagGet(735) then	-- 735 = AncientCastle_Flashback
		--_0a681b
		dialog"You found an ancient text at the library, right?"
	elseif eventFlagGet(164) then	-- 164 = inWoR
		--_0a6817
		dialog"I know someone who deserves to be locked up in here!"
	else
		dialog"These thieves have been\nterrorizing the vicinity.\nStay away from 'em!"
	end
end

map.npc[1]=||do
	dialog"I demand to see [EDGAR]!\nHow dare they keep us in this stinking pit!"
end
map.npc[2]=||do
	dialog"Hey! Let us outta here!"
end
map.npc[3]=||do
	dialog"Relax, they're just blowing off steam. But I'm telling you, there's no sense keeping us here![CLEAR]We're just small potatos compared to the real threat lurking out there! And King [EDGAR] knows it!"
end
map.npc[4]=||do
	dialog"I'm Lone Wolf, the pickpocket!"
end

-- called by map.npc[5] & _0a695e (called by map.npc[5] & _0a694f (called by map.npc[5])))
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

	eventFlagSet(460, false)	-- 460 = songOverride

	dialog"Next stop, South Figaro.\nWatch your step!"

	eventFlagSet(262, true)	-- 262 = WoRFigaroCastleIsEast
	eventFlagSet(697, true)	-- 697 = ?
end

-- called by map.npc[5]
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

	eventFlagSet(460, false)	-- 460 = songOverride

	dialog"Next stop, Kohlingen!\nWatch your step!"

	eventFlagSet(220, true)	-- 220 = WoRFigaroCastleIsWest
	eventFlagSet(697, false)	-- 697 = ?
end

-- called by map.npc[5] & _0a694f (called by map.npc[5])
local _0a695e=||do
	dialog"There's something odd about this stratum…[CLEAR]It's as if we've bumped into something…\n[PROMPT] (Continue journey)\n[PROMPT] (Stop and explore)"
	return callForDialogResult(
		||do
			eventFlagSet(695, false)	-- 695 = ?
			eventFlagSet(623, false)	-- 623 = ? stuck at ancient castle ?
			eventFlagSet(919, false)	-- 919 = npc flag 151
			eventFlagSet(460, true)	-- 460 = songOverride

			setMap{mapIndex=1, dir=0, pos={0x43, 0x47}}
			worldScript{cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objSetVisible(objIndex, false)
				if not eventFlagGet(697) then	-- 697 = ?
					return _0a69ad(objIndex)
				end
				if not eventFlagGet(295) then	-- 295 = disableWarp ... ?
					return _0a6931(objIndex)
				end
				endScript()
			end}
		end,
		assert(Return)
	)
end

local _0a694f=|objIndex|do	-- world script
	setMap{mapIndex=61, zUpper=true, dir=0, pos={0x06, 0x22}}
	-- ... changes to event script
	-- ... but mind you, this call is in a worldScript() block and therefore worldScript env...
	-- so TODO do I make an eventScript(...) block that reverts the env back to eventScript here?
	-- ... only once you separate eventEnv from worldEnv from vehicleEnv from objEnv
	eventFlagSet(460, false)	-- 460 = songOverride
	eventFlagSet(695, true)	-- 695 = ?
	eventFlagSet(623, true)	-- 623 = ? stuck at ancient castle ?
	eventFlagSet(919, true)	-- 919 = npc flag 151
	sleep(1/2)
	_0a695e()
end

map.npc[5]=||do
	--_0a682f
	if eventFlagGet(164) then	-- inWoR
		--_0a68dc
		if not eventFlagGet(198) then	-- 198 = WoRFigaroCastle_gotEdgar
			dialog"I…it was awful…"
			return
		end
		--_0a68e6
		if eventFlagGet(623) then	-- 623 = ? stuck at ancient castle ?
			return _0a695e()
		end
		if not eventFlagGet(262) then	-- 262 = WoRFigaroCastleIsEast
			--_0a68fd
			dialog"[PROMPT] (Go to Figaro?)\n[PROMPT] (Stop?)"
			return callForDialogResult(
				||do
					objScript{objIndex=21, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 3)
					end}
					dialog("Urgggh!", {bottomOfScreen=true})
					eventFlagSet(220, false)	-- 220 = WoRFigaroCastleIsWest
					eventFlagSet(460, true)	-- 460 = songOverride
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
						if eventFlagGet(205) then	-- 205 = DarylsTomb_GotFalcon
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
					eventFlagSet(262, false)	-- 262 = WoRFigaroCastleIsEast
					eventFlagSet(460, true)	-- 460 = songOverride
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
						if eventFlagGet(205) then	-- 205 = DarylsTomb_GotFalcon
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
	elseif not eventFlagGet(72) then	-- FigaroCastle_gotEdgar
		--_0a68d8
		dialog"Beyond is the Figaro Castle Engine Room.\nWe're ready to leave at a moment's notice!"
	else
		dialog"Lots of requests this month!\nIf it's your wish, I'll take you beyond the mountains."
		if eventFlagGet(267) then	-- 267 = WoBFigaroCastleIsEast
			dialog"[PROMPT] (Go to Kohlingen?)\n[PROMPT] (Stop?)"
			return callForDialogResult(
				||do
					objScript{objIndex=21, block=true, cb=|objIndex|do
						objMove(objIndex, 0, 3)
					end}
					dialog("Urgggh!", {bottomOfScreen=true})
					eventFlagSet(267, false)	-- 267 = WoBFigaroCastleIsEast
					eventFlagSet(460, true)	-- 460 = songOverride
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
					eventFlagSet(460, false)	-- 460 = songOverride
					dialog"Next stop, Kohlingen!\nWatch your step!"
					eventFlagSet(268, true)	-- 268 = WoBFigaroCastleIsWest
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
					eventFlagSet(268, false)	-- 268 = WoBFigaroCastleIsWest
					eventFlagSet(460, true)	-- 460 = songOverride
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
					eventFlagSet(460, false)	-- 460 = songOverride
					dialog"Next stop, South Figaro.\nWatch your step!"
					eventFlagSet(267, true)	-- 267 = WoBFigaroCastleIsEast

				end,
				assert(Return)
			)
		end
	end
end

map.npc[6] = require 'ff6.event.59'.npc![10]

map.touch[0]=||do
	if eventFlagGet(198)		-- 198 = WoRFigaroCastle_gotEdgar
	and not eventFlagGet(199)	-- 199 = WoRFigaroCastle_Tentacles
	then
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

-- BEGIN Another figaroEmerge that didn't decode
			figaroEmerge()
		end}
		setMap{mapIndex=61, zUpper=true, dir=0, pos={6, 34}}
		setParentMap{mapIndex=1, dir=0, pos={81, 85}}
		eventFlagSet(262, 1)
		eventFlagSet(199, 1)
		eventFlagSet(695, 0)
		eventFlagSet(460, 0)
-- END Another figaroEmerge that didn't decode
		return
	end
	if eventFlagGet(164) then return end	-- 164 = inWoR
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

map.touch[1]=||do
	if eventFlagGet(622) then return end	-- 622 = ?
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
	eventFlagSet(622, true)	-- 622 = ?
	eventFlagSet(899, false)	-- 899 = npc flag #131
end

map.touch[2]=||do
	if eventFlagGet(205) then	-- 205 = DarylsTomb_GotFalcon
		--_0a5f32
		setMap{mapIndex=401, zUpper=true, dir=2, pos={0x2a, 0x05}, useStartEvent=true}
	else
		setMap{mapIndex=53, zUpper=true, dir=0, pos={0x15, 0x37}, useStartEvent=true}
	end
end

map.start=||do
	if not eventFlagGet(857) then	-- 857 = npc flag #89
		setMapLayer{layer=1, x=35, y=35, w=1, h=2, data={1, 166}, refresh=true}
		setMapLayer{layer=2, x=35, y=35, w=1, h=1, data={0}, refresh=true}
	end
	if eventFlagGet(695) then	-- 695 = ?
		setMapLayer{layer=1, x=35, y=40, w=1, h=2, data={4, 20}, refresh=true}
	end
	if eventFlagGet(438) then return end	-- 438 = mapObjNeedsLoad ?
	if not eventFlagGet(4) then return end	-- 4 = intro_edgar
	if not eventFlagGet(897) then return end	-- 897 = npc flag #129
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

return map
