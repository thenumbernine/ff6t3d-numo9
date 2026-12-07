return |stageArgs|do

local vec3 = require 'vec.vec3'
local sheetBlobIndexForName = require 'blobs'!.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'!.paletteBlobIndexForName
local voxelmapIndexForName = require 'blobs'!.voxelmapIndexForName
local jobs = require 'jobs'
local anims = require 'anims'
local ClientAbs = require 'clientabs'
local View = require 'view'
local Stage = require 'stage'
local Army = require 'army'
local BattleEnt = require 'entity.battle'
local Treasure = require 'entity.treasure'
local Entrance = require 'entity.entrance'
local Light = require 'entity.light'
local items = require 'items'


stageArgs:insert{
	name = "Narshe Tutorial House",
	voxelmap = voxelmapIndexForName!["Narshe Tutorial House"],
	sheet = sheetBlobIndexForName!['Narshe Indoors'],
	palette = paletteBlobIndexForName!['Narshe Indoors'],
	exitBorderDestStageIndex = "Narshe",
	exitBorderDestPos = vec3(33, 7, 1),
	voxelmapCullSideFlags = 0xff,	-- indoors
	useSunlight = false,	-- applies to client
	drawBackground = Stage.drawBackground_black,
	onload = |stage|do
		--[[ hmm... trying to speed up lighting...
		local Lights = require 'numo9.lights'
		Lights.lightSubSize = 512
		Lights.lightmapWidthInSubRegions = math.floor(Lights.lightmapWidth / Lights.lightSubSize)
		Lights.lightmapHeightInSubRegions = math.floor(Lights.lightmapHeight / Lights.lightSubSize)
		--]]

		require 'stages'.replaceNarsheDoors(stage)

		--[[
		stage:addLightsFor(|voxelIndex|
			voxelIndex & 0x3ff == 0x84
			or voxelIndex & 0x3ff == 0x296
		)
		--]]
		-- [[
		stage:voxeliter(|voxelIndex,i,j,k|do
			local cond = voxelIndex & 0x3ff == 0x84
				or voxelIndex & 0x3ff == 0x296
			if cond then
				--[[ then insert light
				PointLight{
					stage = stage,
					pos = vec3(i,j,k) + .5,
					ambient = {0, 0, 0}, --{1, .7, .2},
					diffuse = {1, .7, .5},
					diffuseNoise = {.8, 1},	-- noise range.
					specular = {1, 1, 1, 25},
					distAtten = {1.1, 0, .05},
				}
				--]]
				-- [[
				Light{
					stage = stage,
					tanHalfFOV = math.tan(math.rad(.5 * 170)),
					pos = vec3(i+.5, j+.5, k+2.5),
					zrange = {.01, 30},
					ambient = {0, 0, 0},
					diffuse = {1, .7, .5},
					diffuseNoise = {.8, 1},	-- noise range.
					specular = {3, 3, 3, 25},
					distAtten = {.9, 0, .04},
					cosAngleRange = {math.cos(60), math.cos(30)},
				}
				--]]

				-- TODO return a lamp entity that just sits in place and renders a billboard'd lamp tile
				-- ... and doesn't use lighting...
			end
		end)
		--]]

		local stageIndexForName = require 'stages'.stageIndexForName
		Entrance{
			stage = stage,
			standPos = vec3(26, 1, 0),
			destStageIndex = stageIndexForName!["Narshe"],
			destPos = vec3(33, 7, 1),
		}


		-- begin glue code for generated code

		local gameState = {}


		local NPC = |args|do
			--args.job ??= jobs.Dancer -- mog for now
			args.anim ??= anims.scholar

			-- map the game palette index to the charact
			local paletteIndex = args.palette or 1
			args.palette = paletteBlobIndexForName!['Characters #1'] + (paletteIndex >> 4)
			args.paletteOffset = (paletteIndex & 0xf) << 4

			-- TODO make a proper NPC non-battle-entity class that can walk and talk
			-- or make battle a behavior/component
			return BattleEnt(args)
		end

		local map104pos = |x,y,z|do
			local v = vec3(x,y,z)
			v = v - vec3(106, 47, 0)	-- subtract wrt bucket
			v.y = -v.y					-- y-flip coordinate system
			v = v + vec3(23, 9, 0)		-- add wrt bucket
			return v
		end
		local map105pos = |x,y,z|do
			local v = vec3(x,y,z)
			v = v - vec3(54, 28, 0)		-- subtract wrt upper-left chest
			v.y = -v.y
			v = v + vec3(2, 21, 0)		-- add wrt upper-left chest
			return v
		end
		local map106pos = |x,y,z|do
			local v = vec3(x,y,z)
			v = v - vec3(54, 28, 0)		-- subtract wrt upper-left chest
			v.y = -v.y
			v = v + vec3(12, 21, 0)		-- add wrt upper-left chest
			return v
		end
		local map107pos = |x,y,z|do
			local v = vec3(x,y,z)
			v = v - vec3(54, 28, 0)		-- subtract wrt upper-left chest
			v.y = -v.y
			v = v + vec3(22, 21, 0)		-- add wrt upper-left chest
			return v
		end

		-- hmm, flag for Entity? put this function in Entity?
		local stopAndTurn = |cb|do
			return |ent, clientEnt, client|do
				local pushWanderIdle = rawget(ent, 'wanderIdle')
				ent.wanderIdle = false
				ent:lookAt(clientEnt.pos)

				-- TODO hmm, 'skipWithX' and progressively-filled-out dialogs are clashing...
				client:skipWithX{||do
					cb(ent, clientEnt, client)
				end}

				ent.wanderIdle = pushWanderIdle
			end
		end

		local getDirFromFF6 = require 'ff6.gamestate'.getDirFromFF6
		local getWalkSpeedFromFF6 = require 'ff6.gamestate'.getWalkSpeedFromFF6

		-- BEGIN generated with scripts/build-stage-voxelmap.lua (really it just builds npcs for now...)

--map #104 npc	{script=0x2339c, unknown_2_2=0x1, switch=0x390, vramAddr=0x1c, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x68, y=0x2f, speed=0x1, graphics=0x1b, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map104pos(104, 47, 0),
	palette=1,
	dirIndex = getDirFromFF6(2),
	wanderIdle = true,
	walkSpeed = getWalkSpeedFromFF6(1),	-- 1 == slow
	onAct = stopAndTurn(|ent, clientEnt, client|do
		--if not gameState[eventFlagIndex_inWoR] then
		if false then
			client:dialog[[
This is a classroom for the beginner. Here we answer your questions about the world.
Think of us as your advisors...
]]
		else
			client:dialog[[
Welcome to this classroom.
We'll be here for you even if the world should crumble.]]
		end
	end),
}

--map #104 npc	{script=0x233aa, unknown_2_2=0x1, switch=0x390, vramAddr=0x2a, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x6b, y=0x2f, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map104pos(107, 47, 0),
	palette=1,
	dirIndex = getDirFromFF6(3),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"This is water from a recovery spring. It'll restore your HP and MP. Such springs are located throughout the world."
	end),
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


--map #104 npc	{script=0x233ae, unknown_2_2=0x5, switch=0x390, vramAddr=0x2e, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x5, unused_2_5=0x0, x=0x6a, y=0x2f, speed=0x2, graphics=0x65, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
NPC{
	stage = stage,
	standPos = map104pos(106, 47, 0),
	--sprite=101,
	palette=5,
	dirIndex = getDirFromFF6(0),
	walkSpeed = getWalkSpeedFromFF6(2),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		--flash_screen_color(128)
		--playSound(233)
		script_0ce499()
		--enable_user_control()
	end),
}

