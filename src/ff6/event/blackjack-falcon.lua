return |env|do setfenv(1, env)
-- blackjack / falcon common

-- called below by _0af56e, _0af579
local _0af58d=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	mapFlagSet(582, false)
	setMap{mapIndex=511, zUpper=true, dir=2, pos={0x00, 0x00}, vehicle=1}
	endScript()
end

_0af56e=||do
	dialog("[PROMPT](Lift-off)\n[PROMPT](Not just yet)", {bottomOfScreen=true})
	return callForDialogResult(
		assert(_0af58d),
		assert(Return)
	)
end -- return

-- this is used by map3, map6, map11
-- map3 is empty, map6 is the blackjack, map11 is the falcon
-- so this goes in blackjack/falcon,
-- and maybe all map3 does too?
_0af579=||do
	if mapFlagGet(159) then
		return _0af56e()
	end
	dialog("[PROMPT] (Find the Floating Continent)\n[PROMPT] (Lift-off)\n[PROMPT] (Not just yet)", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			dialog("[SETZER]: Quick!\nLet's jump onto that thing![CLEAR]Only 3 allowed in your party.\nThe others must stay on board.", {bottomOfScreen=true})
			_0acb9f()
			setUserControl(false)
			_0b41a5()
			setMap{mapIndex=6, zUpper=true, dir=3, pos={0x0f, 0x06}, noFadeIn=true, async=true}
			updateParty()
			_0ac5c1()
			if mapFlagGet(418) then return _0a583a() end
			fadeIn()
			waitForFade()
			dialog("Only 3 allowed in your party.\nThe others must stay on board.", {bottomOfScreen=true})
		end,
		assert(_0af58d),
		assert(Return)
	)
end

-- only called by _0b41a5 (map3, map6, map7, map11)
local _0b4188=||do
	mapFlagSet(1143, false)
	mapFlagSet(1144, false)
	mapFlagSet(1145, false)
	mapFlagSet(1146, false)
	mapFlagSet(1147, false)
	mapFlagSet(1148, false)
	mapFlagSet(1149, false)
	mapFlagSet(1150, false)
	mapFlagSet(1151, false)
	mapFlagSet(1152, false)
	mapFlagSet(1153, false)
	mapFlagSet(1154, false)
	mapFlagSet(1155, false)
	mapFlagSet(1156, false)
end


-- blackjack / falcon
-- called by map3, map6, map7, map11
_0b41a5=||do
	if not mapFlagGet(112) then return _0b4188() end
	if mapFlagGet(125) or mapFlagGet(157) then
		if not mapFlagGet(374) then return _0b4188() end
	end
	_0b4188()
	setCharSwitchFlags(0xde)
	if not mapFlagGet(416) then
		mapFlagSet(1143, true)
	end
	if not mapFlagGet(417) then
		mapFlagSet(1144, true)
	end
	if not mapFlagGet(418) then
		mapFlagSet(1145, true)
	end
	if not mapFlagGet(419) then
		mapFlagSet(1146, true)
	end
	if not mapFlagGet(420) then
		mapFlagSet(1147, true)
	end
	if not mapFlagGet(421) then
		mapFlagSet(1148, true)
	end
	if not mapFlagGet(422) then
		mapFlagSet(1149, true)
	end
	if not mapFlagGet(423) then
		mapFlagSet(1150, true)
	end
	if not mapFlagGet(424) then
		mapFlagSet(1151, true)
	end
	if not mapFlagGet(425) then
		mapFlagSet(1152, true)
	end
	if not mapFlagGet(426) then
		mapFlagSet(1153, true)
	end
	if not mapFlagGet(427) then
		mapFlagSet(1154, true)
	end
	if not mapFlagGet(428) then
		mapFlagSet(1155, true)
	end
	if not mapFlagGet(429) then
		mapFlagSet(1156, true)
	end
	setCharSwitchFlags(0xe1)
	if not mapFlagGet(416) then
		mapFlagSet(1143, false)
	end
	if not mapFlagGet(753) then
		mapFlagSet(1144, false)
	end
	if not mapFlagGet(418) then
		mapFlagSet(1145, false)
	end
	if not mapFlagGet(419) then
		mapFlagSet(1146, false)
	end
	if not mapFlagGet(420) then
		mapFlagSet(1147, false)
	end
	if not mapFlagGet(421) then
		mapFlagSet(1148, false)
	end
	if not mapFlagGet(422) then
		mapFlagSet(1149, false)
	end
	if not mapFlagGet(423) then
		mapFlagSet(1150, false)
	end
	if not mapFlagGet(424) then
		mapFlagSet(1151, false)
	end
	if not mapFlagGet(425) then
		mapFlagSet(1152, false)
	end
	if not mapFlagGet(426) then
		mapFlagSet(1153, false)
	end
	if not mapFlagGet(427) then
		mapFlagSet(1154, false)
	end
	if not mapFlagGet(428) then
		mapFlagSet(1155, false)
	end
	if not mapFlagGet(429) then
		mapFlagSet(1156, false)
	end
	if mapFlagGet(92) or mapFlagGet(106) then
		mapFlagSet(1152, false)
	end
	if mapFlagGet(125) or mapFlagGet(157) then
		mapFlagSet(1152, false)
	end
	return
end

-- called from map7, map12
_0af59d=||do
	dialog"Change party members?\n[PROMPT] No\n[PROMPT] Yes"
	return callForDialogResult(
		assert(Return),
		||do
			if mapFlagGet(164) then
				--_0a047d
				_0acb9f()
				setUserControl(false)
				updateParty()
				setMap{mapIndex=11, dir=3, pos={0x10, 0x08}, useStartEvent=true, async=true}
				return
			end
			_0b0e1c()
			if mapFlagGet(106) then
				_0acb9f()
			end
			--_0af5bc
			if not mapFlagGet(106) then
				--_0af601
				_0acbaf()
				_0af61a()
				charSetParty(1, 1)
				charSetParty(6, 1)
				openSelectPartyMenu(1, 66)
				partySetActive(1)
				_0acca4()
			end
			--_0af5c6
			updateParty()
			mapFlagSet(1143, false)
			mapFlagSet(1144, false)
			mapFlagSet(1145, false)
			mapFlagSet(1146, false)
			mapFlagSet(1147, false)
			mapFlagSet(1148, false)
			mapFlagSet(1149, false)
			mapFlagSet(1150, false)
			mapFlagSet(1151, false)
			mapFlagSet(1152, false)
			mapFlagSet(1153, false)
			mapFlagSet(1154, false)
			mapFlagSet(1155, false)
			mapFlagSet(1156, false)
			if not mapFlagGet(582) then
				setMap{mapIndex=7, dir=2, pos={0x0a, 0x1e}, noFadeIn=true, useStartEvent=true, async=true}
			end
			if mapFlagGet(582) then
				setMap{mapIndex=7, dir=0, pos={0x28, 0x10}, noFadeIn=true, useStartEvent=true, async=true}
			end
			playSound(44)
			fadeIn(4)
			setUserControl(true)
		end
	)
end

end	-- setfenv
