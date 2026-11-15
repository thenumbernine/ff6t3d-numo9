local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map10_ ----------------
-- Blackjack: Exterior (Cutscenes)

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local _0acfbd = commonEvents!._0acfbd

local _0a5a42 = require 'ff6.event.floating-continent'!._0a5a42

map.start=||do
	if not eventFlagGet(166) then return end
	objSetVisible(49, false)
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if not eventFlagGet(496) then return end
	objSetSolid(49, true)
	-- 477: Ultros
	eventBattle{eventBattleOptionsIndex=107, background=48}
	PostBattle()
	fadeIn()
	clearOverlay()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		changeLayerPriority(0)
	end}
	eventFlagSet(460, false)
	_0acfbd()
	-- 459: Air Force, Laser Gun, MissileBay
	eventBattle{eventBattleOptionsIndex=89, background=7}
	PostBattle()
	return _0a5a42()	-- floating-continent
end

return map
