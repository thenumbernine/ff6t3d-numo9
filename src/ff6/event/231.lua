return |env|do setfenv(1, env)
---------------- map231_ ----------------
-- Opera House: Theater (WoR)

map231_npc24 = assert(map219_npc8)
map231_npc23 = assert(_0aae11)

-- also map233_npc7, map234_npc7
map231_npc7=||do
	dialog"[EDGAR]: Go right ahead."
end

-- also map233_npc8, map234_npc8
map231_npc8=||do
	dialog"[SABIN]: Uh?\nWhy's everyone singing?"
end

-- also map233_npc9, map234_npc9
map231_npc9=||do
	dialog"[CYAN]: Going somewhere?\nI'm going to relax!"
end

-- also map233_npc10, map234_npc10
map231_npc10=||do
	dialog"[GAU]: Pretty song!"
end

-- also map233_start
map231_start=||do
	spcInterrupt(0xff1081)
	_0ad0c2()
	_0ad2ec()
	if mapFlagGet(272) then
		if mapFlagGet(612) then
			objSetVisible(4, true)
			objScript{objIndex=4, cb=|objIndex|do
				objSetPos(objIndex, 17, 46)
				objSetDir(objIndex, 0)
			end}
		end
		if mapFlagGet(613) then
			objSetVisible(5, true)
			objScript{objIndex=5, cb=|objIndex|do
				objSetPos(objIndex, 18, 46)
				objSetDir(objIndex, 0)
			end}
		end
		if mapFlagGet(610) then
			objSetVisible(2, true)
			objScript{objIndex=2, cb=|objIndex|do
				objSetPos(objIndex, 19, 46)
				objSetDir(objIndex, 0)
			end}
		end
		if mapFlagGet(619) then
			objSetVisible(11, true)
			objScript{objIndex=11, cb=|objIndex|do
				objSetPos(objIndex, 20, 46)
				objSetDir(objIndex, 0)
			end}
		end
	end
	if mapFlagGet(438) then return end
	if mapFlagGet(839) then
		_0af0fa()
		_0af11f()
	end
	if mapFlagGet(272) then return end
	objSetSolid(16, false)
	objSetSolid(17, false)
	local _0af07f=|objIndex|do
		while true do
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			sleep(8/15)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 1)
			sleep(6/15)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(6/15)
			sleep(8/15)
		end
	end
	objScript{objIndex=16, cb=_0af07f}
	objScript{objIndex=27, cb=_0af07f}
	objScript{objIndex=29, cb=_0af07f}
	local _0af0b5=|objIndex|do
		while true do
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			sleep(8/15)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(6/15)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 1)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 3)
			sleep(6/15)
			sleep(8/15)
		end
	end
	objScript{objIndex=17, cb=_0af0b5}
	objScript{objIndex=28, cb=_0af0b5}
	objScript{objIndex=30, cb=_0af0b5}
	if not mapFlagGet(838) then return end
	objScript{objIndex=31, cb=_0af07f}
	objScript{objIndex=32, cb=_0af0b5}
end

end	-- setfenv
