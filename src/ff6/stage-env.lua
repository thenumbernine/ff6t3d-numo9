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
Entity = require 'entity'
Treasure = require 'entity.treasure'
TouchTrigger = require 'entity.touchtrigger'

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

	-- only if we moved?
	-- TODO how to get around the fact so many change-levels go to doors...
	-- this line broke turtle scene touch trigger in south figaro cave
	--if playerEnt.standPos == playerEnt.lastStandPos then return end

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
	if army then
		for _,ent in ipairs(army.ents) do
			--if ent ~= army.leader then
			if ent and ent ~= playerEnt then
				ent:setStandPos(triggerEnt.standPos:unpack())
				-- always hide? so that hidden-ents will follow the player?
				-- (I added this, delete it if it messes things up)
				ent.hidden = true
				-- ... they get cleared when all event threads are done, in addEventThread()
			end
		end
	end
	--]]

	eventEnv.runEvent(func)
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
	if army then
		for _,ent in ipairs(army.ents) do
			--if ent ~= army.leader then
			if ent and ent ~= playerEnt then
				ent:setStandPos(playerEnt.standPos:unpack())
				-- always hide? so that hidden-ents will follow the player?
				-- (I added this, delete it if it messes things up)
				ent.hidden = true
				-- ... they get cleared when all event threads are done, in addEventThread()
			end
		end
	end

	-- runs func on a new thread
	eventEnv.runEvent(func)
end

-- used in src/ff6/stage/*.lua Entrance->TouchTrigger (so I can fix the client.stage)
entranceSetMap = |args| |touchTriggerEnt, who| do
	-- only operate on human players
	local client = who.client
	if not client then return end

	-- wait neither this nor its start wont count as an event-script thread...
	-- ... and that means, when start is done, it wont reveal your party
	-- ... and that means we can't just reveal them here either because start might fork and then start's fork would get bad non-leader positions...
	-- but to fix this ...
	-- ... we can
	-- 1) set visibility here
	-- 2) run the start-event on a new thread ...
	-- ... but it is supposed to block sometimes, so bad idea?

	assert(not getmetatable(args), "something is going to go wrong")
	local args = table(args):setmetatable(nil)
	args.entrance = true
	local eventEnv = require 'ff6.event-env'
	eventEnv.addEventThread(||do
		-- notice args.pos is not flipped (i.e. in original game coords) so setMap() can flip it
		setMap(args)
	end)
end

_G.SE = env

return env
