local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- phantom train common

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local Return = commonEvents!.Return
local CountParty = commonEvents!.CountParty

-- called by (phantom forest) map145 & (cyan's dream) map322
M._0b8cb0=||do
	setMapLayer{layer=1, x=25, y=9, w=4, h=3, data={133, 139, 132, 139, 30, 1, 30, 1, 30, 30, 30, 30}}
	setMapLayer{layer=2, x=25, y=7, w=3, h=5, data={101, 144, 100, 117, 144, 116, 92, 92, 93, 43, 43, 44, 1, 1, 1}}
	refreshMapLayerChanges()
end

-- called by phantom train "look out" & by map145_npc0 "e.s.c.a.p.e..."
-- wait does this interpolate the view from last to first members of the party?
-- but aren't they already collapsed?
-- and even if they aren't ... shouldn't these be executed blocking so they don't step on one another?
-- ... or ... should they be even without block=true set?
M._0b69d8=||do
	objScript{objIndex=52, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
end

-- map145, map149, map151
--_0baced
M.LookOut=||do
	dialog"Look out!"
	M._0b69d8()
	eventBattle{eventBattleOptionsIndex=47, background=63}
	PostBattle()
	updateParty()
	fadeIn()
end

-- Me consoldating several functions
M.InviteGhost=|objIndex|do
	dialog"[SABIN]: What is it?\n[CYAN]: Seems to want to come with us.[CLEAR]Bring it along?\n[PROMPT](Sure)\n[PROMPT](No way)"
	return callForDialogResult(
		||do
			-- count party, if count == 4 then complain
			CountParty()
			if eventFlagGet(419) then
				--_0baad9
				dialog"[SABIN]: But…\nThe greater our number,\nthe slower we can move.\n[PAUSE]Forget it!"
				return
			end

			setCharSwitchFlags(0xde)
			if eventFlagGet(423) then
				charResetStats(8, 17)
				createObj(8)
				charSetParty(8, 1)
				objSetSprite(8, 20)
				objSetPal(8, 0)
				charSetName(8, 17)
				objStatusAnd(8, 0x4008)
				objIncHP(8, math.huge)
				objIncMP(8, math.huge)
				objSetVisible(objIndex, false)
			else
				charResetStats(7, 16)
				createObj(7)
				charSetParty(7, 1)
				objSetSprite(7, 20)
				objSetPal(7, 0)
				charSetName(7, 16)
				objStatusAnd(7, 0x4008)
				objIncHP(7, math.huge)
				objIncMP(7, math.huge)
				objSetVisible(objIndex, false)
			end
		end,
		assert(Return)
	)
end

return M
