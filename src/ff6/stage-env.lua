local threads = require 'util'.threads
local fork = require 'util'.fork
local gameState = require 'ff6.gamestate'
local eventEnv = require 'ff6.event-env'
local events = require 'ff6.events'

local env = setmetatable({}, {__index=_G})
setfenv(1, env)

-- used by TouchTrigger of the autogen stages
mapTouch = |func, triggerEnt, playerEnt|do
	local army = playerEnt.army

	-- (touch-only) only let the leader touch?
	if playerEnt ~= army.leader then return end

	-- airship can't trigger touch-trigger events in world map
	if (playerEnt.vehicle or playerEnt.eventVehicle) == 'airship' then return end

	-- only if we moved?
	-- TODO how to get around the fact so many change-levels go to doors...
	-- this line broke turtle scene touch trigger in south figaro cave
	--if playerEnt.standPos == playerEnt.lastStandPos then return end

	-- if we're mid-cutscene then don't do touch-events
	if eventEnv.eventIsRunning() then return end

	-- make sure the party is on the touch-trigger...
	-- but don't do it every touch or else we'll get stuck in it ...
	if type(func) == 'string' then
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
				ent.followFirst = 0
				ent.followLast = 0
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

	-- if we're already in an event then should we be doing npcAct?
	-- especially the locke/mog battle to save terra ...
	if eventEnv.eventIsRunning() then return end
	-- but what if it is a background start event?
	--  wait does start events trigger "eventIsRunning"?
	--  should start events trigger "eventIsRunning"?
	-- NOTICE without this line, cyan intro fight with sabin shadow stalls short when they should jump into magiteks
	-- but WITh this line, you cannot talk to Duane until the dog walks down the stairs

	-- see if the callback exists first
	-- before fixing the party at our leader's location
	if type(func) == 'string' then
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
				ent.followFirst = 0
				ent.followLast = 0
				-- always hide? so that hidden-ents will follow the player?
				-- (I added this, delete it if it messes things up)
				ent.hidden = true
				-- ... they get cleared when all event threads are done, in addEventThread()
			end
		end
	end

	-- hmm, push/pop script is messing with kefka battle
	-- how to tell when you're talking to a npc versus that

	eventEnv.addEventThread(||do
		-- who calls npcAct without .npcIndex set?
		local npcIndex = npcEnt.npcIndex

		local objIndex, origObjScriptThreads, th
		-- don't push/pop collision events - or kefka's narshe battle soldiers will keep fighting after death
		if not npcEnt.scriptCollisionEnabled
		and npcIndex
		then
			-- here push obj script thread of this npc
			objIndex = npcEnt.npcIndex + 16
			origObjScriptThreads = gameState.objScriptThreads
			th = origObjScriptThreads[objIndex]
			if th then
				-- then push and remove th ...
				threads.threads:removeObject(th)
				gameState.objScriptThreads[objIndex] = nil
			end
		end

		func()

		-- restore pushed object-thread.
		-- only re-insert it if we didn't change maps,
		-- and the obj-script wasn't replaced
		if th
		and gameState.objScriptThreads == origObjScriptThreads
		and not gameState.objScriptThreads[objIndex]
		then
			threads.threads:insert(th)
			gameState.objScriptThreads[objIndex] = th
		end
	end)
end

_G.SE = env

return env
