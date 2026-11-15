local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map75_ ----------------
-- South Figaro: Exterior (WoB)

local southFigaroEvents = require 'ff6.event.south-figaro'
local SouthFigaroSoldierTalk = southFigaroEvents!.SouthFigaroSoldierTalk
local LockeGottaStealClothes = southFigaroEvents!.LockeGottaStealClothes

-- only used by map75
local _0a7eb9=||do
	dialog"Scram, you blockhead."
	eventBattle{eventBattleOptionsIndex=9, background=19}
end

-- only used by map75
local _0a7ec0=||do
	if not battleFlagGet(77) then
		objSetSprite(1, 14)
		objSetPal(1, 0)
		eventFlagSet(259, true)
		eventFlagSet(260, false)
	end
	fadeIn()
end

-- only used by map75
local _0a85af=||do
	dialog"Halt!"
end

-- only used by map75
local _0a85b3=||do
	dialog"Halt!"
	eventBattle{eventBattleOptionsIndex=11, background=19}
end


map.npc[0]=||do
	dialog"Welcome to South Figaro!"
end
map.npc[1]=||do
	dialog"You'll find lots of excellent weapons, armor and relics in our shops."
end
map.npc[2]=||do
	dialog"Did you hear?\nFigaro Castle sank into the sand![CLEAR]You couldn't find it even if you knew where to look!"
end
map.npc[3]=||do
	dialog"Mt. Kolts is to the east."
end
map.npc[4]=||do
	dialog"Beyond Mt. Kolts you'll find the Sabil mountain range."
end
map.npc[6]=||do
	dialog"This town'll go down fighting! Even with their Magitek Armor, we'll make it tough on 'em!"
end
map.npc[7]=||do
	if eventFlagGet(630) then
		--_0a77cf
		dialog"There's nothing like being free!"
	else
		dialog"I can't believe it!\nThe Empire'll smash us!"
	end
end
map.npc[8]=||do
	dialog"The house in the northern part of town belongs to our wealthiest citizen."
end

-- also map83_touch4
map.touch[0]=||do
	if not eventFlagGet(26) or eventFlagGet(30) or eventFlagGet(496) then return end
	eventFlagSet(496, true)
	playSong(29)
end

map.npc[17]=map.npc[18]:=||do
	if eventFlagGet(72) then return map.npc[12]() end
	if not eventFlagGet(259) then return SouthFigaroSoldierTalk() end
	dialog"Back to your post."
end
map.npc[16]=||do
	if not eventFlagGet(259) then return SouthFigaroSoldierTalk() end
	dialog"A detached force is making its way toward Narshe.\nWe'll link up with them soon."
end
map.npc[20]=||do
	if not eventFlagGet(259) then return SouthFigaroSoldierTalk() end
	dialog"That clown, Kefka, is on the verge of invading Narshe."
end
map.npc[19]=||do
	if eventFlagGet(497) then return end
	if not eventFlagGet(259) then return SouthFigaroSoldierTalk() end
	dialog"Time's up?\nGood! I'll take a break!"
	eventFlagSet(497, true)
	objScript{objIndex=35, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(795, false)
end

map.npc[21]=||do
	if not eventFlagGet(259) then
		--_0a7e85
		_0a7eb9()
		if battleFlagGet(64) then
			--_0a7e93
			objSetVisible(37, false)
			_0a7ec0()
		else
			LockeGottaStealClothes()
		end
	else
		dialog"Back to your post."
	end
end

map.npc[22]=||do
	if eventFlagGet(259) then
		dialog"Back to your post."
		return
	end
	--_0a7ea4
	_0a7eb9()
	if battleFlagGet(64) then
		--_0a7eb2
		objSetVisible(38, false)
		_0a7ec0()
	else
		LockeGottaStealClothes()
	end
end

map.npc[10]=||do
	if eventFlagGet(259) then
		return _0a85af()
	end
	_0a85b3()
	if battleFlagGet(64) then
		--_0a8563
		if battleFlagGet(68) then
			--_0a856a
			objSetVisible(26, false)
			sortObjects()
			fadeIn()
		else
			fadeIn()
		end
	else
		LockeGottaStealClothes()
	end
end
map.npc[11]=||do
	if eventFlagGet(259) then
		return _0a85af()
	end
	_0a85b3()
	if battleFlagGet(64) then
		--_0a8583
		if battleFlagGet(68) then
			--_0a858a
			objSetVisible(27, false)
			sortObjects()
			fadeIn()
		else
			fadeIn()
		end
	else
		LockeGottaStealClothes()
	end
end
map.npc[13]=||do
	if eventFlagGet(259) then
		return _0a85af()
	end
	_0a85b3()
	if battleFlagGet(64) then
		--_0a85a3
		if battleFlagGet(68) then
			--_0a85aa
			objSetVisible(29, false)
			sortObjects()
			fadeIn()
		else
			fadeIn()
		end
	else
		LockeGottaStealClothes()
	end
end

map.npc[12]=map.npc[14]:=map.npc[23]:=||do
	dialog"The Empire has taken possession here."
end

local Start3StoryLocke = require 'ff6.event.story-3-fork'!.Start3StoryLocke

map.start=||do
	if eventFlagGet(438) then return end
	if not eventFlagGet(10) then
		createObj(21)
		objSetVisible(21, true)
		sortObjects()
		objScript{objIndex=21, cb=|objIndex|do
			objMove(objIndex, 2, 4)
			objMove(objIndex, 1, 7)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 6)
			objMove(objIndex, 2, 5)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 0, 1)
			objSetVisible(objIndex, false)
		end}
		eventFlagSet(10, true)
	end
	Start3StoryLocke()
end

return map
