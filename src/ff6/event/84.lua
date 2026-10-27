local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map84_ ----------------
--- South Figaro: Clock Room

local commentEvents = require 'ff6.event.common'
local Return = commentEvents!.Return

-- map84 only
local _0aecf8=||do
	setMapLayer{layer=1, x=13, y=50, w=3, h=4, data={144, 144, 144, 160, 160, 7, 176, 176, 23, 118, 119, 225}, refresh=true}
	setMapLayer{layer=2, x=13, y=50, w=3, h=4, data={186, 186, 196, 86, 87, 204, 8, 24, 218, 186, 186, 186}, refresh=true}
end

map.touch[2] = commonEvents!.SavePoint

map.touch[0]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog"An old clock…\nIt's not ticking…"
	if mapFlagGet(269) then return end
	if not mapFlagGet(465) then return end
	dialog"[PROMPT](Wind the clock?)\n[PROMPT](Leave it.)"
	return callForDialogResult(
		||do
			playSound(187)
			_0aecf8()
			mapFlagSet(269, true)
		end,
		assert(Return)
	)
end
map.touch[1]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog"An old clock…\nIt's ticking…"
end

map.start=||do
	if not mapFlagGet(269) then return end
	return _0aecf8(objIndex)
end

return map
