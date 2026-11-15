local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local range = require 'ext.range'
local anims = require 'anims'
local jobs = require 'jobs'
local Stages = require 'stages'
local BattleEnt = require 'entity.battle'
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local skills = require 'skills'

----------------------------------------------------------------
-- THE SCENE OBJECT.
-- idk why i have scene objects.
-- I should rename this to "initial config" or "game setup" or something
----------------------------------------------------------------

local gameState = require 'ff6.gamestate'
local eventEnv = require 'ff6.event-env'

-- TODO get rid of scenes, just use the game script start function
local scene = {}

scene.startClient = |:, client, loaded|do
	assert(client)
	gameState.client = client

	-- defaults:
	if not loaded then

		-- init stage
		client.stage = Stages.loadStage(Stages.stageIndexForName!["generated maps #5"])

		-- TODO
		-- *) no more default army in client
		-- *) ents get alignment, and armies, and clients, and that's hierarchy of determining alignment
		client.armies = table()

		-- also make parties.
		for i=1,gameState.maxArmies+2 do
			local Army = require 'army'
			local army = Army{
				client = client,
				affiliation = 'good',
				-- don't set client tho, cuz that is atm tied to party-follow stuff, and don't do that? idk, it's a mess wip
				hidden = true,
				noSplitting = true,
			}
assert.eq(army, client.armies[i])
assert.eq(army.client, client)
			for j=1,4 do
				army.ents[j] = false
			end
		end

		client.army = client.armies[1]	-- set to current party
		client.army.hidden = false

		-- how to even handle view-as-ent ...
		for i=0,15 do
			local ent = BattleEnt{
				client = assert(client),
				stage = client.stage,
				name = '??????',
				standPos = vec3(0, 0, -1),
				dirIndex = 0,
				job = require 'charstats'!.charBaselineStats![i+1]!.job,
			}
			assert.eq(ent, client.ents[1+i])

			-- should we start all characters invisible, or just the party characters?
			client.ents[1+i].scriptDeleted = true

			-- intro script, vicks and wedge are created before the intro even starts
			-- so if they're not also invisible then they'll be in the intro script
			client.ents[1+i].hidden = true

			-- if anyone gets magitek then their primary skill switches to Magitek
			-- but it still needs to query their subskills, so unlock those
			if i == 0 then
				-- terra gets all magitek
				for _,skill in ipairs(skills.Magitek.subskills) do
					ent.skillsUnlocked[skill.index] = true
				end
			else
				-- eveyrone else gets normie magitek
				ent.skillsUnlocked[skills.Magitek.subskills[1].index] = true	-- Fire Beam
				ent.skillsUnlocked[skills.Magitek.subskills[2].index] = true	-- Bolt Beam
				ent.skillsUnlocked[skills.Magitek.subskills[3].index] = true	-- Ice Beam
				ent.skillsUnlocked[skills.Magitek.subskills[5].index] = true	-- Heal Force
			end
		end

		gameState.view = BattleEnt{	-- BattleEnt just so it can go in an army, just so it can have a stage, just so client can have a stage ...
			stage = client.stage,
			name = 'view',
			standPos = vec3(0, 0, -1),
			hidden = true,
			anim = anims.imp,
			army = client.armies![gameState.viewArmyIndex],
		}
		assert.eq(gameState.view, client.ents[17])

		-- view.manual == screenLocked, except when event-scripts aren't running
		-- and that could be mid-event-script during something like a battle...
		-- TODO dist and alt, but they are now based on zoomParam...
		client.view.manual = true

		gameState.airship = BattleEnt{
			stage = client.stage,
			name = 'airship',
			standPos = vec3(0, 0, -1),
			hidden = true,
			anim = anims.blackjack,
			palette = paletteBlobIndexForName!['generated airship'],
			army = client.armies![gameState.airshipArmyIndex],
		}
		assert.eq(gameState.airship, client.ents[18])

