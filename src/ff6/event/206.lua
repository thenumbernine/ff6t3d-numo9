local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map206_ ----------------
-- Jidoor: Inn

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local Return = commonEvents!.Return

local jidoorEvents = require 'ff6.event.jidoor'
local _0b4928 = jidoorEvents!._0b4928

map.start = jidoorEvents!.InitSongIfNeeded

map.npc[0]=||do
	dialog"250 GP per night.\nLights out?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			takeGP(250)
			if eventFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 1, 4)
				objMove(objIndex, 0, 2)
			end}
			setMapLayer{layer=1, x=18, y=51, w=1, h=2, data={6, 22}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 6)
				objMove(objIndex, 3, 5)
				objMove(objIndex, 0, 4)
			end}
			InnNormal()
			setMap{mapIndex=206, zUpper=true, dir=2, pos={0x0d, 0x2b}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 15, 41)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
		end,
		assert(Return)
	)
end

map.npc[1]=||do
	if not eventFlagGet(84) then
		dialog"Bunch o' liars up in Zozo!\nNever can trust 'em."
	elseif eventFlagGet(164) then
		dialog"You're gonna love this![CLEAR]Doom Gaze can't restore his HP after battle!\nJust keep fighting him, and in time you'll defeat him!"
	else
		dialog"The gambler likes flashy shows. He's always at the opera. I think he likes the beautiful divas…"
	end
end

return map
