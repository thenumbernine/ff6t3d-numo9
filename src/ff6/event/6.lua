return |env|do setfenv(1, env)
---------------- map6_ ----------------
-- Blackjack: Exterior

--map6_npc0=||do end

-- also "blackjack_book"
map6_npc1=||do
	setMap{mapIndex=6, dir=3, pos={0x10, 0x06}, noFadeIn=true}
	setScreenLocked(true)
	_0ac5c1()
	SetPartyForCharFlag()
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 6)
		objSetDir(objIndex, 3)
	end}
	mapFlagSet(1116, true)
	createObj(17)
	fadeIn(8)
	objSetVisible(9, true)
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	setCharSwitchFlags(0xde)
	objSetVisible(50, true)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	if mapFlagGet(427) then
		objSetVisible(52, true)
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
	end
	if (not mapFlagGet(427)) and (mapFlagGet(419)) then
		objSetVisible(51, true)
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
	end
	sleep(2)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 35, true)
	end}
	dialog("[SETZER]: By all means! [PAUSE]\nTake a turn at the wheel!", {bottomOfScreen=true})
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	dialog("Operating instructions:", {bottomOfScreen=true})
	objScript{objIndex=9, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}

	local _0aa72d
	_0aa72d=||do
		dialog("Control Pad:\nL/R = direction\nUp/down = Altitude[CLEAR]Press the A Button to move forward. Press the X Button to go amidships. There you can change your party,[CLEAR]or purchase items.\nPress the B Button to land.\nPress the A Button to lift off.", {bottomOfScreen=true})
		dialog("All right?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
		return callForDialogResult(
			||do
				local _0aa747=||do
					objSetSolid(9, false)
					objSetSolid(1, false)
					objScript{objIndex=9, cb=|objIndex|do
						objMove(objIndex, 1, 2)
					end}
					objSetSolid(50, false)
					objScript{objIndex=50, cb=|objIndex|do
						objMoveDiag(objIndex, 3)
					end}
					if mapFlagGet(427) then
						objSetSolid(52, false)
						objScript{objIndex=52, cb=|objIndex|do
						objMove(objIndex, 2, 1)
						end}
					end
					if not mapFlagGet(427) and mapFlagGet(419) then
						objSetSolid(51, false)
						objScript{objIndex=51, cb=|objIndex|do
							objMove(objIndex, 2, 1)
						end}
					end
					sleep(1)
					setUserControl(false)
					objSetSolid(49, true)
					objSetSolid(50, true)
					objSetSolid(51, true)
					objSetSolid(52, true)
					PartyHideAllExceptLeaderAndGiveUserControl()
					setScreenLocked(false)
					mapFlagSet(367, true)
					mapFlagSet(1116, false)
					deleteObj(17)
					mapFlagSet(460, false)
					mapFlagSet(442, false)
					mapFlagSet(450, false)
				end

				--_0aa73a
				dialog("Shall I teach you a technique, too?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
				return callForDialogResult(
					||do
						--_0aa744
						dialog("Press the Start Button to view the world map.[CLEAR]Hold the Y Button down and use the Control Pad to move in all directions.[CLEAR]Use the L and R Buttons with the Control Pad for high speed turns.", {bottomOfScreen=true})
						_0aa747()
					end,
					assert(_0aa747)
				)
			end,
			assert(_0aa72d)
		)
	end

	return _0aa72d()
end

-- also map11_touch0
map6_touch0=||do
	if not mapFlagGet(435) or not mapFlagGet(436) then return end
	if mapFlagGet(122) or mapFlagGet(157) then
		if not mapFlagGet(374) then return end
	end
	if not mapFlagGet(367) then return end
	if mapFlagGet(158) then return _0af579() end
	if mapFlagGet(368) then return _0af56e() end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	mapFlagSet(368, true)
	mapFlagSet(582, false)
	mapFlagSet(460, false)
	setMap{mapIndex=511, dir=2, pos={0x00, 0x00}, vehicle=1}
	endScript()
end

map6_start=||do
	if mapFlagGet(582) then
		playSong(53)

		--_0b2a07
		setMapAnimationSpeed{tile=0, speed=32}
		setMapAnimationSpeed{tile=1, speed=32}
		setMapAnimationSpeed{tile=2, speed=32}
		setMapAnimationSpeed{tile=3, speed=32}
		setMapAnimationSpeed{tile=4, speed=32}
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-8, vscroll=0}
		changeBackgroundPalette{func=7, color=7, intensity=3, 96, 111}

	else
		--_0b2a1e
		setMapAnimationSpeed{tile=0, speed=0}
		setMapAnimationSpeed{tile=1, speed=0}
		setMapAnimationSpeed{tile=2, speed=0}
		setMapAnimationSpeed{tile=3, speed=0}
		setMapAnimationSpeed{tile=4, speed=0}
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
		for i=1,31 do
			changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
		end
		for i=1,4 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 96, 99}
		end
		for i=1,3 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 100, 102}
		end
		for i=1,2 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 103, 105}
		end
		for i=1,2 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 106, 108}
		end
		for i=1,3 do
			changeBackgroundPalette{func=1, color=2, intensity=3, 109, 111}
		end

		playSong(0)
	end
end

end	-- setfenv
