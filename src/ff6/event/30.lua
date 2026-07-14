return |env|do setfenv(1, env)
---------------- map30_ ----------------
-- Narshe Indoors

-- called from map30_npc25, map291_touch0, etc etc
_0c9ae0=||do
	for i=1,20 do
		changeBackgroundPalette{func=0, color=4, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=1, color=4, intensity=3}
	end
end

-- called by map30_npc1, map115_npc0, map278_npc0, _0b9aae, map156_touch12=map156_touch13:=map156_touch14:=map156_touch15:=map156_touch16:=map156_touch17:=map156_touch18, etc...
_0ad015=||do
	for i=1,31 do
		changeBackgroundPalette{func=3, color=7, intensity=3}
	end
end

-- narshe maps start...
map30_start=map24_start:=map25_start:=map26_start:=map27_start:=map28_start:=map29_start:=||do
	if mapFlagGet(460) then return end
	if mapFlagGet(164) then
--_0c3969:
		playSong(79)
	else
		playSong(23)
	end
end

map30_npc25=||do
	if mapFlagGet(184) then
		dialog"“Cursed Shld”…\nIf we could break its curse.\nImagine its defensive power!"
	else
		dialog"Cough…\nTake…this…"
		sleep(1/2)
		playSound(103)
		_0c9ae0()
		dialog"“Cursed Shld”…\nIf we could break its curse.\nImagine its defensive power!"
		mapFlagSet(184, true)
		giveItem(102)
	end
end

map30_touch2=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x12, 0x18}, useStartEvent=true}
end
map30_touch3=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x31, 0x0e}, useStartEvent=true}
end
map30_touch4=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x35, 0x08}, useStartEvent=true}
end
map30_touch5=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x34, 0x27}, useStartEvent=true}
end
map30_touch6=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x20, 0x12}, useStartEvent=true}
end

map30_npc22=||do
	dialog"NARSHE'S ELDER: Our battle lies before us. We must make ourselves ready."
end
map30_npc23=||do
	dialog"BANON: Get the Espers to understand, and we can bring this war to a screeching halt.\n[CLEAR]\n[TERRA]…\nI know you can do this…"
end
map30_npc24=||do
	dialog"ARVIS: The sealed gate stands at the eastern edge of the Empire.\n[CLEAR]\nThere's a base there, but somehow we'll have to slip through…"
end

map30_npc1=map30_npc5:=map30_npc6:=map30_npc7:=map30_npc8:=map30_npc9:=map30_npc10:=||do
	SetCharFlagForDir()
	charSwitch{
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				objSetDir(objIndex, 1)
			end}
		end},
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 3)
				objSetDir(objIndex, 1)
			end}
		end},
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objSetDir(objIndex, 1)
			end}
		end},
	}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	if mapFlagGet(1) then
