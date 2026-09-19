-- putting all the generated src/ff6/stage/*.lua env code in one place
-- even tho it's small

local fork = require 'util'.fork
local setMap = require 'ff6.gamestate'.setMap

local env = setmetatable({}, {__index=_G})
setfenv(1, env)

-- fill in whatever scripts/build-stages.lua uses in its namespace:
vec3 = require 'vec.vec3'
sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
Stage = require 'stage'
anims = require 'anims'
items = require 'items'
Treasure = require 'treasure'
Entity = require 'entity'

local gameState = require 'ff6.gamestate'
getWalkSpeedFromFF6 = gameState!.getWalkSpeedFromFF6
getDirFromFF6 = gameState!.getDirFromFF6
mapFlagGet = gameState!.mapFlagGet
vehicleNames = gameState!.vehicleNames

-- binding layer
mapTouch = |func, triggerEnt, playerEnt|do
	local army = playerEnt.army

	-- (touch-only) only let the leader touch?
	if playerEnt ~= army.leader then return end

	local eventEnv = require 'ff6.event-env'

	-- if we're mid-cutscene then don't do touch-events
	if eventEnv.eventIsRunning() then return end

	-- make sure the party is on the touch-trigger...
	-- but don't do it every touch or else we'll get stuck in it ...
	if type(func) == 'string' then
		local events = require 'ff6.events'
		func = events[func]
		if not func then return end
	end

	-- [[ if func exists ...
	-- TODO we want to pin client at midpoint of tile for a lot of scripted events ...
	-- but if we contsantly reset it there then, for events whose flags tell them not to run, the client gets stuck ...
	-- how about we at least affix the non-leader ents ...
	if army and army.ents then
		for _,ent in ipairs(army.ents) do
			--if ent ~= army.leader then
			if ent ~= playerEnt then
				ent:setStandPos(triggerEnt.standPos:unpack())
				-- always hide? so that hidden-ents will follow the player?
				-- (I added this, delete it if it messes things up)
				ent.hidden = true
			end
		end
	end
	--]]

	eventEnv.runEvent(func)

	-- after-script reveal-all so we can watch follow-ents
	for _,e in ipairs(army.ents) do
		e.hidden = false
	end
end

npcAct = |func, npcEnt, playerEnt, client|do
	local army = playerEnt.army

	local eventEnv = require 'ff6.event-env'

	-- if we're already in an event then should we be doing npcAct?
	-- especially the locke/mog battle to save terra ...
	if eventEnv.eventIsRunning() then return end

	-- see if the callback exists first
	-- before fixing the party at our leader's location
	if type(func) == 'string' then
		local events = require 'ff6.events'
		func = events[func]
		if not func then return end
	end

	--[[
	TODO also to note ...
	the game expects the non-leader chars to follow the leader while hidden
	so objSetVisible(char, false->true) for the first time since script start should be doing this:
	--]]
	-- same as with touch-triggers
	if army and army.ents then
		for _,ent in ipairs(army.ents) do
			--if ent ~= army.leader then
			if ent ~= playerEnt then
				ent:setStandPos(playerEnt.standPos:unpack())
				-- always hide? so that hidden-ents will follow the player?
				-- (I added this, delete it if it messes things up)
				ent.hidden = true
			end
		end
	end

	eventEnv.runEvent(func)

	-- after-script reveal-all so we can watch follow-ents
	-- TODO if you start running all acts/touches sequentially on the same coroutine
	--   and blocking until all threads finish before continuing to the next...
	--   ...which is needed for the imperial camp kick/hit/leave chest ...
	--   then you will want to wrap that block with the party hide/show, rather than per-reaction
	for _,e in ipairs(army.ents) do
		e.hidden = false
	end
end

-- used in src/ff6/stage/*.lua Entrance->TouchTrigger (so I can fix the client.stage)
entranceSetMap = |args| |touchTriggerEnt, who| do
	-- only operate on human players
	local army = who.army
	if not army then return end
	local client = army.client
	if not client then return end

	assert(not getmetatable(args), "something is going to go wrong")
	local args = table(args):setmetatable(nil)
	args.entrance = true
	-- notice args.pos is not flipped (i.e. in original game coords) so setMap() can flip it
	setMap(args)
end

_G.SE = env

return env
