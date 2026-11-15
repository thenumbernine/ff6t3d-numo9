local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map189_ ----------------
-- Kohlingen: Exterior (WoR)

local PlaySongKidsRunThroughTheCity = require 'ff6.event.kohlingen'!.PlaySongKidsRunThroughTheCity

-- ultros letter in Kohlingen WoR?
map.npc[7] = require 'ff6.event.237'.npc![7]

map.npc[8] = require 'ff6.event.7'.npc![21]

map.start=||do
	if eventFlagGet(496) then
		playSong(13)
	elseif eventFlagGet(215) then
		PlaySongKidsRunThroughTheCity()
	else
		playSong(52)
	end
end

-- also map180_npc8, map181_npc2
map.npc[0]=||do
	dialog"Those beautiful days will never return…"
	sleep(1/2)
	pixelateScreen(4)
	fadeOut(4)
	waitForFade()
	eventFlagSet(1664, true)
	setMap{mapIndex=188, dir=0, pos={0x16, 0x16}, noFadeIn=true, useStartEvent=true, async=true}
	playSong(0)
	objSetVisible(49, false)
	objSetSolid(30, false)
	objSetSolid(31, false)
	objSetSolid(32, false)
	objSetSolid(33, false)
	objSetSolid(34, false)
	objSetSolid(35, false)
	objSetSolid(36, false)
	fadeIn(4)
	waitForFade()
	sleep(6/4)
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end}
	objScript{objIndex=32, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objSetSpeed(objIndex, 1)
		repeat
			objMoveDiag(objIndex, 11)
			objSetSpeed(objIndex, 2)
		until false
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objSetSpeed(objIndex, 1)
		repeat
			objMoveDiag(objIndex, 11)
			objSetSpeed(objIndex, 2)
		until false
	end}
	objScript{objIndex=36, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objSetSpeed(objIndex, 1)
		repeat
			objMoveDiag(objIndex, 11)
			objSetSpeed(objIndex, 2)
		until false
	end}
	sleep(1/2)
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(1)
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(1/2)
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(6/4)
	fadeOut(4)
	waitForFade()
	eventFlagSet(1664, false)
	sleep(2)
	setMap{mapIndex=189, dir=0, pos={0x16, 0x16}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, true)
	pixelateScreen(8)
	fadeIn(4)
	waitForFade()
	setUserControl(true)
end

map.npc[1]=||do
	if eventFlagGet(202) then
		dialog"But I refuse to give up![CLEAR]I'm going back to Narshe.\nThere's that frozen Esper…\nWith you guys along, we'll be able to wake that thing up!"
	else
		dialog"Narshe is filled with monsters. I don't have any place to go home to…"
	end
end
map.npc[2]=||do
	dialog"We planted some seeds, but nothing's growing…"
end
map.npc[3]=||do
	dialog"It's as if the plants have lost their will to live…"
end

map.npc[4]=||do
	if eventFlagGet(163) then
		dialog"Unless life begins to flourish again, it doesn't matter how beautifully we restore our village."
	else
		dialog"There's a real mean guy fighting at the colosseum. Seems he's looking for a weapon called the “Striker”…"
	end
end
map.npc[5]=||do
	dialog"A handsome man with a quaint way of talking visited our village recently. He kept saying, “Thou” to everyone!"
end
map.npc[6]=||do
	dialog"There're still some people with vision, even in this world.\nLike my brother up north."
end
map.touch[0]=||do
	dialog"Don't step there!\nGive the seedlings a chance!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

return map