-- [=[ initialize gameState...
		gameState.eventFlagBytes = {
	-- map flags ... I think init to 0 except for GameStart script
[0]=0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	-- initial npc flags:, copied from 0xe0a0 size 0x80
	0xbb, 0xab, 0x35, 0x00, 0x00, 0x7e, 0x84, 0x18, 0x4e, 0xff, 0xe1, 0xc3, 0x82, 0x21, 0x0a, 0x1a,
	0x03, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0xff, 0xff, 0xff, 0xff, 0x20,
	0x8f, 0x17, 0x38, 0x60, 0xe4, 0x0e, 0xd0, 0x7c, 0xfe, 0xff, 0x57, 0xec, 0xff, 0x3f, 0x00, 0x00,
	0x00, 0x00, 0x08, 0x00, 0x00, 0xe0, 0x01, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x80, 0x44, 0x07,
	0x03, 0x20, 0xd2, 0x19, 0x01, 0x00, 0x00, 0xc0, 0x06, 0x1c, 0x30, 0x61, 0x00, 0x00, 0x00, 0x00,
	0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
	0x61, 0x00, 0x08, 0x08, 0x00, 0x68, 0x0d, 0x38, 0x5c, 0x86, 0x5e, 0xd3, 0x2e, 0x91, 0x2e, 0x07,
	0x12, 0x7b, 0xfd, 0x00, 0xff, 0x80, 0xfb, 0x38, 0xff, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00,
}
--]=]

--[[ map flags set from gamestart to first save point:
21:3 25:0 25:1 25:2 25:3 26:0 26:1 26:3 36:5 37:7 38:1 3c:3 5c:0 5c:0 5e:0 5d:6 5d:7
... offset 0x36 bits 2 & 6 (0x44) were also set in the first save point, who sets them... i.e. flags 434 and 438 ... and they are never set in the game script ...
... now 434 is party-facing-down
... but 438 is unspecified, never set, but it is read many times ...

460 and 1578 are turned on and then off ...

... which are all map flags ...
... none are npc flags ...
--]]

		eventEnv.run(require 'ff6.event.start'!.GameStart)
	else	-- if loaded
print('loaded...')

		for partyIndex,army in ipairs(client.armies) do
			army.hidden = army ~= client.army
			army.noSplitting = true
			local entMax = partyIndex <= gameState.maxArmies and 4		-- parties
				or partyIndex == gameState.viewArmyIndex and 1			-- view
				or partyIndex == gameState.airshipArmyIndex and 1			-- airship
				or 0
			-- remove 'false' padding past the entMax, to preserve padding in usable armies
			for i=#army.ents,entMax+1,-1 do
				if army.ents[i] == false then
					army.ents[i] = nil
				else
					break
				end
			end
		end

		for i=#client.armies,gameState.maxArmies+3,-1 do
			assert.len(client.armies[i].ents, 0)
			client.armies:remove(i)
		end

		assert.len(client.armies, gameState.maxArmies+2)

		-- should we run the loaded map thread?
		-- yes but only if we entered the map using a 'run start script' flag, right?

		gameState.view = client.ents![17]
		gameState.view.hidden = true
		client.armies[gameState.viewArmyIndex]:addEnt(gameState.view)

		gameState.airship = client.ents[18]
		client.armies[gameState.airshipArmyIndex]:addEnt(gameState.airship)

		eventEnv.fadeAmount = 0
		eventEnv.fadeThread = nil
		client.canTurnCamera = true
		client.canControlLeader = true
		client.view.manual = false

		-- needs gameState.client.stage defined
		gameState.npcFlagsSetHidden()

