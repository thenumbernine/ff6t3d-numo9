local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map81_ ----------------
--- South Figaro: Rich Man's House

local southFigaroEvents = require 'ff6.event.south-figaro'
local ImSoRelieved = southFigaroEvents!.ImSoRelieved
local HeeeeeresKefka = southFigaroEvents!.HeeeeeresKefka

map.npc[0]=||do
	if eventFlagGet(164) then
		HeeeeeresKefka()
	elseif eventFlagGet(630) then
		ImSoRelieved()
	elseif eventFlagGet(261) then
		--_0a79f0
		dialog"Oh, what have I done?!\nI betrayed the town, and I didn't even need the money!"
	else
		dialog"Attack from the east.\nThat way, [PAUSE]……?![CLEAR]Hey! Whaddaya think you're doin'? Barging in here while I'm trying to write a letter! Harumph!"
		dialog"Oh, uh, sorry…\nEven a millionaire can be.\nstartled."
	end
end

map.npc[1]=||do
	dialog"Chung chung…\nChung chung…\nMagitek Armor!!!!"
end

map.npc[2]=||do
	if eventFlagGet(164) then
		--_0a7a10
		dialog"Jump on the turtle.\nOh, jump on the turtle…[CLEAR]Oops…never mind."
	elseif eventFlagGet(261) then
		--_0a7a0c
		dialog"Wind the clock!\nWind the clock![CLEAR]Uh, that was just a jump-rope rhyme!"
	else
		dialog"My Dad's VERY important! Why, not so long ago he even dined with General Leo… [PAUSE]…[CLEAR]Uh, I, uh, just made that up!"
	end
end

map.npc[3]=||do
	dialog"There's always a nasty draft in this room. Where's it coming from?"
end

map.npc[4]=||do
	if eventFlagGet(164) then
		--_0a7a32
		dialog"There's nothing left of my home town."
	elseif eventFlagGet(630) then
		ImSoRelieved()
	elseif eventFlagGet(261) then
		--_0a7a2e
		dialog"The Imperial Troops have turned this house into their headquarters."
	else
		dialog"Has war really begun?\nI'd better return home…"
	end
end

-- also map83_touch3
map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if not eventFlagGet(26) or eventFlagGet(30) or eventFlagGet(496) then return end
	eventFlagSet(496, true)
	playSong(0)
	playSong(57, 8)
end

map.touch[3]=||do
	if not eventFlagGet(26) or eventFlagGet(30) or eventFlagGet(437) then return end
	eventFlagSet(437, true)
	spcInterrupt(0x1a4081)
end
map.touch[4]=map.touch[5]:=map.touch[6]:=map.touch[7]:=||do
	if not eventFlagGet(26) or eventFlagGet(30) or eventFlagGet(437) then return end
	eventFlagSet(437, true)
	spcInterrupt(0x304081)
end
map.touch[8]=map.touch[9]:=||do
	if not eventFlagGet(26) or eventFlagGet(30) or eventFlagGet(437) then return end
	eventFlagSet(437, true)
	spcInterrupt(0x604081)
end

map.npc[5]=map.npc[6]:=||do
	dialog"Thanks to our informer, this town fell instantly!"
end
map.npc[7]=||do
	dialog"Rascals!\nKnock it off!"
end

map.touch[10]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x0f, 0x14}, useStartEvent=true}
end
map.touch[11]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x17, 0x11}, useStartEvent=true}
end

map.start=||do
	if eventFlagGet(438) then return end
	if not eventFlagGet(771) then return end
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			sleep(6/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 3)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objMove(objIndex, 1, 7)
			objMove(objIndex, 0, 2)
			sleep(4/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 2)
			objSetDir(objIndex, 3)
		until false
	end}
end

return map
