local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map330_ ----------------
-- Albrook: Cafe/Relic Shop

-- only called by map330
local _0c5e72=||do
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objAction(objIndex, 10, true)
			sleep(8/15)
			objAction(objIndex, 11, true)
			sleep(8/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objAction(objIndex, 14, false)
			sleep(4/15)
			objSetDir(objIndex, 3)
			sleep(8/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 16, true)
			sleep(8/15)
			objAction(objIndex, 17, true)
			sleep(8/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(8/15)
			objAction(objIndex, 31, false)
			sleep(4/15)
			objSetDir(objIndex, 3)
			sleep(8/15)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objAction(objIndex, 45, false)
			sleep(16/15)
		until false
	end}
	objScript{objIndex=29, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objAction(objIndex, 45, false)
			sleep(16/15)
		until false
	end}
end



map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(125) then return end
	spcInterrupt(0x800181)
	eventFlagSet(635, true)
end
map.touch[2]=||do
	if eventFlagGet(125) then return end
	spcInterrupt(0xff0181)
	eventFlagSet(635, false)
end

map.npc[6] = require 'ff6.event.323'.npc![3]

map.npc[8]=||do
	dialog"Ah…welcome!"
end
map.npc[9]=||do
	dialog"Hey…you're not of the Empire!\nGet outta here!"
end
map.npc[10]=||do
	dialog"In any case, you're probably broke!"
end
map.npc[11]=||do
	dialog"Ahaaa!!\nWhooopie!"
end
map.npc[7]=||do
	dialog"Nuts!\nThese soldiers are absolutely insane!"
end

map.npc[1]=||do
	if eventFlagGet(164) then
		--_0c5b79
		dialog"Oh…I think back on how nice the world used to be…"
		sleep(1/2)
		pixelateScreen(2)
		sleep(1/2)
		fadeOutSong(160)
		fadeOut(4)
		waitForFade()
		eventFlagSet(1633, true)
		setMap{mapIndex=330, dir=0, pos={0x0c, 0x14}, noFadeIn=true, async=true}
		fadeInSong(21, 32, true)
		_0c5e72()
		objSetVisible(49, false)
		sortObjects()
		setScreenLocked(true)
		tintColors(3, 4, 119)
		tintColors(3, 128, 255)
		fadeIn(4)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 4)
		end}
		sleep(32/4)
		fadeOutSong(160)
		sleep(1)
		fadeOut(2)
		waitForFade()
		sleep(1)
		eventFlagSet(1633, false)
		setMap{mapIndex=330, dir=0, pos={0x0c, 0x14}, noFadeIn=true, useStartEvent=true, async=true}
		objSetVisible(49, true)
		sortObjects()
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		setScreenLocked(false)
		fadeIn(4)
		waitForFade()
		sleep(1/2)
		dialog"…and realize it'll never be the same again…"
		setUserControl(true)
	elseif eventFlagGet(125) then
		--_0c608a
		dialog"Since the soldiers are leaving, business is bound to pick up. Oops…better keep my mouth shut."
	else
		dialog"This cafe is like an Imperial soldiers' dormitory!"
	end
end

map.npc[2]=map.npc[3]:=map.npc[4]:=map.npc[5]:=||do
	playSound(184)
	dialog"Sure! No problem!"
	playSound(184)
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(51)
	else
		openShopMenu(40)
	end
end

map.touch[3]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x12, 0x0d}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x12, 0x0d}, useStartEvent=true}
	end
end

map.touch[4]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x2c, 0x0e}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x2c, 0x0e}, useStartEvent=true}
	end
end

map.start=||do
	--_0c5f36
	if eventFlagGet(164) then
		spcInterrupt(0xff0181)
		playSong(52)
	elseif eventFlagGet(125) then
		spcInterrupt(0xff0181)
		playSong(29)
	elseif eventFlagGet(635) then
		spcInterrupt(0x800181)
		playSong(21)
	else
		spcInterrupt(0xff0181)
		playSong(21)
	end

	if not eventFlagGet(438) then _0c5e72() end
end

return map
