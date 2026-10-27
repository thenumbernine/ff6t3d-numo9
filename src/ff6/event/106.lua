local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map106_ ----------------
-- Tutorial House Middle Room

local _0c34f3=||do
	changeSpritePalette{func=7, color=7, intensity=3, 1, 1}
	changeSpritePalette{func=7, color=7, intensity=3, 17, 17}
	changeSpritePalette{func=7, color=7, intensity=3, 33, 33}
	changeSpritePalette{func=7, color=7, intensity=3, 49, 49}
	changeSpritePalette{func=7, color=7, intensity=3, 65, 65}
	changeSpritePalette{func=7, color=7, intensity=3, 81, 81}
end

map.start=||do
	changeMapPalette(14, 1)
end
map.npc[0]=||do
	dialog"Run from some battles by pressing (and holding) both the L and R Buttons."
end
map.npc[1]=||do
	dialog"A full meter in the lower right means that character will be next to accept battle commands.[CLEAR]Press the X or Y button to pass that character's battle opportunity to the next character."
end
map.npc[2]=||do
	dialog"When selecting a spell, press the L or R Button to select multiple targets."
end
map.npc[3]=||do
	dialog"During a battle, press left or right on the control pad to select “Row” or “Defense.”[CLEAR]“Defense” cuts received damage in half, and works until your next command input."
end
map.npc[4]=||do
	dialog"Damage is more severe when caught in a pincer attack!\nUse care when running!"
end
map.npc[5]=||do
	dialog"White numerals appearing during battle are damage points. Green numerals are recovery points."
end
map.npc[6]=||do
	dialog"In the back row, damage and attack power are halved.[CLEAR]Change rows using the Main Menu: press left on the Control Pad, then press the A Button."
end
map.npc[7]=||do
	dialog"Color changes indicate changes in status."
	dialog("Blue = Rflect\n\nSpells are reflected. [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	for i=1,31 do
		changeSpritePalette{func=1, color=1, intensity=3, 1, 1}
		changeSpritePalette{func=1, color=1, intensity=3, 17, 17}
		changeSpritePalette{func=1, color=1, intensity=3, 33, 33}
		changeSpritePalette{func=1, color=1, intensity=3, 49, 49}
		changeSpritePalette{func=1, color=1, intensity=3, 65, 65}
		changeSpritePalette{func=1, color=1, intensity=3, 81, 81}
	end
	_0c34f3()
	dialog("Yellow = “Safe”\n\nDefense up! [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	for i=1,31 do
		changeSpritePalette{func=1, color=6, intensity=3, 1, 1}
		changeSpritePalette{func=1, color=6, intensity=3, 17, 17}
		changeSpritePalette{func=1, color=6, intensity=3, 33, 33}
		changeSpritePalette{func=1, color=6, intensity=3, 49, 49}
		changeSpritePalette{func=1, color=6, intensity=3, 65, 65}
		changeSpritePalette{func=1, color=6, intensity=3, 81, 81}
	end
	_0c34f3()
	dialog("Green = “Shell”\n\nMagic defense up! [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	for i=1,31 do
		changeSpritePalette{func=1, color=2, intensity=3, 1, 1}
		changeSpritePalette{func=1, color=2, intensity=3, 17, 17}
		changeSpritePalette{func=1, color=2, intensity=3, 33, 33}
		changeSpritePalette{func=1, color=2, intensity=3, 49, 49}
		changeSpritePalette{func=1, color=2, intensity=3, 65, 65}
		changeSpritePalette{func=1, color=2, intensity=3, 81, 81}
	end
	_0c34f3()
	dialog("Red = “Haste”\n\nSpeed up! [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	for i=1,31 do
		changeSpritePalette{func=1, color=4, intensity=3, 1, 1}
		changeSpritePalette{func=1, color=4, intensity=3, 17, 17}
		changeSpritePalette{func=1, color=4, intensity=3, 33, 33}
		changeSpritePalette{func=1, color=4, intensity=3, 49, 49}
		changeSpritePalette{func=1, color=4, intensity=3, 65, 65}
		changeSpritePalette{func=1, color=4, intensity=3, 81, 81}
	end
	_0c34f3()
	dialog("White = “Slow”\n\nSpeed way down! [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	for i=1,31 do
		changeSpritePalette{func=1, color=7, intensity=3, 1, 1}
		changeSpritePalette{func=1, color=7, intensity=3, 17, 17}
		changeSpritePalette{func=1, color=7, intensity=3, 33, 33}
		changeSpritePalette{func=1, color=7, intensity=3, 49, 49}
		changeSpritePalette{func=1, color=7, intensity=3, 65, 65}
		changeSpritePalette{func=1, color=7, intensity=3, 81, 81}
	end
	_0c34f3()
	dialog("Pink = “Stop”\n\nTime stops! [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	for i=1,31 do
		changeSpritePalette{func=1, color=5, intensity=3, 1, 1}
		changeSpritePalette{func=1, color=5, intensity=3, 17, 17}
		changeSpritePalette{func=1, color=5, intensity=3, 33, 33}
		changeSpritePalette{func=1, color=5, intensity=3, 49, 49}
		changeSpritePalette{func=1, color=5, intensity=3, 65, 65}
		changeSpritePalette{func=1, color=5, intensity=3, 81, 81}
	end
	_0c34f3()
end

return map
