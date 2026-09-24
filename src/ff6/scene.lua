local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local range = require 'ext.range'
local anims = require 'anims'
local Stages = require 'stages'
local BattleEnt = require 'battleent'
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

	-- even when the party is nonzero the view will move, so ...
	client.view.tiltUpAngle = 10
	client.view.distBase = 1
	client.view.altBase = 8

	-- defaults:
	if not loaded then

		-- init stage
		gameState.currentStage = Stages.loadStage(Stages.stageIndexForName!["generated maps #5"])
		client.stage = gameState.currentStage

		-- TODO
		-- *) no more default army in client
		-- *) ents don't need to be in an army
		-- *) client has its own master ent list
		-- *) ents don't need to be in a stage
		-- *) ents get alignment, and armies, and clients, and that's hierarchy of determining alignment
		client.armies = table()

		-- also make dummy armies.
		-- 1-3 is typical 1-3
		-- 4 is for characters (on dummy-stage only)
		-- 5 is for the view entity (same stage as the lead stage)
		for i=1,5 do
			local Army = require 'army'
			local army = Army{
				affiliation = 'good',
				client = client,
				-- don't set client tho, cuz that is atm tied to party-follow stuff, and don't do that? idk, it's a mess wip
				hidden = true,
				noSplitting = true,
			}
