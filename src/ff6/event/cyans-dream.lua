return |env|do setfenv(1, env)
-- cyan's dream

-- 144 & 321
_0b6a5e=||do
	tintColors{fixed=3, first=4, last=119}
	tintColors{fixed=3, first=240, last=255}
	for i=1,31 do
		changeBackgroundPalette{func=1, color=5, intensity=3, 75, 75}
	end
end

-- 144 & 321
_0b9013=||do
	if not mapFlagGet(497) then
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=8, y=6, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
_0b9027=||do
	if not mapFlagGet(498) then
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=9, y=6, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
_0b903b=||do
	if not mapFlagGet(499) then
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=10, y=6, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
_0b904f=||do
	if not mapFlagGet(500) then
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=8, y=8, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
_0b9063=||do
	if not mapFlagGet(501) then
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=9, y=8, w=1, h=1, data={19}, refresh=true}
	end
end

-- 144 & 321
_0b9077=||do
	if not mapFlagGet(502) then
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={18}, refresh=true}
	else
		setMapLayer{layer=1, x=10, y=8, w=1, h=1, data={19}, refresh=true}
	end
end

end	-- setfenv