--map #104 npc	{script=0x2369e, unknown_2_2=0x1, switch=0x390, vramAddr=0x1e, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x5e, y=0x2f, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map104pos(94, 47, 0),
	palette=1,
	dirIndex = getDirFromFF6(3),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Might want to go out and get some experience in the world before coming in here!"
	end),
}

--map #104 npc	{script=0x236a6, unknown_2_2=0x0, switch=0x391, vramAddr=0x26, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x0, unused_2_5=0x2, x=0x6d, y=0x31, speed=0x1, graphics=0x14, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
BattleEnt{
	stage = stage,
	standPos = map104pos(109, 49, 0),
	--palette=0,
	anim = require 'anims'!.ghost,
	job = jobs.Ghost,
	dirIndex = getDirFromFF6(2),
	wanderIdle = true,
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[Seems you have a piece of Magicite.]]
		if client:prompt({'Yes', 'No'}, [[Want to learn more about Espers?]]) == 'No' then return end

		client:dialog[[To use an Esper it must be equipped. Choose "Skills" from the menu, then select "Espers."]]
		client:dialog[[During battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.]]
		client:dialog[[Remember, an Esper can only be used once per battle.]]
		client:dialog[[Learning Magic]]
		client:dialog[[Learn new spells by equipping Espers. Switch Espers to learn different sets of spells.]]
		client:dialog[[The higher the "Learning Speed" the faster a spell is learned.]]
		client:dialog[[When equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next "level up."]]
	end),
}

