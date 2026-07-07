local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local Player = require 'player'
local anims = require 'anims'
local loadStage = require 'stages'.loadStage
local stageIndexForName = require 'stages'.stageIndexForName
local BattleEnt = require 'battleent'
local Army = require 'army'
local jobs = require 'jobs'

----------------------------------------------------------------
-- THE SCENE OBJECT.
-- idk why i have scene objects.
-- I should rename this to "initial config" or "game setup" or something
----------------------------------------------------------------

local gameState = require 'ff6.gamestate'
local eventEnv = require 'ff6.event-env'
local events = require 'ff6.events'

-- TODO get rid of scenes, just use the game script start function
local scene = {}

scene.startClient = |:, client, loaded|do
	assert(client)
	gameState.client = client

	-- and here's where we hide characters while they are not being used
	-- do things through the generated game script
	-- to do this, make sure the 0-15 characters are first generated
	-- even if they aren't put in any stage
	-- but they need a stage
	-- time to put them in a dummy loaded stage
	gameState.dummyStage = loadStage(stageIndexForName!["generated dummy"])
	gameState.dummyStage.onClientExitBorder = nil -- instead, there should be touch-triggers everywhere ...

	-- even when the party is nonzero the view will move, so ...
	client.view.tiltUpAngle = 10
	client.view.distBase = 1
	client.view.altBase = 8

	-- defaults:
	if not loaded then

		gameState.currentStage = gameState!.dummyStage	-- for charSetParty on GameStart before setMap is called
		client.stage = gameState.currentStage

		-- also make dummy armies.
		-- 1-3 is typical 1-3
		-- 4 is for characters (on dummy-stage only)
		-- 5 is for the view entity (same stage as the lead stage)
		for i=1,5 do
			client.armies[i] = Army{
				affiliation = 'good',
				player = client.player,
				-- don't set client tho, cuz that is atm tied to party-follow stuff, and don't do that? idk, it's a mess wip
				hidden = true,
			}
		end

		gameState.currentPartyIndex = 1
		client.army = client.armies[gameState.currentPartyIndex]
		client.army.hidden = false

		gameState.view = BattleEnt{	-- BattleEnt just so it can go in an army, just so it can have a stage, just so client can have a stage ...
			stage = gameState.dummyStage,
			name = 'view',
			standPos = vec3(0, 0, 0),
			dirIndex = 0,
			army = client.armies[5],
			hidden = true,
			anim = anims.imp,
		}
		-- TODO dist and alt, but they are now based on zoomParam...
		client.view.manual = true

		-- how to even handle view-as-ent ...
		for i=0,15 do
			gameState.characters[1+i] = BattleEnt{
				stage = gameState.dummyStage,
				name = '??????',
				standPos = vec3(0, 0, 0),
				dirIndex = 0,
				army = client.armies[4],
				-- match init jobs by the anim names
				job = select(2, table.findi(jobs, nil, |j| do
					assert.type(j.sprite, 'string')
					assert.type(anims![1+i].name, 'string')
					return j.sprite == anims![1+i].name
				end)),
			}
			-- should we start all characters invisible, or just the party characters?
			gameState.characters[1+i].hidden = true
		end

		--[[
		same with NPCs?
		in fact when we switch maps should we copy across NPC flags?
		and should I be tracking NPC state for slots beyond the map NPC limit?
		i.e. there's room for 32 NPCs, but a map has just 8, if the map sets flags on the 9th then I'll need to save them for when the next map starts?
		--]]
		for _,ns in ipairs(gameState.npcState) do
			ns.hidden = true
			ns.solid = false
		end

		eventEnv.runEvent'GameStart'
	else	-- if loaded
		for i=#client.armies,6,-1 do
			assert.len(client.armies[i], 0)
			client.armies[i] = nil
		end
		assert.len(client.armies, 5)
		for i,army in ipairs(client.armies) do
			army.hidden = i == gameState.currentPartyIndex
		end

		-- should we run the loaded map thread?
		-- yes but only if we entered the map using a 'run start script' flag, right?

		gameState.view = client.armies[5].ents[1]
		gameState.view.hidden = true

		-- [[ this should already be set up...
		for partyIndex=1,4 do
			for entIndex=1,#gameState.partyCharIndexes[partyIndex] do
				local charIndex = gameState.partyCharIndexes[partyIndex][entIndex]
				if charIndex < 16 then
					gameState.characters[1+charIndex] = client.armies[partyIndex].ents[entIndex]
				end
			end
		end
		--]]

		eventEnv.fadeAmount = 0
		client.canTurnCamera = true
		client.canControlLeader = true
		client.view.manual = false
	end
end

scene.update = |:|do
	local t = time()
	for i,timer in ipairs(eventEnv.timers) do
		if timer.cb
		and timer.endTime <= t then
			timer.cb()
			-- clear? or multiple callbacks?
			eventEnv.timers[i] = {}
		end
	end
end

-- TODO just do a drawThread?
scene.updateClient = |:, client|do
	-- manual update view until I do this in client.lua ...
	if gameState.view
	and client.view.manual
	then
		-- don't constantly overwrite destCenter if we're in a TileWindow
		if client.view.manual ~= 'TileWindow' then
			-- manual means client tracks view-ent
			client.view.destCenter:set(gameState.view.pos)
		end
	else
		-- not-manual means view-ent tracks client?
		local leader = client?.army?.leader
		if leader then
			gameState.view:setStandPos(leader.standPos:unpack())
		end
	end
end

local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local colors = require 'util'.colors
local UI = require 'ui'
scene.preDrawUI = |:, client|do
-- [=[
-- TODO TODO TODO why is the lightmap being drawn with the solid rect?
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
