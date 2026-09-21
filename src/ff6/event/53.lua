return |env|do setfenv(1, env)
---------------- map53_ ----------------
-- Cave to South Figaro: Siegfried's Tunnel

map53_touch0=||do
	if not mapFlagGet(921) then return end
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 45, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 1)
		objSetVisible(objIndex, false)
	end}
	sleep(8/4)
	dialog("\n    On the hum, let's go!!!! [KEYPRESS 4][KEYPRESS][END]", {async=true,hideBG=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	mapFlagSet(921, false)
end

map53_start=||do
	if not mapFlagGet(198) then return end
	setMapLayer{layer=1, x=21, y=56, w=1, h=1, data={17}, refresh=true}
end

end	-- setfenv
