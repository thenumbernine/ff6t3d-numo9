local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map57_ ----------------
-- Figaro Castle Left Tower

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f

map.npc[0]=||do
	setCharSwitchFlags(0xde)
	if eventFlagGet(420) then
		--_0a6c81
		dialog"I wanna marry the king!"
	else
		dialog"His highness said he'd marry me when I get older!"
	end
end

map.npc[1]=||do
	if eventFlagGet(73) then
		--_0a6d5f
		dialog"MATRON: [SABIN]…\nEvery bit an adult, now…[CLEAR]I remember that time so vividly. I was so angry…[CLEAR]I learned something important on that day…"
		return
	end
	if eventFlagGet(5) then
		--_0a6d5b
		dialog"MATRON: [EDGAR]'s at it again!? He hits on anything that moves!"
		return
	end
	eventFlagSet(776, true)
	eventFlagSet(790, true)
	eventFlagSet(460, true)
	eventFlagSet(5, true)
	fadeOutSong(112)
	dialog"MATRON: [EDGAR] has a twin brother. He was such a nice boy…"
	sleep(10/4)
	eventFlagSet(1022, true)
	setMap{mapIndex=60, zUpper=true, dir=2, pos={0x64, 0x14}, noFadeIn=true}
	fadeInSong(139, 127, true)
	objSetSprite(0, 4)
	objSetPal(0, 0)
	objSetVisible(16, false)
	objSetVisible(17, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(1)
	end}
	fadeIn()
	waitForFade()
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 35, true)
	end}
	sleep(5/4)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 1)
	end}
	dialog"YOUTH: Brother,\nWhat's wrong with father?\nWhat's all this talk of his successor?[CLEAR][EDGAR]: Are you blind?\nLook how thin his face has become!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	for i=1,2 do
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	sleep(1)
	dialog"YOUTH: ?……What is it?"
	objScript{objIndex=19, cb=|objIndex|do
		sleep(2/15)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 1)
	end}
	setScreenLocked(true)
	dialog("YOUTH: Brother!", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	objScript{objIndex=19, cb=|objIndex|do
		sleep(2/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	dialog"YOUTH: Tears……?!"
	sleep(1)
	_0ad00f()
	sleep(1)
	dialog("[EDGAR]'s twin brother, who traded the throne for his own freedom…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	charSetName(5, 5)
	objSetSprite(5, 5)
	objSetPal(5, 0)
	charNameChange(5)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn()
	sleep(1)
	fadeOutSong(128)
	_0ad015()
	sleep(1)
	eventFlagSet(1022, false)
	setMap{mapIndex=57, zUpper=true, dir=3, pos={0x3b, 0x15}, noFadeIn=true}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objSetSprite(0, 0)
	objSetPal(0, 2)
	objSetVisible(49, true)
	fadeIn()
	sleep(1)
	dialog"MATRON: Yes…\nHis name is [SABIN]. Oh, he looked so like his father![CLEAR]When he ran away, he was a sweet little child.\nI wonder what he's like now?"
	fadeInPrevSong(128)
	eventFlagSet(460, false)
end

return map
