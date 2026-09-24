return |env|do setfenv(1, env)
---------------- map152_ ----------------
-- Phantom Train: Caboose

map152_npc0=||do
	dialog"[SABIN]: What is it?\n[CYAN]: Seems to want to come with us.[CLEAR]Bring it along?\n[PROMPT](Sure)\n[PROMPT](No way)"
	return callForDialogResult(
		||do
			-- count party, if count == 4 then complain
			_0ac5c1()
			if mapFlagGet(419) then return _0baad9() end

			setCharSwitchFlags(0xde)
			if mapFlagGet(423) then
				--_0baccf
				charResetStats(8, 17)
				createObj(8)
				charSetParty(8, 1)
				objSetSprite(8, 20)
				objSetPal(8, 0)
				charSetName(8, 17)
				objStatusAnd(8, 0x4008)
				objIncHP(8, math.huge)
				objIncMP(8, math.huge)
				objSetVisible(16, false)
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
				objSetVisible(16, false)
			end
		end,
		assert(Return)
	)
end

end	-- setfenv
