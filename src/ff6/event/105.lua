return |env|do setfenv(1, env)
---------------- map105_ ----------------
-- Tutorial House Left Room

map105_npc0=||do
	dialog"Need status info?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			dialog"“Clear”\nEnemy can't strike you, but you're an easy target for spells.[CLEAR]You'll revert to normal if a spell hits you.[CLEAR]“Imp”\nLose use of spells and commands.[CLEAR]“Zombie”\nHP drops to 0, and you attack party members. Use “Revivify” to reverse.[CLEAR]For “Muddled” and “Psyche”\nYou'll revert to normal when struck by a weapon."
		end,
		assert(Return)
	)
end
map105_npc1=||do
	dialog"Use a curative spell or item on an undead creature for maximum damage."
end
map105_npc2=||do
	dialog"“Life 3”\nAutomatically brought back even if status is affected.[CLEAR]“Regen”\nHP gradually come back."
end
map105_npc3=||do
	dialog"3-way attack indicates a fire, ice and lightning attack."
end
map105_npc4=||do
	dialog"“Rflect” spells will fade over time, and can't block certain magic attacks."
end
map105_npc5=||do
	dialog"“Runic”\nTurns many magic attacks into MP! Can be used repeatedly.[CLEAR]“Morph”\nIncreases Attack and Magic power. Duration increases with battles fought.[CLEAR]“Dance” and “Rage”\nOnce selected, will continue until the battle is over."
end
map105_npc6=||do
	dialog"When multiple images of your characters flash on the screen, weapons won't touch you."
end
map105_npc7=||do
	dialog"Near-fatal status can result in special hidden skills. See what happens if you select command “Fight”…"
end
map105_npc8=||do
	dialog"Each SwdTech sword has its own unique name.[CLEAR]You'll gain more SwdTech skills over time."
end
map105_npc9=||do
	dialog"“About Rflect”\n“Rflect” doesn't block spells that have been “Rflected” off others.[CLEAR]Enemy protected by Rflect?\nTry bouncing an attack off a Rflect-protected individual in your party!"
end

end	-- setfenv
