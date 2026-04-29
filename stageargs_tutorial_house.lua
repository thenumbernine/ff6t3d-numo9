stageArgs:insert{
	name = "Narshe Tutorial House",
	voxelmap = "Narshe Tutorial House",
	sheet = 31,
	palette = 25,
	exitBorderDestStageIndex = "Narshe",
	exitBorderDestPos = vec3(33, 7, 1),
	voxelmapCullSideFlags = 0xff,	-- indoors
	useSunlight = false,	-- applies to client
	onload = |stage|do
		scene.drawBackground = drawBackground_black

		replaceNarsheDoors(stage)

		stage:addLightsFor(|voxelIndex|
			voxelIndex & 0x3ff == 0x84
			or voxelIndex & 0x3ff == 0x296
		)

		Entrance{
			stage = stage,
			standPos = vec3(26, 1, 0),
			destStageIndex = stageIndexForName!["Narshe"],
			destPos = vec3(33, 7, 1),
		}

		-- TODO make a proper NPC
		local npcArmy =  Army{
			affiliation = 'good',
			player = Player(),
		}
		local NPC = |args|do
			--sprite=27,
			args.job = jobs.Dancer -- mog for now
			args.army = npcArmy
			-- TODO make a proper NPC non-battle-entity class that can walk and talk
			-- or make battle a behavior/component
			return BattleEnt(args)
		end
	
		-- BEGIN generated with scripts/build-stage-voxelmap.lua (really it just builds npcs for now...)

NPC{
	stage = stage,
	standPos = vec3(104, 47, 0),
	--palette=1,
	dirIndex = 2,
	wanderIdle = true,
	walkSpeed = 6 * 1,	-- 1 == slow
	onAct = function(ent, clientEnt, client)
		if not gameState.flag164_inWorldOfRuin then
			client:dialog[[
This is a classroom for the beginner. Here we answer your questions about the world.
Think of us as your advisors...
]]
		else
			client:dialog[[
Welcome to this classroom.
We'll be here for you even if the world should crumble.]]
		end
	end,
}

NPC{
	stage = stage,
	standPos = vec3(107, 47, 0),
	----sprite=27,
	--palette=1,
	dirIndex = 3,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"This is water from a recovery spring. It'll restore your HP and MP. Such springs are located throughout the world."
	end,
}

local script_0ce499 = ||do
	--[[ TODO
	character #49 HPmax
	character #50 HPmax
	character #51 HPmax
	character #52 HPmax
	character #49 MPmax
	character #50 MPmax
	character #51 MPmax
	character #52 MPmax
	remove character #49 status: 0x4000
	remove character #50 status: 0x4000
	remove character #51 status: 0x4000
	remove character #52 status: 0x4000
	--]]
end


NPC{
	stage = stage,
	standPos = vec3(106, 47, 0),
	--sprite=101,
	--palette=5,
	dirIndex = 0,
	walkSpeed = 6 * 2,
	onAct = function(ent, clientEnt, client)
		--flash_screen_color(128)
		--playSound(233)
		script_0ce499()
		--enable_user_control()
	end,
}
NPC{
	stage = stage,
	standPos = vec3(94, 47, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 3,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Might want to go out and get some experience in the world before coming in here!"
	end,
}
NPC{
	stage = stage,
	standPos = vec3(109, 49, 0),
	--sprite=20,
	--palette=0,
	dirIndex = 2,
	wanderIdle = true,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[Seems you have a piece of Magicite.]]
		if client:prompt({'Yes', 'No'}, [[Want to learn more about Espers?]]) == 'No' then return end

		client:dialog[[To use an Esper it must be equipped. Choose "Skills" from the menu, then select "Espers."]]
		client:dialog[[During battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.]]
		client:dialog[[Remember, an Esper can only be used once per battle.]]
		client:dialog[[Learning Magic]]
		client:dialog[[Learn new spells by equipping Espers. Switch Espers to learn different sets of spells.]]
		client:dialog[[The higher the "Learning Speed" the faster a spell is learned.]]
		client:dialog[[When equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next "level up."]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(98, 47, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[If you select the "Wait" Battle Mode from the Config Menu...]]
		client:dialog[[You can take all the time you need to select spells or items without being attacked.]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(56, 33, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 0,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		if client:prompt({'Yes', 'No'}, [[Need status info?]]) == 'No' then return end

		client:dialog[["Clear"
Enemy can't strike you, but you're an easy target for spells.]]
		client:dialog[[You'll revert to normal if a spell hits you.]]
		client:dialog[["Imp"
Lose use of spells and commands.]]
		client:dialog[["Zombie"
HP drops to 0, and you attack party members. Use "Revivify" to reverse.
]]
		client:dialog[[For "Muddled" and "Psyche"
You'll revert to normal when struck by a weapon.
]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(58, 33, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 0,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Use a curative spell or item on an undead creature for maximum damage."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(59, 32, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 3,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[["Life 3"
Automatically brought back even if status is affected.
]]
		client:dialog[["Regen"
HP gradually come back.
]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(56, 31, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"3-way attack indicates a fire, ice and lightning attack."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(57, 31, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[["Rflect" spells will fade over time, and can't block certain magic attacks.]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(58, 31, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[["Runic"
Turns many magic attacks into MP! Can be used repeatedly.
]]
		client:dialog[["Morph"
Increases Attack and Magic power. Duration increases with battles fought.
]]
		client:dialog[["Dance" and "Rage"
Once selected, will continue until the battle is over.
]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(55, 32, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 1,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"When multiple images of your characters flash on the screen, weapons won't touch you."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(58, 29, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 3,
	wanderIdle = true,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[Near-fatal status can result in special hidden skills. See what happens if you select command "Fight"...]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(54, 30, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 2,
	wanderIdle = true,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Each SwdTech sword has its own unique name."
		client:dialog"You'll gain more SwdTech skills over time."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(59, 29, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 0,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[
"About Rflect"
"Rflect" doesn't block spells that have been "Rflected" off others.
]]
		client:dialog[[
Enemy protected by Rflect?
Try bouncing an attack off a Rflect-protected individual in your party!
]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(57, 30, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Run from some battles by pressing (and holding) both the L and R Buttons."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(56, 30, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"A full meter in the lower right means that character will be next to accept battle commands."
		client:dialog"Press the X or Y button to pass that character's battle opportunity to the next character."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(55, 30, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"When selecting a spell, press the L or R Button to select multiple targets."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(54, 30, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[During a battle, press left or right on the control pad to select "Row" or "Defense."]]
		client:dialog[["Defense" cuts received damage in half, and works until your next command input.]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(60, 28, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 2,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[
Damage is more severe when caught in a pincer attack!
Use care when running!
]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(59, 32, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 2,
	wanderIdle = true,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[
White numerals appearing during battle are damage points. Green numerals are recovery points.
]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(61, 31, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 3,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"In the back row, damage and attack power are halved."
		client:dialog"Change rows using the Main Menu: press left on the Control Pad, then press the A Button."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(54, 33, 0),
	--sprite=27,
	--palette=6,
	dirIndex = 1,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
--[[
		local script_0c34f3 = ||do
			change range of color palettes 255 1 1
			change range of color palettes 255 17 17
			change range of color palettes 255 33 33
			change range of color palettes 255 49 49
			change range of color palettes 255 65 65
			change range of color palettes 255 81 81
		end
--]]

		client:dialog"Color changes indicate changes in status."
		client:dialog([[
Blue = Rflect

Spells are reflected.
]], {dontWait=true, showTextOnly=true, bottomOfScreen=true})
--[[
		repeat x31
		change range of color palettes 39 1 1
		change range of color palettes 39 17 17
		change range of color palettes 39 33 33
		change range of color palettes 39 49 49
		change range of color palettes 39 65 65
		change range of color palettes 39 81 81
		end repeat
		script_0c34f3()
--]]
		client:dialog([[
Yellow = "Safe"

Defense up!
]], {dontWait=true, showTextOnly=true, bottomOfScreen=true})
--[[		
		repeat x31
		change range of color palettes 59 1 1
		change range of color palettes 59 17 17
		change range of color palettes 59 33 33
		change range of color palettes 59 49 49
		change range of color palettes 59 65 65
		change range of color palettes 59 81 81
		end repeat
		script_0c34f3()
--]]		
		client:dialog([[
Green = "Shell"

Magic defense up!
]], {dontWait=true, showTextOnly=true, bottomOfScreen=true})
--[[		
		repeat x31
		change range of color palettes 43 1 1
		change range of color palettes 43 17 17
		change range of color palettes 43 33 33
		change range of color palettes 43 49 49
		change range of color palettes 43 65 65
		change range of color palettes 43 81 81
		end repeat
		script_0c34f3()
--]]		
		client:dialog([[
Red = "Haste"

Speed up!
]], {dontWait=true, showTextOnly=true, bottomOfScreen=true})
--[[		
		repeat x31
		change range of color palettes 51 1 1
		change range of color palettes 51 17 17
		change range of color palettes 51 33 33
		change range of color palettes 51 49 49
		change range of color palettes 51 65 65
		change range of color palettes 51 81 81
		end repeat
		script_0c34f3()
--]]		
		client:dialog([[
White = "Slow"

Speed way down!
]], {dontWait=true, showTextOnly=true, bottomOfScreen=true})
--[[		
		repeat x31
		change range of color palettes 63 1 1
		change range of color palettes 63 17 17
		change range of color palettes 63 33 33
		change range of color palettes 63 49 49
		change range of color palettes 63 65 65
		change range of color palettes 63 81 81
		end repeat
		script_0c34f3()
--]]		
		client:dialog([[
Pink = "Stop"

Time stops!
]], {dontWait=true, showTextOnly=true, bottomOfScreen=true})
--[[		
		repeat x31
		change range of color palettes 55 1 1
		change range of color palettes 55 17 17
		change range of color palettes 55 33 33
		change range of color palettes 55 49 49
		change range of color palettes 55 65 65
		change range of color palettes 55 81 81
		end repeat
		script_0c34f3()
--]]		
	end,
}
NPC{
	stage = stage,
	standPos = vec3(60, 32, 0),
	--sprite=111,
	--palette=6,
	dirIndex = 3,
	walkSpeed = 6 * 2,
	onAct = function(ent, clientEnt, client)
		-- something here?
	end,
}
NPC{
	stage = stage,
	standPos = vec3(59, 32, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 1,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"This is a Save Point."
		client:dialog"re the pits!"
	end,
}
NPC{
	stage = stage,
	standPos = vec3(60, 29, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 1,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Valuables are often hidden in pots such as this one."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(56, 29, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 0,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Use curative items to restore your HP. Staying at an Inn will revive your party in full."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(53, 28, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 1,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[Ha!
Sometimes monsters lurk inside of treasure chests!
]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(58, 29, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 0,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Heard about Relics?"
		client:dialog'FIXME'
	end,
}
NPC{
	stage = stage,
	standPos = vec3(55, 31, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 1,
	wanderIdle = true,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Choose with the A Button. Cancel a choice with the B Button. View the Main Menu with the X Button."
	end,
}
NPC{
	stage = stage,
	standPos = vec3(55, 32, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 3,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog[[When buying armor and weapons you'll see some symbols next to your characters:]]
		client:dialog[[Triangles pointing up indicate increasing battle power.]]
		client:dialog[[Triangles pointing down indicate decreasing battle power.]]
		client:dialog[["=" indicates no change in battle power.]]
		client:dialog[["E" means the item is already equipped on that character.]]
		client:dialog[[A symbol under a character means that person is now in your party.]]
	end,
}
NPC{
	stage = stage,
	standPos = vec3(54, 32, 0),
	--sprite=27,
	--palette=1,
	dirIndex = 1,
	walkSpeed = 6 * 1,
	onAct = function(ent, clientEnt, client)
		client:dialog"Wanna know how to ride a chocobo?"
		sleep(.5)
		client:dialog[[Press the A Button, or up on the Control Pad, to go forward.
Steer with the Control Pad.
]]
		client:dialog[[Press the B Button to dismount. Careful! Once you get off, the bird'll return to its pen!]]
	end,
}
		Treasure{
			stage = stage,
			standPos = vec3(54, 28, 0),
			gameStateKey = 'flag140',	-- which state flag to determine if the chest is open or not
			items = {items['Tonic']},
		}
		Treasure{
			stage = stage,
			standPos = vec3(54, 28, 0),
			gameStateKey = 'flag139',
			items = {items['Sleeping Bag']},
		}
		Treasure{
			stage = stage,
			standPos = vec3(54, 28, 0),
			gameStateKey = 'flag138',
			battle={
				{name='Lobo'},
			},
		}
		Treasure{
			stage = stage,
			standPos = vec3(61, 28, 0),
			gameStateKey = 'flag141',
			items = {items['Tincture']},
		}
		
		-- END generated with scripts/build-stage-voxelmap.lua
	end,
}
