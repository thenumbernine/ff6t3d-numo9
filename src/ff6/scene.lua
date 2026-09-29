local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local range = require 'ext.range'
local anims = require 'anims'
local jobs = require 'jobs'
local Stages = require 'stages'
local BattleEnt = require 'entity.battle'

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
		client.stage = Stages.loadStage(Stages.stageIndexForName!["generated maps #5"])

		-- TODO
		-- *) no more default army in client
		-- *) ents get alignment, and armies, and clients, and that's hierarchy of determining alignment
		client.armies = table()

		-- also make parties.
		for i=1,gameState.maxArmies+1 do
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
				-- match init jobs by the anim names
				job = select(2, table.findi(jobs, nil, |j| do
					assert.type(j.sprite, 'string')
					assert.type(anims![1+i].name, 'string')
					return j.sprite == anims![1+i].name
				end)),
			}
			assert.eq(ent, client.ents[1+i])
			-- should we start all characters invisible, or just the party characters?
			client.ents[1+i].scriptDeleted = true
			-- intro script, vicks and wedge are created before the intro even starts
			-- so if they're not also invisible then they'll be in the intro script
			client.ents[1+i].hidden = true
		end

		gameState.view = BattleEnt{	-- BattleEnt just so it can go in an army, just so it can have a stage, just so client can have a stage ...
			stage = client.stage,
			name = 'view',
			standPos = vec3(0, 0, -1),
			hidden = true,
			anim = anims.imp,
			army = client.armies![gameState.maxArmies+1],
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
			army = client.armies![gameState.maxArmies+1],
		}
		assert.eq(gameState.airship, client.ents[18])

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
print('stage', client.stage.name)
for i,army in ipairs(client.armies) do
	print('scene.load, #armies['..i..'].ents', #army.ents)
end

		for partyIndex,army in ipairs(client.armies) do
			army.hidden = army ~= client.army
			army.noSplitting = true
			local entMax = partyIndex <= gameState.maxArmies and 4		-- parties
				or partyIndex == gameState.maxArmies+1 and 1			-- view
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

		for i=#client.armies,1,-1 do
			if #client.armies[i].ents == 0 then
				client.armies:remove(i)
			else
				break
			end
		end

		assert.len(client.armies, gameState.maxArmies+1)

		-- should we run the loaded map thread?
		-- yes but only if we entered the map using a 'run start script' flag, right?

print('#client.armies', #client.armies)
for i,army in ipairs(client.armies) do
	print('#client.armies['..i..'].ents', #client.armies[i])
end

		gameState.view = client.ents![17]
		gameState.view.hidden = true

		gameState.airship = client.ents[18]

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
			anim = anims.airship,
			army = client.armies![gameState.maxArmies+1],
		}
		assert.eq(gameState.airship, client.ents[18])
	end
	--]=]

	gameState.airship.anim = anims.blackjack	-- TODO this is the auction house mini-blackjack.  i still haven't extracted the world sprites.
	gameState.airship.hidden = false			-- TODO set this by map flags
	gameState.airship.onAct = |:, playerEnt, client|do
		-- enter airship
		if not client then return end

		eventEnv.addEventThread(||do
			-- notice args.pos is not flipped (i.e. in original game coords) so setMap() can flip it
			gameState.setMap{
				entrance = true,
				mapIndex = 6,	-- blackjack (6) or falcon (11)
				pos = {17, 31-25},	-- make this y-flipped
				dir = 1,
				setParentMap = true,
			}
		end)
	end
end

scene.update = |:|do
	local t = time()
	for i,timer in ipairs(eventEnv.timers) do
		if timer.cb then
			timer.dt = timer.endTime - t
			if timer.dt <= 0 then
				eventEnv.clearTimer(i-1)
				eventEnv.addEventThread(timer.cb)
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
scene.updateClient = |:, client|do

assert.eq(gameState.client, client)
for _,army in ipairs(gameState.client.armies) do
	assert.eq(army.client, gameState.client)
end

	-- [==[ current working
	local leader, leaderCharIndex, leaderIndexInParty = gameState.getTopChar()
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
			elseif leader then
				-- are we supposed to be tracking someone mid-event?
				-- btw how often does this reset?
				-- does it clear after every event or something?
				client.view.destCenter:set(leader.pos)
				gameState.view:setStandPos(leader.standPos:unpack())
				for indexInParty=leaderIndexInParty+1,#gameState.mapPartyChars do
					local ch = gameState.client.ents[1+gameState.mapPartyChars[indexInParty]]
					if ch and ch.hidden then
						ch:setPos(leader.pos)
					end
				end
			--[[ seems adding this ruins a lot of event-script in-party-character movement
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
		if client then
			local army = client.army
			if army then
				local leader = army.leader
				if leader then
					gameState.view:setStandPos(leader.standPos:unpack())
				end
			end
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
			and gameState.client.ents[1+gameState.mapPartyChars[indexInParty]]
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
