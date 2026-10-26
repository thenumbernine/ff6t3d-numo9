local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map165_ ----------------
-- Mobliz: Other Rooms

local map162_start = require 'ff6.event.162'!.start

map.touch[1]=||do
	if not mapFlagGet(190) or mapFlagGet(191) then return end
	if mapFlagGet(659) then return end
	setUserControl(true)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 2)
	end}
	objSetVisible(19, false)
	sortObjects()
	mapFlagSet(659, true)
end
map.touch[2]=||do
	if not mapFlagGet(190) then return end
	setMap{mapIndex=150, dir=2, pos={0x28, 0x32}, useStartEvent=true}
	setUserControl(true)
end
map.npc[4]=||do
	dialog"DUANE: I…don't know what to do. Katarin's pregnant…"
end
map.touch[0]=||do
	if mapFlagGet(164) then
		--_0c50bf
		setMap{mapIndex=158, dir=2, pos={0x06, 0x16}, useStartEvent=true}
		spcInterrupt(0xff0181)
	else
		setMap{mapIndex=157, dir=2, pos={0x06, 0x16}, useStartEvent=true}
	end
end

map.start=||do
	map162_start()
	if not mapFlagGet(164) then return end
	setMapLayer{layer=1, x=10, y=43, w=3, h=3, data={7, 160, 160, 23, 176, 176, 211, 224, 224}}
	setMapLayer{layer=2, x=10, y=42, w=3, h=4, data={196, 186, 186, 188, 186, 186, 188, 68, 68, 68, 68, 68}}
	refreshMapLayerChanges()
	if not mapFlagGet(190) then return end
	setMapLayer{layer=1, x=6, y=15, w=2, h=4, data={1, 8, 8, 224, 8, 224, 1, 8}}
	setMapLayer{layer=2, x=6, y=15, w=2, h=4, data={1, 67, 1, 67, 1, 83, 1, 35}}
	refreshMapLayerChanges()
end

map.npc[0]=||do
	dialog"The entrance to the Serpent Trench is south of Crescent Mountain."
end

-- map.npc[2] only
local _0c67c0=||do
	objSetVisible(18, false)
	sortObjects()
	mapFlagSet(1620, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
end
map.npc[2]=||do
	mapFlagSet(638, true)	-- letter read
	if not mapFlagGet(639) then
		if mapFlagGet(649) then
			_0c67c0()
			dialog"I can't get used to Imperial troopers walking the streets of Maranda, but otherwise things are okay.[CLEAR]Flowers are blooming in the garden, telling me spring is here.[CLEAR]How are you doing?\nI'm so worried. I wish I could fly to your side![CLEAR]Rest, and know that I think about you constantly.\nCome back to me.\n[TAB 22]Lola[END]"
			mapFlagSet(639, true)
		end
	--_0c6780
	elseif not mapFlagGet(640) then
		_0c67c0()
		dialog"I can't find your favorite record…\nI thought I'd play it and you'd be with me, but…"
		mapFlagSet(640, true)
	--_0c6790::
	elseif not mapFlagGet(641) then
		_0c67c0()
		dialog"Mother's taken ill. We can't afford medicine.\nIf only we had some Tonic…"
		mapFlagSet(641, true)
	--_0c67a0
	elseif not mapFlagGet(642) then
		_0c67c0()
		dialog"I haven't heard from you.\nI'm so worried…"
		mapFlagSet(642, true)
	--_0c67b0
	elseif not mapFlagGet(643) then
		_0c67c0()
		dialog"You said you were reading a book. If only I could read it, too…"
		mapFlagSet(643, true)
	end
end

map.npc[1]=||do
	if mapFlagGet(648) and not mapFlagGet(653) then
		dialog"I heard…\nIn my name you send Lola many things…[CLEAR]I wish to thank you.\nPlease accept this as a token of my appreciation.[CLEAR]\n[TAB 5]Received “Tintinabar.”[END]"
		giveItem(229)
		mapFlagSet(653, true)
	--_0c6888
	elseif not mapFlagGet(639) then
		dialog"INJURED LAD: I'm from Maranda. The Empire invaded, and made me join their army.[CLEAR]I fled when I heard we were making for Doma.\nThey caught me…and did this…[CLEAR]Now I can't even move. [PAUSE]\nI'll never see Lola again…[CLEAR]On the desk is a letter.\nWill you please read it?"
		mapFlagSet(649, true)
	--_0c6894
	elseif not mapFlagGet(644) then
		dialog"I'd like to write her back, but I can't even pick up a pen."
	--_0c689e
	elseif mapFlagGet(639) and not mapFlagGet(644) then
		dialog"I'd give Lola everything…\nIf only I could move…"
	--_0c68aa
	elseif mapFlagGet(640) and not mapFlagGet(645) then
		dialog"I'd give Lola everything…\nIf only I could move…"
	--_0c68b6
	elseif mapFlagGet(641) and not mapFlagGet(646) then
		dialog"I'd give Lola everything…\nIf only I could move…"
	--_0c68c2
	elseif mapFlagGet(642) and not mapFlagGet(647) then
		dialog"I'd give Lola everything…\nIf only I could move…"
	--_0c68ce
	elseif mapFlagGet(643) and not mapFlagGet(648) then
		dialog"I'd give Lola everything…\nIf only I could move…"
	--_0c68da
	elseif mapFlagGet(638) then	-- letter not available?
		dialog"Another letter has arrived. Could you read it?"
	else
		--_0c68e4
		dialog"I want to get better!\nI want to see Lola…"
	end
end

map.npc[3] = require 'ff6.event.common'!.DogBark2

return map
