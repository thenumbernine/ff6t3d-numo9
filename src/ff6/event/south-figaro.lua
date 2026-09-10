return |env|do setfenv(1, env)
-- south figaro common scripts

-- used by map75 & map78
_0a7e50=||do
	if not mapFlagGet(260) then
		--_0a7e5a
		dialog"Scram, you blockhead."
	else
		dialog"I'm not buying anything!"
	end
end

-- used by map75, map78, _0a85fb (76 & 85), _0a7c28
_0a85ba=||do
	clearOverlay()
	setMap{mapIndex=75, zUpper=true, dir=0, pos={0x2f, 0x2b}, noFadeIn=true, useStartEvent=true, async=true}
	objSetSprite(1, 1)
	objSetPal(1, 1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	fadeIn(2)
	sleep(16/4)
	dialog"[LOCKE]: Ouch!!\nI gotta steal me some new clothes, fast!!"
	mapFlagSet(260, false)
	mapFlagSet(259, false)
	mapFlagSet(792, true)
	mapFlagSet(793, true)
	objStatusAnd(1, 0x4008)
	objIncHP(1, math.huge)
end

-- map75, map9 (map9 is the 3-way story split)
_0aebc1=||do
	if mapFlagGet(780) then
		objScript{objIndex=33, cb=|objIndex|do
			repeat
				objMove(objIndex, 2, 6)
				objSetDir(objIndex, 3)
				sleep(6/15)
				objSetDir(objIndex, 1)
				sleep(64/15)
				objMove(objIndex, 0, 6)
				objSetDir(objIndex, 1)
				sleep(6/15)
				objSetDir(objIndex, 3)
				sleep(64/15)
			until false
		end}
		objScript{objIndex=36, cb=|objIndex|do
			repeat
				sleep(32/15)
				repeat
					objAction(objIndex, 27, false)
					sleep(3/15)
					objAction(objIndex, 28, false)
					sleep(3/15)
				until math.random() < .5
				objMove(objIndex, 0, 1)
				repeat
					objSetDir(objIndex, 1)
					sleep(3/15)
					objAction(objIndex, 34, true)
					sleep(3/15)
				until math.random() < .5
				sleep(16/15)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 0)
			until false
		end}
	end
	if mapFlagGet(257) then
		objScript{objIndex=25, cb=|objIndex|do
			objSetPos(objIndex, 21, 44)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 6)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 5)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 5)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 4)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 1)
			objSetVisible(objIndex, false)
		end}
		mapFlagSet(257, false)
	end
	if not mapFlagGet(258) then return end
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 38, 44)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	mapFlagSet(258, false)
end

-- used by map77 & map85
_0a7f0d=||do
	dialog"Uh huh!"
end

-- used by map78 & map81
_0a7d75=||do
	dialog"I'm so relieved the Empire's finally outta here!"
end

-- map81 & map86
_0a79f4=||do
	dialog"Just when we thought the Empire was gone…heeeeeres Kefka!"
end

end	-- setfenv
