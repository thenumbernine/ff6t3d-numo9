local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map264_ ----------------
-- Magitek Factory: Garbage Room

map.start=||do
	changeMapPalette(14, 12)
	changeMapPalette(15, 10)
end

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	if eventFlagGet(627) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
	end}
	playSound(223)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
	end}
	spcInterrupt(0x0000f2)
	setMap{mapIndex=263, dir=2, pos={0x11, 0x1e}, noFadeIn=true, useStartEvent=true}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 28, false)
	end}
	fadeIn()
	waitForFade()
	playSound(223)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
		changeLayerPriority(0)
	end}
	spcInterrupt(0x0000f2)
	setUserControl(true)
end

local map263 = require 'ff6.event.263'
map.npc[4] = map263.npc![8]
map.npc[5] = map263.npc![9]

-- also map274_npc6, map274_npc7, map274_npc8, map274_npc9, map274_npc10, map274_npc11:
map.npc[6]=||do
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Ifrit.”[END]\n"
	playSound(141)
	flashScreenColor(224)
	eventFlagSet(1607, false)
	objSetVisible(22, false)
	sortObjects()
	giveEsper(55)
	setUserControl(true)
end

map.npc[7]=||do
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Shiva.”[END]E"
	playSound(141)
	flashScreenColor(224)
	eventFlagSet(1608, false)
	objSetVisible(23, false)
	sortObjects()
	giveEsper(56)
	setUserControl(true)
end

return map
