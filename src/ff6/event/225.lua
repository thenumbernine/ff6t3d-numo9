local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map225_ ----------------
-- Zozo: Interior

-- only called by map225
local _0ad09d=||do
	setMapLayer{layer=1, x=101, y=45, w=2, h=12, data={69, 67, 69, 67, 69, 67, 75, 73, 222, 221, 238, 237, 254, 253, 107, 105, 224, 225, 224, 225, 224, 179, 224, 195}, refresh=true}
	setMapLayer{layer=2, x=101, y=47, w=2, h=1, data={0, 0}, refresh=true}
end

-- only map225
local _0a9725=||do
	shakeScreen(245)
	sleep(1/2)
	playSound(187)

	--_0ad067
	setMapLayer{layer=1, x=101, y=51, w=2, h=6, data={75, 73, 222, 221, 238, 237, 254, 253, 107, 105, 224, 195}, refresh=true}

	sleep(1/4)
	playSound(187)

	--_0ad079
	setMapLayer{layer=1, x=101, y=50, w=2, h=6, data={75, 73, 222, 221, 238, 237, 254, 253, 107, 105, 224, 179}, refresh=true}

	sleep(1/4)
	playSound(187)

	--_0ad08b
	setMapLayer{layer=1, x=101, y=49, w=2, h=6, data={75, 73, 222, 221, 238, 237, 254, 253, 107, 105, 224, 225}, refresh=true}

	sleep(1/4)
	playSound(187)
	_0ad09d()
	sleep(1/4)
	shakeScreen(248)
	eventFlagSet(496, true)
end

map.touch[0]=||do
	if not eventFlagGet(436) or not eventFlagGet(432) then return end
	dialog"Hand's pointin' at the two."
end
map.npc[11]=||do
	dialog"That clock has no minute hand. It's never pointing to the right time anyway!"
end
map.npc[10]=||do
	dialog"Clock's second hand's pointin' at 30."
end
map.npc[9]=||do
	dialog"The second hand of my watch is pointing at four."
end
map.npc[0]=||do
	if eventFlagGet(164) then
		dialog"It's safe here!"
	else
		dialog"Girl?\nHaven't seen any girls here. Might wanna check the top of this building."
	end
end
map.npc[1]=||do
	dialog"Phew…!\nHow long we gonna have ta do this!?"
end
map.npc[2]=||do
	dialog"Time?\nIt's 4:00."
end
map.npc[3]=||do
	dialog"You can trust me!\nIt's 8:00."
end
map.npc[4]=||do
	dialog"10:00!\nTime to go home!"
end
map.npc[5]=||do
	dialog"It's already 12:00."
end
map.npc[6]=||do
	dialog"It's now 2:00."
end
map.npc[7]=||do
	dialog"Great people, here!"
end
map.npc[8]=||do
	dialog"Get in line!"
end

-- only map.touch[1]
local _0a9716=||do
	dialog"\n    Didn't reset clock…"
end
-- only map.touch[1]
local _0a96fa=||do
	dialog"Clock's hands have stopped.\nPlease reset the second.[CLEAR][PROMPT] (0:00:10)   [PROMPT] (0:00:20)\n[PROMPT] (0:00:30)   [PROMPT] (0:00:40)\n[PROMPT] (0:00:50)"
	return callForDialogResult(
		assert(_0a9716),
		assert(_0a9716),
		assert(_0a9716),
		assert(_0a9716),
		||do
			if eventFlagGet(497) and eventFlagGet(498) then
				_0a9725()
			else
				_0a9716()
			end
		end
	)
end
-- only map.touch[1]
local _0a96e4=||do
	dialog"Clock's hands have stopped.\nPlease reset the minute.[CLEAR][PROMPT] (0:10)   [PROMPT] (0:20)\n[PROMPT] (0:30)   [PROMPT] (0:40)\n[PROMPT] (0:50)"
	return callForDialogResult(
		||do
			eventFlagSet(498, true)
			_0a96fa()
		end,
		assert(_0a96fa),
		assert(_0a96fa),
		assert(_0a96fa),
		assert(_0a96fa)
	)
end
map.touch[1]=||do
	eventFlagSet(497, false)
	eventFlagSet(498, false)
	if not eventFlagGet(436) or not eventFlagGet(432) or eventFlagGet(496) then return end
	dialog"Clock's hands have stopped.\nPlease reset the hour.[CLEAR][PROMPT] (2:00)   [PROMPT] (4:00)\n[PROMPT] (6:00)   [PROMPT] (8:00)\n[PROMPT] (10:00)  [PROMPT] (12:00)"
	return callForDialogResult(
		assert(_0a96e4),
		assert(_0a96e4),
		||do
			eventFlagSet(497, true)
			_0a96e4()
		end,
		assert(_0a96e4),
		assert(_0a96e4),
		assert(_0a96e4)
	)
end

map.touch[2]=||do
	if eventFlagGet(496) then return end
	_0a9725()
end

map.start=||do
	if eventFlagGet(496) then
		_0ad09d()
	end
	if eventFlagGet(438) then return end

	local _0aefca = |entry, objIndex|do
		if entry == '_0aefcc' then goto _0aefcc end
		if entry == '_0aefce' then goto _0aefce end
		if entry == '_0aefd0' then goto _0aefd0 end
		if entry == '_0aefd2' then goto _0aefd2 end
		if entry == '_0aefd7' then goto _0aefd7 end
		if entry == '_0aefdb' then goto _0aefdb end
::_0aefca::
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 5)
::_0aefcc::
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 5)
::_0aefce::
		objMove(objIndex, 0, 3)
		objMove(objIndex, 0, 3)
::_0aefd0::
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 1)
::_0aefd2::
		objMove(objIndex, 3, 2)
		sleep(10/15)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
::_0aefd7::
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
::_0aefdb::
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 3)
		objSetPos(objIndex, 59, 34)
		objMove(objIndex, 0, 2)
		goto _0aefca
	end

	objScript{objIndex=17, cb=|...|_0aefca('_0aefca', ...)}
	objScript{objIndex=18, cb=|...|_0aefca('_0aefcc', ...)}
	objScript{objIndex=19, cb=|...|_0aefca('_0aefce', ...)}
	objScript{objIndex=20, cb=|...|_0aefca('_0aefd0', ...)}
	objScript{objIndex=21, cb=|...|_0aefca('_0aefd2', ...)}
	objScript{objIndex=22, cb=|...|_0aefca('_0aefd7', ...)}
	objScript{objIndex=23, cb=|...|_0aefca('_0aefdb', ...)}
end

return map
