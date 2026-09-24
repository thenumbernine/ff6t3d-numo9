return |env|do setfenv(1, env)
---------------- map84_ ----------------
--- South Figaro: Clock Room

-- map84 only
local _0aecf8=||do
	setMapLayer{layer=1, x=13, y=50, w=3, h=4, data={144, 144, 144, 160, 160, 7, 176, 176, 23, 118, 119, 225}, refresh=true}
	setMapLayer{layer=2, x=13, y=50, w=3, h=4, data={186, 186, 196, 86, 87, 204, 8, 24, 218, 186, 186, 186}, refresh=true}
end

map84_touch2 = assert(SavePoint)

map84_touch0=||do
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
map84_touch1=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	dialog"An old clock…\nIt's ticking…"
end

map84_start=||do
	if not mapFlagGet(269) then return end
	return _0aecf8(objIndex)
end

end	-- setfenv
