local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map188_ ----------------
-- Kohlingen: Exterior (WoB)

map.start=||do
	if eventFlagGet(438) then return end
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 4)
			sleep(4/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 1)
		until false
	end}
end

-- hmmmm....
--local _0c6a2d=||do end
map.npc[0]=||do
	dialog"Oh…! [PAUSE] It came to my house!\nA monster of light…\nLooked somehow human!"
	--_0c6a2d()
end

map.npc[1]=||do
	dialog"Everyone was scared when the glowing creature stopped here.\nIt left to the south, toward Jidoor."
end

map.npc[2]=||do
	dialog"That shining creature!\nSo frightening to us all!\nBut I found it… [PAUSE]beautiful!"
end

map.npc[3]=||do
	dialog"My dream is to see an opera at the opera house south of Jidoor. I'd wear a sequined dress…\nAnd bring a handsome escort…!"
end

map.npc[4]=||do
	setCharSwitchFlags(0xde)
	if eventFlagGet(417) then
		dialog"Hey, 'zat you, [LOCKE]?\nHave you stopped to see Rachel?"
	else
		dialog"You a friend of [LOCKE]'s?\nHe always stops by Rachel's house when he comes here!"
	end
end

map.npc[5]=||do
	dialog"Best stay away from the house on the eastern edge of town.\nThe old coot there spends his days mixing curious herbs.[CLEAR]I heard he keeps ghosts under his house!"
end

map.npc[6]=||do
	dialog"My brother's a bit…touched.\nLives alone to the north, and dreams of building a colosseum!"
end
map.npc[12]=||do
	dialog"Was it really a ghost?\nIt stopped right in front of me. I could see it had gentle eyes…"
end

map.npc[13]=||do
	if eventFlagGet(77) then	-- Kohlingen_RachelFlashbackDone
		dialog"Rachel's… [PAUSE]\n…memory returned just before she passed away.[CLEAR]She said, “If a man named [LOCKE] returns, please tell him I love him…”"
	else
		dialog"A girl named Rachel used to live in that house.\nNow it's deserted."
	end
end

return map
