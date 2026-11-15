local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map78_ ----------------
--- South Figaro: Cafe

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceRightAtNPC = commonEvents!.MoveToFaceRightAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local southFigaroEvents = require 'ff6.event.south-figaro'
local SouthFigaroSoldierTalk = southFigaroEvents!.SouthFigaroSoldierTalk
local LockeGottaStealClothes = southFigaroEvents!.LockeGottaStealClothes
local ImSoRelieved = southFigaroEvents!.ImSoRelieved

map.npc[0]=||do
	dialog"…."
	if eventFlagGet(11) then return end
	SetPartyForCharFlag()
	partySetChars(4, 1, 0, 255)
	objSetSolid(1, false)
	objSetSolid(4, false)
	objSetSolid(0, false)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(4/15)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: At the very least you could give me a response…"
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	dialog"[EDGAR]: Stand back!\nHe seems vaguely familiar…\nWait a minute.!"
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 3)
	end}
	sleep(1)
	objSetVisible(4, false)
	objSetVisible(1, false)
	objSetVisible(0, false)
	objSetVisible(20, false)
	sortObjects()
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		changeSpritePalette{func=4, color=7, intensity=3, 0, 63}
	end
	sleep(1/2)
	dialog("He owes allegiance to no one, \nand will do anything for money.\nHe comes and goes like the wind…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	charResetStats(3, 3)
	charSetName(3, 3)
	objSetSprite(3, 3)
	objSetPal(3, 4)
	charNameChange(3)
	eventFlagSet(11, true)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	changeSpritePalette{func=5, color=7, intensity=0, 0, 63}
	fadeIn()
	sleep(1)
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3}
		changeSpritePalette{func=6, color=7, intensity=3}
	end
	objSetVisible(4, true)
	objSetVisible(1, true)
	objSetVisible(0, true)
	objSetVisible(20, true)
	sortObjects()
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[EDGAR]: That's [SHADOW]…!\nHe'd slit his mama's throat for a nickel!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: Better steer clear of him, I guess."
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	sleep(3/4)
	objWaitFor(48)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objSetSolid(1, true)
	objSetSolid(4, true)
	objSetSolid(0, true)
	setScreenLocked(false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
end
map.npc[1]=||do
	if not eventFlagGet(11) then return end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("[SHADOW]: Leave us.\nThe dog eats strangers…", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
end
map.npc[7]=||do
	if not eventFlagGet(164) then return end
	dialog"That sweet little girl stopped coming around right after the world ended…"
end
map.npc[2]=||do
	if not eventFlagGet(773) then
		--_0a7d27
		dialog"That guy at the counter…HEY! Where'd he go?"
	else
		dialog"The guy at the counter…\nHe's kinda creepy…"
	end
end
map.npc[3]=||do
	if eventFlagGet(164) then
		--_0a7d45
		dialog"Figaro Castle disappeared the day the world became…\nunzipped…"
	elseif eventFlagGet(630) then
		--_0a7d49
		dialog"There's nothing like being free!"
	elseif eventFlagGet(16) then
		--_0a7d41
		dialog"I'm so sorry to hear about Duncan."
	else
		dialog"Duncan's students have no peers!"
	end
end
map.npc[4]=||do
	if eventFlagGet(164) then
		--_0a7d5d
		dialog"Figaro Castle had an accident under the desert.\nDon't know what happened to its people…"
	elseif eventFlagGet(630) then
		--_0a7d61
		dialog"You say peace is really here to stay?"
	else
		dialog"Duncan made his son, Vargas, practice a strict martial arts lifestyle. Vargas resented it."
	end
end
map.npc[5]=||do
	if eventFlagGet(164) then
		--_0a7d79
		dialog"Now all these thieves are demanding all our time.\nPhew…I'm exhausted."
	elseif eventFlagGet(630) then
		ImSoRelieved()
	else
		dialog"The Empire's been invading one town after the next.\nWe're not safe here!"
	end
end
map.npc[6]=||do
	if eventFlagGet(261) then
		--_0a7db8
		MoveToFaceRightAtNPC()
		dialog"Hey you!\nCome to steal my cider?"
		dialog"You thief!"
		eventBattle{eventBattleOptionsIndex=10, background=43}
		if battleFlagGet(64) then
			--_0a7dcf
			if not battleFlagGet(76) then
				objSetSprite(1, 19)
				objSetPal(1, 1)
				eventFlagSet(259, false)
				eventFlagSet(260, true)
			end
			--_0a7dde
			objSetVisible(22, false)
			fadeIn()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 3)
				objSetDir(objIndex, 0)
				sleep(2/15)
				objAction(objIndex, 27, false)
				sleep(2/15)
				objAction(objIndex, 28, false)
				sleep(2/15)
				objAction(objIndex, 27, false)
				sleep(2/15)
				objAction(objIndex, 28, false)
			end}
			setMapLayer{layer=2, x=71, y=36, w=1, h=2, data={186, 247}, refresh=true}
			sleep(3/4)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			dialog"Took the old man's cider!"
			eventFlagSet(775, false)
			eventFlagSet(464, true)
			return
		end
		return LockeGottaStealClothes()
	end
	if eventFlagGet(496) then return end
	dialog"Outta the way!\nI gotta get this cider over to the old man!\nThat's my job![CLEAR]Now scram!"
	if eventFlagGet(433) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
		objAction(objIndex, 28, false)
	end}
	sleep(1/2)
	setMapLayer{layer=2, x=71, y=36, w=1, h=2, data={186, 247}, refresh=true}
	eventFlagSet(496, true)
	sleep(1)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(257, true)
	eventFlagSet(775, false)
	eventFlagSet(778, true)
