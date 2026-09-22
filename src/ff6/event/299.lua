return |env|do setfenv(1, env)
---------------- map299_ ----------------
-- Darill's Tomb: Upstairs

-- map299 only
local _0a41b3=||do
	setMapLayer{layer=1, x=28, y=38, w=1, h=2, data={1, 11}}
	setMapLayer{layer=2, x=28, y=38, w=1, h=2, data={0, 95}}
	refreshMapLayerChanges()
end

-- 299 only
local _0af1ed=||do
	if not mapFlagGet(690) or mapFlagGet(204) then return end
	setMapLayer{layer=1, x=100, y=7, w=1, h=2, data={1, 11}}
	setMapLayer{layer=2, x=100, y=7, w=1, h=2, data={0, 95}}
	refreshMapLayerChanges()
end

map299_touch5=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog"Letters have been carved here."
	dialog"\nDLRO"
	mapFlagSet(194, true)
end
map299_touch6=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog"Letters have been carved here."
	dialog"\nERAU"
	mapFlagSet(195, true)
end
map299_touch7=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog"Letters have been carved here."
	dialog"\nQSSI"
	mapFlagSet(196, true)
end
map299_touch8=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog"Letters have been carved here."
	dialog"\nWEHT"
	mapFlagSet(197, true)
end
map299_touch9=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	if mapFlagGet(274) then
		dialog"\nERAUQS SI DLROW EHT"
		return
	end
	dialog"The tombstone is blank.\nCarve something?\n[PROMPT]  Yes\n [PROMPT]  No"
	callForDialogResult(
		||do
			if not mapFlagGet(194) or not mapFlagGet(195) or not mapFlagGet(196) or not mapFlagGet(197) then
				dialog"Nothing appropriate comes to mind…"
				return
			end
			dialog"[PROMPT] DLRO\n[PROMPT] ERAU\n[PROMPT] QSSI\n[PROMPT] WEHT"
			callForDialogResult(
				||do
					dialog"[PROMPT] ERAU\n[PROMPT] QSSI\n[PROMPT] WEHT"
					callForDialogResult(
						||do
							dialog"\n[PROMPT] QSSI\n[PROMPT] WEHT"
							callForDialogResult(
								||do
									dialog"\nWEHTQSSI ERAUDLRO"
								end,
								||do
									dialog"\nQSSIWEHT ERAUDLRO"
								end
							)
						end,
						||do
							dialog"\n[PROMPT] ERAU\n[PROMPT] WEHT"
							callForDialogResult(
								||do
									dialog"\nWEHT ERAUQSSIRO DL"
								end,
								||do
									dialog"\nERAUWEHT QSSIRO DL"
								end
							)
						end,
						||do
							dialog"\n[PROMPT] ERAU\n[PROMPT] QSSI"
							callForDialogResult(
								||do
									dialog"\nQSSIAU ERWEHTDLRO"
								end,
								||do
									dialog"\nERAUQSSIWEHTDLRO"
								end
							)
						end
					)
				end,
				||do
					dialog"[PROMPT] DLRO\n[PROMPT] QSSI\n[PROMPT] WEHT"
					callForDialogResult(
						||do
							dialog"\n[PROMPT] QSSI\n[PROMPT] WEHT"
							callForDialogResult(
								||do
									dialog"\nWEHTQSSIDLROERAU"
								end,
								||do
									dialog"\nQSSIWEHTDLROERAU"
								end
							)
						end,
						||do
							dialog"\n[PROMPT] DLRO\n[PROMPT] WEHT"
							callForDialogResult(
								||do
									dialog"\nWEHTDLROQSSIERAU"
								end,
								||do
									dialog"\nDLROWEHTQSSIERAU"
								end
							)
						end,
						||do
							dialog"\n[PROMPT] DLRO\n[PROMPT] QSSI"
							callForDialogResult(
								||do
									dialog"\nQSSIDLROWEHTERAU"
								end,
								||do
									dialog"\nDLROQSSIWEHTERAU"
								end
							)
						end
					)
				end,
				||do
					dialog"[PROMPT] DLRO\n[PROMPT] ERAU\n[PROMPT] WEHT"
					callForDialogResult(
						||do
							dialog"\n[PROMPT] ERAU\n[PROMPT] WEHT"
							callForDialogResult(
								||do
									dialog"\nWEHTERAUDLROQSSI"
								end,
								||do
									dialog"\nERAUWEHTDLROQSSI"
								end
							)
						end,
						||do
							dialog"\n[PROMPT] DLRO\n[PROMPT] WEHT"
							callForDialogResult(
								||do
									dialog"\nWEHTDLRO ERAUQSSI"
								end,
								||do
									dialog"\nDLROWEHT ERAUQSSI"
								end
							)
						end,
						||do
							dialog"\n[PROMPT] DLRO\n[PROMPT] ERAU"
							callForDialogResult(
								||do
									dialog"\nERAUDLROHT WEQSSI"
								end,
								||do
									dialog"\nDLRO ERAUHT WEQSSI"
								end
							)
						end
					)
				end,
				||do
					dialog"[PROMPT] DLRO\n[PROMPT] ERAU\n[PROMPT] QSSI"
					callForDialogResult(
						||do
							dialog"\n[PROMPT] ERAU\n[PROMPT] QSSI"
							callForDialogResult(
								||do
									dialog"\nQSSI ERAUDL ROWEHT"
								end,
								||do
									dialog"\nERAUQS SI DLROW EHT"
									mapFlagSet(274, true)
									objScript{objIndex=49, block=true, cb=|objIndex|do
										objAction(objIndex, 33, false)
									end}
									fadeOutSong{speed=16}
									waitForSPC{port=3}
									dialog("\nERAUQS SI DLROW EHT", {async=true,hideBG=true})
									playSong(62)
									waitForDialogWindow()
									dialog("\n  Find the “Exp. Egg” hidden\n[TAB 10]in a back room\n[TAB 5]in the 3rd basement…[END]A", {hideBG=true})
								end
							)
						end,
						||do
							dialog"\n[PROMPT] DLRO\n[PROMPT] QSSI"
							callForDialogResult(
								||do
									dialog"\nQSSIRO DLERAUWEHT"
								end,
								||do
									dialog"\nDLROQSSIAU ERWEHT"
								end
							)
						end,
						||do
							dialog"\n[PROMPT] DLRO\n[PROMPT] ERAU"
							callForDialogResult(
								||do
									dialog"\nAUERDLRO QSSIWEHT"
								end,
								||do
									dialog"\nDLROERAU QSSIWEHT"
								end
							)
						end
					)
				end
			)
		end,
		||do end
	)