--_0ca274:
		dialog"OLD MAN: Make your way out through the mines! I'll keep these brutes occupied!"
		return
	end
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objSetSolid(17, false)
	dialog"GIRL: Where am I…?"
	sleep(1/2)
	pixelateScreen(15)
	sleep(1/2)
	dialog"OLD MAN: Whoa!\nAnd I only just removed the crown!\n\n[CLEAR]\nGIRL: …head…hurts…"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	for i=1,3 do
		pixelateScreen(15)
		sleep(1/2)
	end
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	createObj(20)
	objSetVisible(20, true)
	sortObjects()
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		sleep(4/15)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	dialog"OLD MAN: Easy! This is a Slave Crown. The others had complete control over you while you were wearing it."
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(8/15)
		objAction(objIndex, 32, false)
		sleep(8/15)
	end}
	dialog"GIRL: I can't remember a thing…\nOLD MAN: Don't worry.\nIt'll all come back to you…in time, that is.\n[CLEAR]\n………"
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(8/15)
	end}
	for i=1,3 do
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
			sleep(1/15)
		end}
	end
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 1, false)
		sleep(4/15)
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	objSetVisible(17, false)
	objSetVisible(20, false)
	sortObjects()
	_0ad00f()
	dialog("A mysterious young woman, controlled by the Empire, and born with the gift of magic……", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	charSetName(0, 0)
	charNameChange(0)
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 29)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(17, true)
	sortObjects()
	fadeIn()
	waitForFade()
	_0ad015()
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1/2)
	dialog"My name.\n…is…[TERRA]…\n[CLEAR]\nOLD MAN: Impressive!\nI've never heard of anyone recovering this fast…!"
	sleep(1)
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=19, zUpper=true, dir=3, pos={0x32, 0x0f}, noFadeIn=true, async=true}
	objSetVisible(0, false)
	fadeIn(8)
	waitForFade()
	sleep(6/4)
	createObj(18)
	createObj(19)
	createObj(16)
	createObj(17)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 22)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 23)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 7)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(4/15)
	end}
	sleep(1)
	playSound(151)
	sleep(1/4)
	playSound(151)
	sleep(1)
	playSound(151)
	sleep(1/4)
	playSound(151)
	sleep(1/4)
	playSound(151)
	objWaitFor(19)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 22)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 23)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objSetSolid(16, false)
	objSetSolid(17, false)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 7)
		sleep(4/15)
	end}
	playSound(230)
	sleep(1/4)
	playSound(230)
	sleep(1/4)
	playSound(230)
	dialog"SOLDIER: Open up!\nGive us back the girl and the Empire's Magitek Armor!!"
	objSetSolid(16, true)
	objSetSolid(17, true)
	setMap{mapIndex=30, zUpper=true, dir=3, pos={0x3f, 0x1d}, noFadeIn=true}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 66, 29)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(17, true)
	sortObjects()
	fadeIn()
	waitForFade()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	playSound(44)
	setMapLayer{layer=1, x=66, y=33, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 6)
	end}
	playSound(230)
	sleep(1/4)
	playSound(230)
	sleep(1/4)
	playSound(230)
	dialog"SOLDIER: Open this door!\nWe want that girl!\nShe's an officer of the Empire!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 6)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	dialog"[TERRA]: Empire…?\nMagitek Armor…?"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
	end}
	dialog"OLD MAN: Look,\nI have to get you out of here!\nI don't have time to explain!"
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		sleep(4/15)
	end}
	setScreenLocked(false)
	dialog"OLD MAN: Over here!"
	setUserControl(true)
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 7)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	mapFlagSet(1541, false)
	mapFlagSet(1542, false)
	mapFlagSet(1544, true)
	objSetVisible(18, false)
	sortObjects()
	mapFlagSet(1, true)
	objSetSolid(17, true)
	mapFlagSet(460, false)
end

map30_npc2=map30_npc3:=map30_npc4:=||do
	if mapFlagGet(1) then
--_0ca268:
		playSound(230)
		sleep(1/4)
		playSound(230)
		sleep(1/4)
		playSound(230)
		dialog"SOLDIER: Open this door!\nWe want that girl!\nShe's an officer of the Empire!"
	else
		dialog"Locked."
	end
end

map30_touch0=||do
	if mapFlagGet(164) then return end
	if not mapFlagGet(25) or mapFlagGet(33) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	createObj(17)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 55, 31)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	SetPartyForCharFlag()
	setScreenLocked(true)
	objSetSolid(0, false)
	objSetSolid(4, false)
	objSetSolid(14, false)
	objScript{objIndex=14, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	dialog"ARVIS: Banon! King [EDGAR]!\n…and [TERRA]!!!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	dialog"BANON: Arvis!\nWhat's happening here in Narshe?\n[CLEAR]\nARVIS: The town's neutral.\nI've tried to get the people to side with the Returners, but…\n[CLEAR]\nAnyway, why on earth have you come here?"
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[EDGAR]: First, how are your people doing?\n[CLEAR]\nARVIS: They all went…slightly berserk when the Esper was discovered."
	sleep(1/2)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"BANON: We believe this young woman is our only hope of reaching out to that Esper.\n[CLEAR]\nARVIS: My people are dying to know what the Esper looks like.\n[CLEAR]\nMaybe [TERRA] can help restore some order to our town…?"
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(6/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"[EDGAR]: That Esper is either going to save us…or dig us an early grave…"
	sleep(1)
	objSetSolid(0, true)
	objSetSolid(4, true)
	objSetSolid(14, true)
	fadeOut(4)
	waitForFade()
	mapFlagSet(33, true)
	mapFlagSet(1577, false)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	setScreenLocked(false)
	mapFlagSet(811, false)
	mapFlagSet(812, false)
	mapFlagSet(813, false)
	_0aad4c()
end

end	-- setfenv
