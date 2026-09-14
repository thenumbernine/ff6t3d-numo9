return |env|do setfenv(1, env)
---------------- map10_ ----------------
-- Blackjack: Exterior (Cutscenes)

map10_start=||do
	if not mapFlagGet(166) then return end
	objSetVisible(49, false)
end

map10_touch0=map10_touch1:=map10_touch2:=||do
	if not mapFlagGet(496) then return end
	objSetSolid(49, true)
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
	mapFlagSet(460, false)
	_0acfbd()
	eventBattle{eventBattleOptionsIndex=89, background=7}
	PostBattle()
	return _0a5a42()	-- floating-continent
end

end	-- setfenv