--map #104 npc	{script=0x23403, unknown_2_2=0x1, switch=0x390, vramAddr=0x03, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x62, y=0x2f, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map104pos(98, 47, 0),
	palette=1,
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[If you select the "Wait" Battle Mode from the Config Menu...]]
		client:dialog[[You can take all the time you need to select spells or items without being attacked.]]
	end),
}

--map #105 npc	{script=0x23677, unknown_2_2=0x1, switch=0x390, vramAddr=0x77, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x38, y=0x21, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(56, 33, 0),
	palette=1,
	dirIndex = getDirFromFF6(0),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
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
	end),
}

--map #105 npc	{script=0x23686, unknown_2_2=0x1, switch=0x390, vramAddr=0x06, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3a, y=0x21, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(58, 33, 0),
	palette=1,
	dirIndex = getDirFromFF6(0),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Use a curative spell or item on an undead creature for maximum damage."
	end),
}

--map #105 npc	{script=0x2368a, unknown_2_2=0x1, switch=0x390, vramAddr=0x0a, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3b, y=0x20, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(59, 32, 0),
	palette=1,
	dirIndex = getDirFromFF6(3),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[["Life 3"
Automatically brought back even if status is affected.
]]
		client:dialog[["Regen"
HP gradually come back.
]]
	end),
}

--map #105 npc	{script=0x2368e, unknown_2_2=0x1, switch=0x390, vramAddr=0x0e, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x38, y=0x1f, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(56, 31, 0),
	palette=1,
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"3-way attack indicates a fire, ice and lightning attack."
	end),
}

--map #105 npc	{script=0x23692, unknown_2_2=0x1, switch=0x390, vramAddr=0x12, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x39, y=0x1f, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(57, 31, 0),
	paletet=1,
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[["Rflect" spells will fade over time, and can't block certain magic attacks.]]
	end),
}

--map #105 npc	{script=0x23696, unknown_2_2=0x1, switch=0x390, vramAddr=0x16, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3a, y=0x1f, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(58, 31, 0),
	palette=1,
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[["Runic"
Turns many magic attacks into MP! Can be used repeatedly.
]]
		client:dialog[["Morph"
Increases Attack and Magic power. Duration increases with battles fought.
]]
		client:dialog[["Dance" and "Rage"
Once selected, will continue until the battle is over.
]]
	end),
}

--map #105 npc	{script=0x2369a, unknown_2_2=0x1, switch=0x390, vramAddr=0x1a, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x37, y=0x20, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(55, 32, 0),
	palette=1,
	dirIndex = getDirFromFF6(1),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"When multiple images of your characters flash on the screen, weapons won't touch you."
	end),
}

--map #105 npc	{script=0x236a2, unknown_2_2=0x1, switch=0x390, vramAddr=0x22, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3a, y=0x1d, speed=0x1, graphics=0x1b, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(58, 29, 0),
	palette=1,
	dirIndex = getDirFromFF6(3),
	wanderIdle = true,
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[Near-fatal status can result in special hidden skills. See what happens if you select command "Fight"...]]
	end),
}

--map #105 npc	{script=0x236b5, unknown_2_2=0x1, switch=0x390, vramAddr=0x35, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x36, y=0x1e, speed=0x1, graphics=0x1b, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(54, 30, 0),
	palette=1,
	dirIndex = getDirFromFF6(2),
	wanderIdle = true,
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Each SwdTech sword has its own unique name."
		client:dialog"You'll gain more SwdTech skills over time."
	end),
}

--map #105 npc	{script=0x236b9, unknown_2_2=0x1, switch=0x390, vramAddr=0x39, hflip=true, masterNPC=0x16, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3b, y=0x1d, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map105pos(59, 29, 0),
	palette=1,
	dirIndex = getDirFromFF6(0),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[
"About Rflect"
"Rflect" doesn't block spells that have been "Rflected" off others.
]]
		client:dialog[[
Enemy protected by Rflect?
Try bouncing an attack off a Rflect-protected individual in your party!
]]
	end),
}

--map #106 npc	{script=0x23407, unknown_2_2=0x6, switch=0x390, vramAddr=0x07, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x39, y=0x1e, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(57, 30, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Run from some battles by pressing (and holding) both the L and R Buttons."
	end),
}

