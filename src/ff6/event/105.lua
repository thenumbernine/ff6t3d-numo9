local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map105_ ----------------
-- Tutorial House Left Room

local commonEvents = require 'ff6.event.common'
local Return = commonEvents!.Return

map.npc[0]=||do
	dialog"Need status info?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||dialog"“Clear”\nEnemy can't strike you, but you're an easy target for spells.[CLEAR]You'll revert to normal if a spell hits you.[CLEAR]“Imp”\nLose use of spells and commands.[CLEAR]“Zombie”\nHP drops to 0, and you attack party members. Use “Revivify” to reverse.[CLEAR]For “Muddled” and “Psyche”\nYou'll revert to normal when struck by a weapon.",
		assert(Return)
	)
end

map.npc[1]=||do
	dialog"Use a curative spell or item on an undead creature for maximum damage."
end
map.npc[2]=||do
	dialog"“Life 3”\nAutomatically brought back even if status is affected.[CLEAR]“Regen”\nHP gradually come back."
end
map.npc[3]=||do
	dialog"3-way attack indicates a fire, ice and lightning attack."
end
map.npc[4]=||do
	dialog"“Rflect” spells will fade over time, and can't block certain magic attacks."
end
map.npc[5]=||do
	dialog"“Runic”\nTurns many magic attacks into MP! Can be used repeatedly.[CLEAR]“Morph”\nIncreases Attack and Magic power. Duration increases with battles fought.[CLEAR]“Dance” and “Rage”\nOnce selected, will continue until the battle is over."
end
map.npc[6]=||do
	dialog"When multiple images of your characters flash on the screen, weapons won't touch you."
end
map.npc[7]=||do
	dialog"Near-fatal status can result in special hidden skills. See what happens if you select command “Fight”…"
end
map.npc[8]=||do
	dialog"Each SwdTech sword has its own unique name.[CLEAR]You'll gain more SwdTech skills over time."
end
map.npc[9]=||do
	dialog"“About Rflect”\n“Rflect” doesn't block spells that have been “Rflected” off others.[CLEAR]Enemy protected by Rflect?\nTry bouncing an attack off a Rflect-protected individual in your party!"
end

return map
