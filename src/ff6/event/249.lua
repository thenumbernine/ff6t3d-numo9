return |env|do setfenv(1, env)
---------------- map249_ ----------------
-- Vector: Tiny House

map249_touch0=||do
	if mapFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x11, 0x38}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x11, 0x38}, useStartEvent=true}
	end
end

map249_npc0=||do
	if mapFlagGet(310) then
		--_0c93c0
		dialog"Young people…\nHang in there!"
		flashScreenColor(128)
		playSound(233)
		RestoreParty()
		sleep(1/2)
		disableFixedColorMath()
		return
	end
	dialog"Pledge your allegiance to the Empire?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			dialog"Fine."
		end,
		||do
			dialog"What!!"
			createObj(17)
			createObj(18)
			objSetVisible(17, true)
			objSetVisible(18, true)
			sortObjects()
			objScript{objIndex=49, cb=|objIndex|do
				objAction(objIndex, 31, false)
			end}
			objScript{objIndex=17, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 1)
			end}
			sleep(3/4)
			eventBattle{eventBattleOptionsIndex=1, background=63}
			PostBattle()
			objSetVisible(17, false)
			objSetVisible(18, false)
			sortObjects()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			fadeIn()
			waitForFade()
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(1/15)
				objSetDir(objIndex, 0)
			end}
			sleep(1/2)
			dialog"Right…\nI'm sure you can do it!"
			mapFlagSet(310, true)
		end
	)
end

end	-- setfenv