--map #106 npc	{script=0x2340b, unknown_2_2=0x6, switch=0x390, vramAddr=0x0b, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x38, y=0x1e, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(56, 30, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"A full meter in the lower right means that character will be next to accept battle commands."
		client:dialog"Press the X or Y button to pass that character's battle opportunity to the next character."
	end),
}

--map #106 npc	{script=0x2340f, unknown_2_2=0x6, switch=0x390, vramAddr=0x0f, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x37, y=0x1e, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(55, 30, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"When selecting a spell, press the L or R Button to select multiple targets."
	end),
}

--map #106 npc	{script=0x23413, unknown_2_2=0x6, switch=0x390, vramAddr=0x13, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x36, y=0x1e, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(54, 30, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[During a battle, press left or right on the control pad to select "Row" or "Defense."]]
		client:dialog[["Defense" cuts received damage in half, and works until your next command input.]]
	end),
}

--map #106 npc	{script=0x23417, unknown_2_2=0x6, switch=0x390, vramAddr=0x17, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x3c, y=0x1c, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x2, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(60, 28, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(2),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[
Damage is more severe when caught in a pincer attack!
Use care when running!
]]
	end),
}

--map #106 npc	{script=0x2341b, unknown_2_2=0x6, switch=0x390, vramAddr=0x1b, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x3b, y=0x20, speed=0x1, graphics=0x1b, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x2, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(59, 32, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(2),
	wanderIdle = true,
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[
White numerals appearing during battle are damage points. Green numerals are recovery points.
]]
	end),
}

--map #106 npc	{script=0x2341f, unknown_2_2=0x6, switch=0x390, vramAddr=0x1f, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x3d, y=0x1f, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(61, 31, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(3),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"In the back row, damage and attack power are halved."
		client:dialog"Change rows using the Main Menu: press left on the Control Pad, then press the A Button."
	end),
}

--map #106 npc	{script=0x23423, unknown_2_2=0x6, switch=0x390, vramAddr=0x23, masterNPC=0x14, offset=0x1, slaveNPC=true, palette=0x6, unused_2_5=0x0, x=0x36, y=0x21, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map106pos(54, 33, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	dirIndex = getDirFromFF6(1),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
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
]], {async=true, showTextOnly=true, bottomOfScreen=true})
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
]], {async=true, showTextOnly=true, bottomOfScreen=true})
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
]], {async=true, showTextOnly=true, bottomOfScreen=true})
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
]], {async=true, showTextOnly=true, bottomOfScreen=true})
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
]], {async=true, showTextOnly=true, bottomOfScreen=true})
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
]], {async=true, showTextOnly=true, bottomOfScreen=true})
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
	end),
}

--map #107 npc	{script=0x05eb3, unknown_2_2=0x6, switch=0x390, vramAddr=0x33, hflip=true, masterNPC=0x1e, offset=0x2, palette=0x6, unused_2_5=0x0, x=0x3c, y=0x20, speed=0x2, graphics=0x6f, movement=0x0, spritePriority=0x1, vehicle_or_speed=0x0, direction_or_type=0x3, size_or_talkDoesntTurn=true, layerPriority=0x0, animation=0x2}
NPC{
	stage = stage,
	standPos = map107pos(60, 32, 0),
	palette = paletteBlobIndexForName!['Characters #1'] + (6 >> 4),
	paletteOffset = (6 & 0xf),
	--sprite=111,
	dirIndex = getDirFromFF6(3),
	walkSpeed = getWalkSpeedFromFF6(2),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		-- something here?
	end),
}

--map #107 npc	{script=0x233e1, unknown_2_2=0x1, switch=0x390, vramAddr=0x61, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3b, y=0x20, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(59, 32, 0),
	palette=1,
	dirIndex = getDirFromFF6(1),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"This is a Save Point."
	end),
}

--map #107 npc	{script=0x233e8, unknown_2_2=0x1, switch=0x390, vramAddr=0x68, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3c, y=0x1d, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(60, 29, 0),
	palette=1,
	dirIndex = getDirFromFF6(1),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Valuables are often hidden in pots such as this one."
	end),
}

--map #107 npc	{script=0x233ec, unknown_2_2=0x1, switch=0x390, vramAddr=0x6c, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x38, y=0x1d, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(56, 29, 0),
	palette=1,
	dirIndex = getDirFromFF6(0),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Use curative items to restore your HP. Staying at an Inn will revive your party in full."
	end),
}

