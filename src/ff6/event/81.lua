return |env|do setfenv(1, env)
---------------- map81_ ----------------
--- South Figaro: Rich Man's House

map81_npc0=||do
	if mapFlagGet(164) then
		_0a79f4()
	elseif mapFlagGet(630) then
		_0a7d75()
	elseif mapFlagGet(261) then
		--_0a79f0
		dialog"Oh, what have I done?!\nI betrayed the town, and I didn't even need the money!"
	else
		dialog"Attack from the east.\nThat way, [PAUSE]……?![CLEAR]Hey! Whaddaya think you're doin'? Barging in here while I'm trying to write a letter! Harumph!"
		dialog"Oh, uh, sorry…\nEven a millionaire can be.\nstartled."
	end
end
map81_npc1=||do
	dialog"Chung chung…\nChung chung…\nMagitek Armor!!!!"
end
map81_npc2=||do
	if mapFlagGet(164) then
		--_0a7a10
		dialog"Jump on the turtle.\nOh, jump on the turtle…[CLEAR]Oops…never mind."
	elseif mapFlagGet(261) then
		--_0a7a0c
		dialog"Wind the clock!\nWind the clock![CLEAR]Uh, that was just a jump-rope rhyme!"
	else
		dialog"My Dad's VERY important! Why, not so long ago he even dined with General Leo… [PAUSE]…[CLEAR]Uh, I, uh, just made that up!"
	end
end
map81_npc3=||do
	dialog"There's always a nasty draft in this room. Where's it coming from?"
end
map81_npc4=||do
	if mapFlagGet(164) then
		--_0a7a32
		dialog"There's nothing left of my home town."
	elseif mapFlagGet(630) then
		_0a7d75()
	elseif mapFlagGet(261) then
		--_0a7a2e
		dialog"The Imperial Troops have turned this house into their headquarters."
	else
		dialog"Has war really begun?\nI'd better return home…"
	end
end

-- also map83_touch3
map81_touch0=map81_touch1:=map81_touch2:=||do
	if not mapFlagGet(26) or mapFlagGet(30) or mapFlagGet(496) then return end
	mapFlagSet(496, true)
	playSong(0)
	playSong{57, volume=8}
end

map81_touch3=||do
	if not mapFlagGet(26) or mapFlagGet(30) or mapFlagGet(437) then return end
	mapFlagSet(437, true)
	spcInterrupt(0x1a4081)
end
map81_touch4=map81_touch5:=map81_touch6:=map81_touch7:=||do
	if not mapFlagGet(26) or mapFlagGet(30) or mapFlagGet(437) then return end
	mapFlagSet(437, true)
	spcInterrupt(0x304081)
end
map81_touch8=map81_touch9:=||do
	if not mapFlagGet(26) or mapFlagGet(30) or mapFlagGet(437) then return end
	mapFlagSet(437, true)
	spcInterrupt(0x604081)
end

map81_npc5=map81_npc6:=||do
	dialog"Thanks to our informer, this town fell instantly!"
end
map81_npc7=||do
	dialog"Rascals!\nKnock it off!"
end

map81_touch10=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x0f, 0x14}, useStartEvent=true}
end
map81_touch11=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x17, 0x11}, useStartEvent=true}
end

map81_start=||do
	if mapFlagGet(438) then return end
	if not mapFlagGet(771) then return end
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

end	-- setfenv