end
map299_touch0=||do
	if mapFlagGet(689) or not mapFlagGet(432) or not mapFlagGet(436) then return end
	mapFlagSet(689, true)
	playSound(187)
	shakeScreen(241)
	return _0a41b3()
end

map299_touch3=||do
	if not mapFlagGet(434) or not mapFlagGet(436) or not mapFlagGet(691) then return end
	objSetSolid(49, false)
	objSetSolid(17, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 5)
		objEnableAnimation(objIndex)
	end}
	mapFlagSet(692, true)
	setMap{mapIndex=300, zUpper=true, dir=2, pos={0x45, 0x08}, useStartEvent=true}
	objSetSolid(49, true)
end

map299_touch4=||do
	objSetSolid(49, false)
	objSetSolid(17, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
		sleep(1/15)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objEnableAnimation(objIndex)
	end}
	mapFlagSet(692, false)
	objSetSolid(49, true)
end

map299_touch2=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog("\n[TAB 6]DARYL SLEEPS HERE[END]", {hideBG=true})
	if mapFlagGet(690) then return end
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	createObj(16)
	objSetVisible(16, true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	deleteObj(16)
	for i=1,2 do _0ac7fe() end
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
		sleep(4/15)
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	eventBattle{eventBattleOptionsIndex=85, background=63}
	PostBattle()
	fadeIn()
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(6/15)
		objAction(objIndex, 27, false)
		sleep(4/15)
		objAction(objIndex, 28, false)
	end}
	playSound(187)
	shakeScreen(242)
	mapFlagSet(690, true)
	_0af1ed()
end

map299_touch1=||do
	fadeOut(8)
	waitForFade()
	mapFlagSet(460, true)
	fadeOutSong{speed=48}
	waitForSPC{port=3}
	playSong(17)
	charSetParty(9, 0)
	updateParty()
	setMap{mapIndex=301, zUpper=true, dir=0, pos={0x17, 0x03}, noFadeIn=true, async=true}
	changeBackgroundPalette{func=5, color=7, intensity=0, 40, 40}
	mapFlagSet(449, true)
	mapFlagSet(450, true)
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 28, 6)
		objSetDir(objIndex, 3)
	end}
	for i=1,31 do _0a434e() end
	setScreenLocked(false)
	fadeIn()
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	dialog"[SETZER]: This brings back a lot of memories."
	objScript{objIndex=20, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	setUserControl(true)
	sleep(6/4)
	for i=1,8 do _0a433f() end
	createObj(16)
	objSetVisible(16, true)
	createObj(17)
	objSetVisible(17, true)
	for i=1,24 do _0a433f() end
	dialog("DARYL: This experimental airship is probably a bit unstable.", {hideBG=true,bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 24, false)
	end}
	sleep(1/4)
	dialog("[SETZER]: You can't be serious!\nWhat are you trying to prove?!", {hideBG=true,bottomOfScreen=true})
	for i=1,8 do _0a434e() end
	deleteObj(16)
	deleteObj(17)
	for i=1,24 do _0a434e() end
	mapFlagSet(497, true)
end

map299_start=||do
	if mapFlagGet(691) then
		setMapLayer{layer=3, x=55, y=15, w=3, h=4, data={2, 8, 2, 1, 1, 1, 1, 1, 1, 3, 1, 3}, refresh=true}
		if not mapFlagGet(692) then
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objSetPos(objIndex, 56, 16)
			end}
		end
	end
	if mapFlagGet(689) then
		_0a41b3()
	end
	_0af1ed()
end

end	-- setfenv