--map #107 npc	{script=0x233f0, unknown_2_2=0x1, switch=0x390, vramAddr=0x70, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x35, y=0x1c, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(53, 28, 0),
	palette=1,
	dirIndex = getDirFromFF6(1),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[Ha!
Sometimes monsters lurk inside of treasure chests!
]]
	end),
}

--map #107 npc	{script=0x233f4, unknown_2_2=0x1, switch=0x390, vramAddr=0x74, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x3a, y=0x1d, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x0, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(58, 29, 0),
	palette=1,
	dirIndex = getDirFromFF6(0),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Heard about Relics?"
		client:dialog'FIXME'
	end),
}

--map #107 npc	{script=0x233fb, unknown_2_2=0x1, switch=0x390, vramAddr=0x7b, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x37, y=0x1f, speed=0x1, graphics=0x1b, movement=0x3, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(55, 31, 0),
	palette=1,
	dirIndex = getDirFromFF6(1),
	wanderIdle = true,
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Choose with the A Button. Cancel a choice with the B Button. View the Main Menu with the X Button."
	end),
}

--map #107 npc	{script=0x233ff, unknown_2_2=0x1, switch=0x390, vramAddr=0x7f, hflip=true, masterNPC=0x13, offset=0x1, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x37, y=0x20, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x3, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(55, 32, 0),
	palette=1,
	dirIndex = getDirFromFF6(3),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog[[When buying armor and weapons you'll see some symbols next to your characters:]]
		client:dialog[[Triangles pointing up indicate increasing battle power.]]
		client:dialog[[Triangles pointing down indicate decreasing battle power.]]
		client:dialog[["=" indicates no change in battle power.]]
		client:dialog[["E" means the item is already equipped on that character.]]
		client:dialog[[A symbol under a character means that person is now in your party.]]
	end),
}

--map #107 npc	{script=0x2d2ee, unknown_2_2=0x1, switch=0x390, vramAddr=0x6e, hflip=true, masterNPC=0x12, offset=0x6, slaveNPC=true, palette=0x1, unused_2_5=0x0, x=0x36, y=0x20, speed=0x1, graphics=0x1b, movement=0x0, spritePriority=0x0, vehicle_or_speed=0x0, direction_or_type=0x1, layerPriority=0x0, animation=0x0}
NPC{
	stage = stage,
	standPos = map107pos(54, 32, 0),
	palette=1,
	dirIndex = getDirFromFF6(1),
	walkSpeed = getWalkSpeedFromFF6(1),
	onAct = stopAndTurn(|ent, clientEnt, client|do
		client:dialog"Wanna know how to ride a chocobo?"
		sleep(.5)
		client:dialog[[Press the A Button, or up on the Control Pad, to go forward.
Steer with the Control Pad.
]]
		client:dialog[[Press the B Button to dismount. Careful! Once you get off, the bird'll return to its pen!]]
	end),
}
		--map #105 treasure	{pos={x=0x36, y=0x1c}, switch=140, type=2, battleOrItemOrGP=0xe8}
		-- in mine, map #105 treasure standPos (2, 21, 0)
		Treasure{
			stage = stage,
			standPos = map105pos(54, 28, 0),
			gameStateKey = 'flag140',	-- which state flag to determine if the chest is open or not
			items = {items['Tonic']},
		}
		--map #106 treasure	{pos={x=0x36, y=0x1c}, switch=139, type=2, battleOrItemOrGP=0xf6}
		-- in mine, map #106 treasure standPos (12, 21, 0)
		Treasure{
			stage = stage,
			standPos = map106pos(54, 28, 0),
			gameStateKey = 'flag139',
			items = {items['Sleeping Bag']},
		}
		--map #107 treasure	{pos={x=0x36, y=0x1c}, switch=138, type=1, battleOrItemOrGP=0x00}
		-- from there, in ff6, y is back (towards the camera)
		-- in mine, map #107 treasure standPos (22, 21, 0) and y is fwd (away from the camera)
		Treasure{
			stage = stage,
			standPos = map107pos(54, 28, 0),
			gameStateKey = 'flag138',
			battle={
				{name='Lobo'},
			},
		}
		--map #107 treasure	{pos={x=0x3d, y=0x1c}, switch=141, type=2, battleOrItemOrGP=0xeb}
		-- (urn)
		Treasure{
			stage = stage,
			standPos = map107pos(61, 28, 0),
			gameStateKey = 'flag141',
			items = {items['Tincture']},
		}

		-- END generated with scripts/build-stage-voxelmap.lua
	end,
}

end