assert.eq(army, client.armies[i])
		end

		gameState.currentPartyIndex = 1
		client.army = client.armies[gameState.currentPartyIndex]
		client.army.hidden = false

		gameState.view = BattleEnt{	-- BattleEnt just so it can go in an army, just so it can have a stage, just so client can have a stage ...
			stage = client.stage,
			name = 'view',
			standPos = vec3(0, 0, -1),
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
				stage = client.stage,
				name = '??????',
				standPos = vec3(0, 0, -1),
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
			gameState.characters[1+i].scriptDeleted = true
			-- intro script, vicks and wedge are created before the intro even starts
			-- so if they're not also invisible then they'll be in the intro script
			gameState.characters[1+i].hidden = true
		end
		gameState.client.armies[4].leader = gameState.client.armies[4].ents[1]

		-- reset these here
		eventEnv.eventVars = range(0,7):mapi(|i| (0, i)):setmetatable(nil)

-- [=[ initialize gameState...
		gameState.mapFlagBytes = {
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

21:3
25:0
25:1
25:2
25:3
26:0
26:1
26:3
36:5
37:7
38:1
3c:3
5c:0
5c:0
5e:0
5d:6
5d:7
... offset 0x36 bits 2 & 6 (0x44) were also set in the first save point, who sets them... i.e. flags 434 and 438 ... and they are never set in the game script ...
... now 434 is party-facing-down
... but 438 is unspecified, never set, but it is read many times ...

460 and 1578 are turned on and then off ...

... which are all map flags ...
... none are npc flags ...

--]]

		eventEnv.runEvent'GameStart'
	else	-- if loaded
print('loaded...')
--print('gameState.currentPartyIndex', gameState.currentPartyIndex)
print('stage', client.stage.name)
		for i=#client.armies,6,-1 do
			assert.len(client.armies[i], 0)
			client.armies[i] = nil
		end
for i,army in ipairs(client.armies) do
	print('scene.load, #armies['..i..'].ents', #army.ents)
end
		assert.len(client.armies, 5)

		for partyIndex,army in ipairs(client.armies) do
			army.hidden = partyIndex ~= gameState.currentPartyIndex
			army.noSplitting = true
		end

		-- should we run the loaded map thread?
		-- yes but only if we entered the map using a 'run start script' flag, right?

print('#client.armies', #client.armies)
for i,army in ipairs(client.armies) do
	print('#client.armies['..i..'].ents', #client.armies[i].ents)
end

print('gameState', gameState)
		gameState.view = client.armies[5].ents[1]
print('gameState.view', gameState.view)
		gameState.view.hidden = true

		eventEnv.fadeAmount = 0
		eventEnv.fadeThread = nil
		client.canTurnCamera = true
		client.canControlLeader = true
		client.view.manual = false

		-- needs gameState.client.stage defined
		gameState.npcFlagsSetHidden()

--[[ should we run the map's start script if it's there?
		local mapIndex = client.stage.originalIndex
		if mapIndex then mapIndex = tonumber(mapIndex) end
		if mapIndex then
			local startFuncName = 'map'..mapIndex..'_start'
			local startFunc = events[startFuncName]
			if startFunc then
print('load found & running '..startFuncName)
				eventEnv.runEvent(startFunc)
			end
		end
--]]
	end
end

scene.update = |:|do
	local t = time()
	for i,timer in ipairs(eventEnv.timers) do
		if timer.cb
		and timer.endTime <= t
		then
			eventEnv.addEventThread(timer.cb)
			-- clear? or multiple callbacks?
			eventEnv.timers[i] = {}
		end
	end
end

-- TODO just do a drawThread?
scene.updateClient = |:, client|do
	-- [==[ current working
	local leaderIndex
	if gameState.mapPartyChars then
		for i=1,#gameState.mapPartyChars do
			if gameState.mapPartyChars[i] ~= 255 then
				leaderIndex = i
				break
			end
		end
	end
	-- works for intro terra ledge script, versus the block below puts terra and vicks one tile off
	if eventEnv.eventIsRunning() then
		-- manual update view until I do this in client.lua ...
		-- wait when will the gameState.view not exist?
		--  only if we are after Client:load() and before scene:startClient() ....
		if gameState.view then
			if client.view.manual then
				-- don't constantly overwrite destCenter if we're in a TileWindow
				if client.view.manual ~= 'TileWindow' then
					-- manual means client tracks view-ent
					client.view.destCenter:set(gameState.view.pos)
				end
			elseif gameState.mapPartyChars
			and leaderIndex
			then
				-- are we supposed to be tracking someone mid-event?
				-- btw how often does this reset?
				-- does it clear after every event or something?
				local leader = gameState.characters[1+gameState.mapPartyChars[leaderIndex]]
				if leader then
					client.view.destCenter:set(leader.pos)
					gameState.view:setStandPos(leader.standPos:unpack())
					-- the non-leaders should copy position over as well?
					for indexInParty=leaderIndex+1,#gameState.mapPartyChars do
						local ch = gameState.characters[1+gameState.mapPartyChars[indexInParty]]
						if ch and ch.hidden then
							ch:setPos(leader.pos)
						end
					end
				end
			else
				-- not-manual means view-ent tracks client?
				-- (maybe not?)
				-- (maybe disabling this fixes camera problems in figaro?)
				local army = client and client.army
				local leader = army and army.leader
				if leader then
					gameState.view:setStandPos(leader.standPos:unpack())
				end
				--]]
			end
		end
	else
		-- not in script? copy the leader's pos to the view pos?
		-- without this, narshe first time you try to walk thru gate
		-- and the guard say "who might you be?"
		-- the cam is messed up without this
		local army = client and client.army
		local leader = army and army.leader
		if leader then
			gameState.view:setStandPos(leader.standPos:unpack())
		end
	end
	--]==]
	--[==[ cleaner?
	-- but in its current form, intro script puts terra one tile off the ledge of the intro peak
	if gameState.view then
		if eventEnv.eventIsRunning() then

			-- if there's hidden ents in the party then they should follow the leader
			local leader = gameState.mapPartyChars
			and #gameState.mapPartyChars > 0
			and gameState.characters[1+gameState.mapPartyChars[1]]

			-- manual update view until I do this in client.lua ...
			-- wait when will the gameState.view not exist?
			--  only if we are after Client:load() and before scene:startClient() ....
			if not client.view.manual then
				-- not-manual means view-ent tracks client?
				-- (maybe not?)
				-- (maybe disabling this fixes camera problems in figaro?)

				if leader then
					gameState.view:setPos(leader.pos)
				end
				--]]
			end

			-- don't constantly overwrite destCenter if we're in a TileWindow
			if client.view.manual ~= 'TileWindow' then
				-- manual means client tracks view-ent
				client.view.destCenter:set(gameState.view.pos)
			end

			-- are we supposed to be tracking someone mid-event?
			-- btw how often does this reset?
			-- does it clear after every event or something?
			if leader and gameState.mapPartyChars then
				-- the non-leaders should copy position over as well?
				for indexInParty=2,#gameState.mapPartyChars do
					local ch = gameState.characters[1+gameState.mapPartyChars[indexInParty]]
					if ch and ch.hidden then
						ch:setPos(leader.pos)
					end
				end
			end

		else
			-- not in script? copy the leader's pos to the view pos?
			-- without this, narshe first time you try to walk thru gate
			-- and the guard say "who might you be?"
			-- the cam is messed up without this
			local army = client and client.army
			local leader = army and army.leader
			if leader then
				gameState.view:setPos(leader.pos)
			end
		end
	end
	--]==]

	if gameState.shakeEndTime then
		if gameState.shakeEndTime < time() then
			gameState.shakeEndTime = nil
		else
			client.view.center.x += math.random() - .5
			client.view.center.y += math.random() - .5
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