end

map.npc[8]=||do
	dialog"Are kids allowed in here?\n[PAUSE]……What do you think?[CLEAR]Oh, all right…"
end

map.npc[9]=||do
	if not eventFlagGet(259) then return SouthFigaroSoldierTalk() end
	dialog"I heard they grabbed a famous general who turned traitor![CLEAR]She's locked up somewhere in this town."
end
map.npc[10]=||do
	if not eventFlagGet(259) then return SouthFigaroSoldierTalk() end
	dialog"Never a dull moment…\nTime to guard the passage under the big mansion…[CLEAR]Oh, well.\nLife is tough…"
end
map.npc[11]=||do
	if not eventFlagGet(259) then return SouthFigaroSoldierTalk() end
	dialog"I heard there are 2 secret tunnels under the rich man's house.[CLEAR]One leads out of town, the other to one of these houses…"
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x16, 0x2c}, useStartEvent=true}
end

map.npc[12]=||do
	dialog"Some guy came through here a little while ago looking for some secret treasure."
end
map.npc[13]=||do
	dialog"We're storming Figaro Castle! That treasure's rightfully ours!"
end

map.start=||do
	if eventFlagGet(460) then goto _0aec4f end
	if not eventFlagGet(773) then goto _0aec4d end
	playSong(7)
	if not eventFlagGet(295) then goto _0aec4f end
::_0aec4d::
	playSong(42)
::_0aec4f::
	if eventFlagGet(438) then return end
	if not eventFlagGet(771) then return end
	if eventFlagGet(164) then return end
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			sleep(255/15)
			objSetPos(objIndex, 26, 53)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 1)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 1, 4)
			changeLayerPriority(2)
			objSetDir(objIndex, 0)
			sleep(8/15)
			objMove(objIndex, 0, 1)
			repeat
				repeat
					objSetDir(objIndex, 3)
					sleep(48/15)
					objSetDir(objIndex, 2)
					sleep(8/15)
				until math.random() < .5
				objSetDir(objIndex, 0)
				sleep(10/15)
			until math.random() < .5
			sleep(192/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
			changeLayerPriority(0)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 3)
			objSetPos(objIndex, 81, 17)
			repeat
				sleep(255/15)
			until math.random() < .5
			objSetSpeed(objIndex, 2)
		until false
	end}
end

return map
