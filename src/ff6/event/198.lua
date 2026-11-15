local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map198_ ----------------
-- Jidoor: Exterior

local InitSong = require 'ff6.event.jidoor'!.InitSong

map.start=||do
	if eventFlagGet(438) then return end
	InitSong()
	if not eventFlagGet(164) then return end

	--_0b4456
	createObj(25)
	createObj(24)
	sortObjects()
	objSetVisible(25, true)
	objSetVisible(24, true)

	spcInterrupt(0xff0081)
	changeBackgroundPalette{func=7, color=7, intensity=3}

	--_0b4601
	stopTimer(0)

	eventFlagSet(1158, true)
	if eventFlagGet(595) then
		eventFlagSet(607, false)
	elseif not eventFlagGet(163) or eventFlagGet(415) then
		eventFlagSet(607, true)
	end
end

map.npc[0]=||do
	dialog"This is Jidoor, the western most town on the world map!"
	if eventFlagGet(164) then
		dialog"The world's so different now…"
	end
end

map.npc[1]=||do
	if eventFlagGet(164) then
		dialog"The house to the north belongs to Owzer. He's a collector of fine paintings."
	elseif eventFlagGet(84) then
		dialog"Only way to reach the Empire's by air. Of course you realize you'd need an airship!"
	else
		dialog"This region is very class-conscious.[CLEAR]In the south part of town live the middle classes. The rich folks live to the north."
	end
end

map.npc[2]=||do
	if eventFlagGet(164) then
		dialog"In a world like this you have to keep an open mind."
	else
		dialog"The poor people have all left here for the mountains to the north. There they've built a town."
	end
end

map.npc[3]=||do
	if eventFlagGet(164) then
		dialog"Art that evokes the end of the world is popular now."
		return
	end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(422) then
		dialog"This is the Auction House.\nBunch of rich yokels inside."
	else
		dialog"Maria, the opera singer, is gorgeous!"
	end
end

map.npc[4]=||do
	if eventFlagGet(595) then
		dialog"Yes!\nNow I'll be able to go play at the art-lover's house again!"
	elseif eventFlagGet(607) then
		dialog"A while ago a little girl entered the art-collector's house."
	else
		dialog"I wanna be an opera singer when I grow up![CLEAR]Opera house?\nIt's far to the south."
	end
end

map.npc[5]=||do
	if eventFlagGet(595) then
		dialog"T…that was a spirit!"
	elseif eventFlagGet(607) then
		dialog"The other day I read Owzer's diary. It was just laying there!"
	elseif eventFlagGet(84) then
		dialog"Ain't no easy way to make the Imperial lands…!"
	else
		dialog"A girl wrapped in fire sped off to the north, into the mountains."
	end
end

map.npc[6]=||do
	if eventFlagGet(164) then
		dialog"The people here love the opera!"
	else
		dialog"To the north is the town of Zozo. Watch out for the people there."
	end
end
map.npc[9]=||do
	dialog"Lately I've seen a lot of carrier pigeons flying towards Maranda. Who can be sending all the letters?"
end
map.npc[8]=||do
	dialog"I saw the Emperor recently! [PAUSE]\nA painting of him, that is…\nIt's in Owzer's house."
end

map.npc[7]=||do
	if eventFlagGet(164) then
		dialog"Owzer sought out a highly skilled artist to come and paint for him."
	else
		dialog"Once in a while one of the idiots from Zozo'll wander down here, lookin' for an easy mark. Watch your wallet!"
	end
end

return map
