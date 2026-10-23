return |env|do setfenv(1, env)
-- phantom train common

-- called by (phantom forest) map145 & (cyan's dream) map322
_0b8cb0=||do
	setMapLayer{layer=1, x=25, y=9, w=4, h=3, data={133, 139, 132, 139, 30, 1, 30, 1, 30, 30, 30, 30}}
	setMapLayer{layer=2, x=25, y=7, w=3, h=5, data={101, 144, 100, 117, 144, 116, 92, 92, 93, 43, 43, 44, 1, 1, 1}}
	refreshMapLayerChanges()
end

-- called by
-- map145_npc6, map145_npc7, map145_npc8
-- map149_npc0
-- map151_npc1
-- map152_npc0
_0baad9=||do
	dialog"[SABIN]: But…\nThe greater our number,\nthe slower we can move.\n[PAUSE]Forget it!"
end

-- called by phantom train "look out" & by map145_npc0 "e.s.c.a.p.e..."
_0b69d8=||do
	objScript{objIndex=52, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
end

-- map145, map149, map151
_0baced=||do
	dialog"Look out!"
	_0b69d8()
	eventBattle{eventBattleOptionsIndex=47, background=63}
	PostBattle()
	updateParty()
	fadeIn()
end

-- Me consoldating several functions
InviteGhost=|objIndex|do
	dialog"[SABIN]: What is it?\n[CYAN]: Seems to want to come with us.[CLEAR]Bring it along?\n[PROMPT](Sure)\n[PROMPT](No way)"
	return callForDialogResult(
		||do
			-- count party, if count == 4 then complain
			_0ac5c1()
			if mapFlagGet(419) then return _0baad9() end

			setCharSwitchFlags(0xde)
			if mapFlagGet(423) then
				charResetStats(8, 17)
				createObj(8)
				charSetParty(8, 1)
				objSetSprite(8, 20)
				objSetPal(8, 0)
				charSetName(8, 17)
				objStatusAnd(8, 0x4008)
				objIncHP(8, math.huge)
				objIncMP(8, math.huge)
				objSetVisible(objIndex, false)
			else
				charResetStats(7, 16)
				createObj(7)
				charSetParty(7, 1)
				objSetSprite(7, 20)
				objSetPal(7, 0)
				charSetName(7, 16)
				objStatusAnd(7, 0x4008)
				objIncHP(7, math.huge)
				objIncMP(7, math.huge)
				objSetVisible(objIndex, false)
			end
		end,
		assert(Return)
	)
end

end	-- setfenv