-- should we run the map's start script if it's there?
-- yeah otherwise intro mines tiles wont bet setup correctly
		local mapIndex = client.stage.originalIndex
		if mapIndex then mapIndex = tonumber(mapIndex) end
		if mapIndex then
			local has, mapFuncs = pcall(require, 'ff6.event.'..mapIndex)
			if has then
				local startFunc = mapFuncs.start
				if startFunc then
					eventEnv.run(startFunc)
				end
			end
		end
	end

	for _,army in ipairs(gameState.client.armies) do
		assert.eq(army.client, gameState.client)
	end

	-- [=[ since my old save files are missing it...
	if not gameState.airship then
		gameState.airship = BattleEnt{
			stage = client.stage,
			name = 'airship',
			standPos = vec3(0, 0, -1),
			hidden = true,
			anim = anims.blackjack,
			palette = paletteBlobIndexForName!['generated airship'],
			army = client.armies![gameState.airshipArmyIndex],
		}
		assert.eq(gameState.airship, client.ents[18])
	end
	--]=]

	-- clear the default "recruitableOnAct"
	for i=1,17 do
		client.ents[i].onAct = nil
	end

	gameState.airship.anim = anims.blackjack	-- TODO this is the auction house mini-blackjack.  i still haven't extracted the world sprites.
	gameState.airship.hidden = false			-- TODO set this by map flags
	gameState.airship.palette = paletteBlobIndexForName!['generated airship']
	gameState.airship.paletteOffset = (client?.stage?.originalIndex or 0) == 1 and 128 or 0
	gameState.airship.onAct = |:, playerEnt, client|do
		-- enter airship
		if not client then return end

		-- only if it's not on the ground then ...
		-- (TODO this condition isnt enough, airship isn't hididng when you lift off...)
		if gameState.eventFlagGet(157)			-- 157 == Thamasa / Events Completed
		and not gameState.eventFlagGet(158)		-- 158 == Floating Island is Accessible
		then
			gameState.airship.hidden = true	-- hide until we land again
		end

		if gameState.eventFlag.airshipIsVisible then	-- else .hidden=true ?
			fork(||do
				-- how come sometimes positions in the dest get messed up?
				-- do I have to yield a few times?
				for i=1,5 do yield() end

				-- wait we do need AirshipDeck when we usually get in an airship...
				-- but we need BlackjackGround for cutscenes like after thamasa
				-- even if we do walk into the airship, the flags are still set so that it thinks it's immediately flying
				--
				-- everything8215/ff6/src/world/move.asm GetPlayerInput
				-- tests flags 441 for airship visibility
				-- and 442 for whether it is anchored (i.e. bottom entrance) or not
				if gameState.eventFlag.airshipIsOnGround then
					eventEnv.run(require 'ff6.event.airship'!.BlackjackGround)
				else
					eventEnv.run(require 'ff6.event.airship'!.AirshipDeck)
				end
			end)
		end
	end

	-- all ents except view and airship
	for i=1,16 do
		local e = client.ents[i]
		if e.palette == paletteBlobIndexForName!['Characters #1']
		and e.paletteOffset < 128
		then
			e.palette = paletteBlobIndexForName.map_dynamic
			e.paletteOffset += 128
		end
	end

	gameState.initStagePalette()
	gameState.refreshViewForVehicle()

	--[[ init our char palettes for dynamic use too...
	-- (todo this doesn't work so well with extra npcs like mog in 3way battle etc...)
	-- (also palettes seem bugged until you reset later)
	local characterPaletteIndexes = require 'ff6.charstats'.characterPaletteIndexes
	for i=0,15 do
		local ch = gameState.client.ents[1+i]
		ch.palette = paletteBlobIndexForName!.map_dynamic
		ch.paletteOffset = 0xff & ((characterPaletteIndexes[1+i] + 8) << 4)
	end
	--]]

	local Lights = require 'numo9.lights'
	--[[ this used to look good
	Lights.sunlight.diffuse:set(.85, .85, .85)
	Lights.sunlight.specular:set(.3, .2, .1)
	Lights.sunlight.shininess = 1
	--]]
	-- [[ did I break something...
	Lights.sunlight.diffuse:set(.85, .85, .85)
	Lights.sunlight.specular:set(.3, .2, .1)
	Lights.sunlight.shininess = 1
	--]]
	pokef(ramaddr'spriteNormalExhaggeration', 8)
end

scene.update = |:|do
	local t = time()
	for i,timer in ipairs(eventEnv.timers) do
		if timer.cb then
			timer.dt = timer.endTime - t
			if timer.dt <= 0 then
				eventEnv.clearTimer(i-1)
				eventEnv.run(eventEnv.timerAddrs![timer.cb])
			end
			if timer.mapWin then
				local dti = math.floor(timer.dt)
				if dti ~= timer.lastDti then
					timer.lastDti = dti
					local sec = dti % 60
					local min = math.floor((dti - sec) / 60)
					timer.mapWin.lines[1].text = ('%d:%02d'):format(min, sec)
				end
			end
		end
	end
end

-- TODO just do a drawThread?
-- nah, I'll have an entity update in here...or should I move that to another function?
scene.updateClient = |:, client|do

assert.eq(gameState.client, client)
	local army = client.army

	-- and always set view.manual when in event cutscenes...
	if not client.army.battle
	and client.view.manual ~= 'TileWindow'	-- for mid-event battles I guess?
	then
		if eventEnv.eventIsRunning() then
			if gameState.screenLocked then
				if gameState.view then
					client.view.destCenter:set(gameState.view.pos)
				end
			else
				local leader = gameState.eventGetLeader()
				if leader then
					client.view.destCenter:set(leader.pos)
					gameState.view:setPos(leader.pos)
				end
			end
		else
			local leader = client.army.leader
			if leader then
				client.view.destCenter:set(leader.pos)
				gameState.view:setPos(leader.pos)
			end
		end
	end

	--[[ (this breaks intro script positioning)
	-- ... causes terra to step out of bounds in intro...
	-- ... because intro calls createObj(), then objSetPos, then objSetVisible(true) ...
	-- ... so for a frame the obj is created, invisible, and where it shoudl be
	-- ... and in that condition this would affix its position back to the view/leader ...
	--
	-- if it's a cutscene
	-- and the mapCharIndexes leader is moving
	-- then all members of mapCharIndexes should move as well
	-- ... needed for inns to work ...
	if eventEnv.eventIsRunning()
	and not army.battle
	then
		local leader = gameState.eventGetLeader()
		if leader then
			for _,ch in ipairs(army.ents) do
				if ch
				-- banquet table intro, your party isnt hidden so this cond fails.
				-- but maybe they should be? maybe map change hides non-leaders?
				-- and removing the hidden condition here makes party members affix to leader too often
				and ch.hidden
hmm maybe it's only when visible?
idk...
				and ch ~= leader
				then
					ch:setPos(leader.pos)
				end
			end
		end
	end
	--]]

	if gameState.shakeEndTime then
		if gameState.shakeEndTime < time() then
			gameState.shakeEndTime = nil
		else
			client.view.center.x += math.random() - .5
			client.view.center.y += math.random() - .5
		end
	end

	if gameState.pixelateEndTime then
		-- TODO use DoF blur
		local dt = gameState.pixelateEndTime - time()
		if dt < 0 then
			gameState.pixelateEndTime = nil
			HD2DFlags &= ~0x80	-- disable DoF
		else
			HD2DFlags |= 0x80	-- enable DoF
			pokef(ramaddr'dofFocalDist', 12*dt+9)
			pokef(ramaddr'dofBlurMax', 10)
			pokef(ramaddr'dofAperature', .8)
		end
	end
end

scene.onClientStep = |:,ent|do
	-- clear this flag every step
	gameState.eventFlagSet(gameState.eventFlagIndex.clearWhenPartySteps, false, true)
end

local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local colors = require 'util'.colors
local UI = require 'ui'
scene.preDrawUI = |:, client|do
-- [=[
-- TODO TODO TODO why is the lightmap being drawn with the solid rect?
-- and how many ways to do the same thing?
	if eventEnv.fadeAmount > 0 then
		poke(ramaddr'HD2DFlags', 1) -- this fixes the lightmap bug but kills shadows ...
		local l = math.floor(31 * math.clamp(eventEnv.fadeAmount, 0, 1))
		local c = l
			| (l << 5)
			| (l << 10)
			| 0x8000	-- does alpha matter for subtract blend with constant color?
		pokew(ramaddr'blendColor', c)
		blend(6)	-- subtract from constant color
		rect(0, 0, UI.size.x * 8, UI.size.y * 8, colors.white)	-- push/pop palette also?
		--[[
		TODO this will fade black but notice, the lighting is in post-processing, so it hasnnt been applied yet.
		so specular can still make this lighter
		so i really need a 'flush lighting' peek function ...
		--]]
		blend(-1)
		poke(ramaddr'HD2DFlags', 0)
	end
	-- flash before fade or after?
	if eventEnv.flashAmount > 0 then
		poke(ramaddr'HD2DFlags', 1) -- this fixes the lightmap bug but kills shadows ...
		local c = peekw(blobaddr'palette' + (eventEnv.flashColorIndex << 1))	-- TODO which blob
		local r = (c & 0x1f) * eventEnv.flashAmount
		local g = ((c >> 5) & 0x1f) * eventEnv.flashAmount
		local b = ((c >> 10) & 0x1f) * eventEnv.flashAmount
		pokew(ramaddr'blendColor', r | (g << 5) | (b << 10) | 0x8000)
		blend(4)	-- add with constant color
		rect(0, 0, UI.size.x * 8, UI.size.y * 8, colors.black)
		blend(-1)
		poke(ramaddr'HD2DFlags', 0)
	end
	if eventEnv.finalBlendMode then
		poke(ramaddr'HD2DFlags', 1) -- this fixes the lightmap bug but kills shadows ...
		blend(eventEnv.finalBlendMode)
		local r = eventEnv.finalBlendColor.x * 31
		local g = eventEnv.finalBlendColor.y * 31
		local b = eventEnv.finalBlendColor.z * 31
		pokew(ramaddr'blendColor', r | (g << 5) | (b << 10) | 0x8000)
		rect(0, 0, UI.size.x * 8, UI.size.y * 8, colors.black)
		blend(-1)
		poke(ramaddr'HD2DFlags', 0)
	end

--]=]
--[=[ does using spr() over rect() fix anything?
-- this is all probably because i have multiple color attachments and blend with multiple color attachments is undefined
--  unless you use glEnablei(GL_BLEND, attachment#), but that's not available until GLES 3.2, which means it's not in WebGL 2....
	--if eventEnv.fadeAmount <= 0 then return end
	local l = math.floor(31 * eventEnv.fadeAmount)
	local c = l
		| (l << 5)
		| (l << 10)
		| 0x8000	-- does alpha matter for subtract blend with constant color?
	--pokew(ramaddr'blendColor', c)
	blend(6)	-- subtract from constant color
	-- is solid color my lightmap problem?
	local blendColorIndex = 0
	local palAddr = blobaddr('palette', 0)
	pokew(palAddr + (blendColorIndex << 1), c)
	--[[
	rect(0, 0, UI.size.x * 8, UI.size.y * 8, colors.white)	-- push/pop palette also?
	--]]
	-- [[
	local sheetAddr = blobaddr('sheet', 8)
	for i=0,15 do
		for j=0,15 do
			poke(sheetAddr + (i + 256 * (j + 240)), blendColorIndex)
		end
	end
	spr(
		(0 << 1) | (15 << 6) | (8 << 10),	-- lower left sheet 8 is empty...
		2, 2,
		nil,
		UI.size.x / 8, UI.size.y / 8,
		nil, nil, nil, nil
	)
	--]]
	--[[
	TODO this will fade black but notice, the lighting is in post-processing, so it hasnnt been applied yet.
	so specular can still make this lighter
	so i really need a 'flush lighting' peek function ...
	--]]
	blend(-1)
--]=]
end

return scene
