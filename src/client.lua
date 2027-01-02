local vec3 = require 'vec.vec3'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Lights = require 'numo9.lights'
local getScreenSize = require 'numo9.screen'.getScreenSize
local defs = require 'defs'
local ClientAbs = require 'clientabs'
local View = require 'view'
local Threads = require 'ext.threads'
local dt = require 'util'.dt
local threads = require 'util'.threads
local fork = require 'util'.fork
local colors = require 'util'.colors
local drawTextWithBorder = require 'util'.drawTextWithBorder
local dirIndexForName = require 'util'.dirIndexForName
local dirForIndex = require 'util'.dirForIndex
local animGetFrame = require 'anim'.animGetFrame
local anims = require 'anims'
local Window = require 'window'
local Army = require 'army'

-- I'm writing and reading .size and .bbox to this between main.lua and window.lua ...
local UI = require 'ui'

-- 1 = geom depth-write to lightmap, 2 = light-calcs on frontface, 8 = illuminate out of clip volume
Lights.sunlight.lightEnableFlags =
	Lights.LIGHT_ENABLED_UPDATE_DEPTH_TEX
	| Lights.LIGHT_ENABLED_UPDATE_CALCS_FRONT
	| Lights.LIGHT_ENABLED_UPDATE_CALCS_BACK
	-- | Lights.LIGHT_ENABLED_OUTSIDE_CLIP
Lights.MakeLight.lightEnableFlags =
	Lights.LIGHT_ENABLED_UPDATE_DEPTH_TEX
	| Lights.LIGHT_ENABLED_UPDATE_CALCS_FRONT
	| Lights.LIGHT_ENABLED_UPDATE_CALCS_BACK
	-- | Lights.LIGHT_ENABLED_OUTSIDE_CLIP
Lights.MakeSpotLight.lightEnableFlags =
	Lights.LIGHT_ENABLED_UPDATE_DEPTH_TEX
	| Lights.LIGHT_ENABLED_UPDATE_CALCS_FRONT
	| Lights.LIGHT_ENABLED_UPDATE_CALCS_BACK
	-- | Lights.LIGHT_ENABLED_OUTSIDE_CLIP

-- don't do 45 or it'll align with my voxels and then get depth errors
Lights.sunlight.yaw = -30
Lights.sunlight.pitch = 30

-- global for console's sake but meh
useCullFace = true

local epsilon = 1e-7


local Client = ClientAbs:subclass()

-- static method
-- used a lot by the window system
Client.drawJob = |ent, job, x,y, seq, palBlob, palOfs|do
	if not job then return end
	local frame = animGetFrame(
		ent.anim,--anims[job.sprite],
		seq or 'stand',
		nil,
		90
	)
	if not frame then return end

-- [[ using a temp palette
	local paletteBlobIndexForName = require 'blobs'!.paletteBlobIndexForName
	local palette = paletteBlobIndexForName!['old quantized world map']
	local animIndex = table.findi(anims, ent.anim)
	for i=0,15 do
		local rgb = job.colors[i]
			or pal(
				i
				| ((require 'ff6.charstats'!.characterPaletteIndexes?[animIndex] or 8) << 4)
				| (paletteBlobIndexForName!['Characters #1'] << 8)
			)
		pal(i | (palette << 8), rgb)
	end
	local paletteOffset = 0
--]]
--[[
	local palette = job.palette or palBlob or 0
	local paletteOffset = job.paletteOffset or palOfs or 0
--]]

	poke(ramaddr'paletteBlobIndex', palette)
	spr(
		frame.spriteIndex,
		x, y,	-- x, y
		frame.spriteWidth,	-- w
		frame.spriteHeight,	-- h
		1,				-- orientation = hflip
		1, 1,			-- scaleX, scaleY
		paletteOffset	-- paletteOffset
	)

	poke(ramaddr'paletteBlobIndex', 0)
end

-- terminology ... this should be 'group' or 'team' or 'party' or idk...
-- this is 4 practically in BattleEnt,
-- but I set it to 16 to put all the ff6 non-used chars in one army...
Client.maxArmySize = 16

Client.maxTeamSize = 32

Client.btn = |:, key, ...|
	btn(key, self.n9playerIndexes[1], ...)
Client.btnp = |:, key, ...|
	btnp(key, self.n9playerIndexes[1], ...)
Client.btnr = |:, key, ...|
	btnr(key, self.n9playerIndexes[1], ...)

Client.skipWithX = |:,args| do
	local f = args![1]
	-- basically a join() function, but with a per-iteration test for 'x':
	local th = fork(f)
	while true do
		local status = coroutine.status(th)
		-- wait until thread is done
		if status == 'dead' then break end
		-- ... or wait until 'x' is pushed
		if self:btnp'x' then
			yield()	-- wait for button to not fall into menu handling in case the menu is off which it will be off cuz cutscenes
			threads:remove(th)
			break
		end
		yield()
	end
	-- should I have a do-finally or a do-if-'x' ?
	if args.finally then args.finally() end
end

local tileCorners = {
	{.5, -.5},
	{.5, .5},
	{-.5, .5},
	{-.5, -.5},
}

-- expects input to be integer'd
Client.hiliteZEps = 1e-2
local hiliteTileSurface = |stage, x,y,z, color| do
	color = color or colors.white
	local hiliteZEps = Client.hiliteZEps

	local ps, scaleX, rotZ = stage:getBlockSurfaceQuadrantPlanes(x,y,z)
	if ps == false then return end

	for i=1,4 do
		-- default to z+ plane ...
		-- ... but this is only hit for empty tiles right? in that case ... ?
		local a,b,c,d = 0,0,1,-.5
		local p = ps[i]
		if p then
			local n = p.n
			a,b,c,d = n.x, n.y, n.z, p.negDist
		-- elseif p == false then keep its value, and use that to skip the next draw
		end
		if p ~= false then	-- p==false means no geometry on this side
			local u1, v1 = table.unpack(tileCorners[i])
			local u2, v2 = table.unpack(tileCorners[(i%4)+1])

			if scaleX == 1 then
				a = -a	-- a == normal.x
				u1 = -u1
				u2 = -u2
			end
			for i=0,rotZ-1 do
				a, b = -b, a	-- a,b == normal. x,y
				u1, v1 = -v1, u1
				u2, v2 = -v2, u2
			end

			-- a x + b y + c z + d = 0
			-- z = -(a x + b y + d) / c
			local zL = -(a * u1 + b * v1 + d) / c
			local zR = -(a * u2 + b * v2 + d) / c
			local zC = -d / c

			tri3d(
				x + (u1 + .5),	y + (v1 + .5),	z + .5 + zL + hiliteZEps,
				x + (u2 + .5),	y + (v2 + .5),	z + .5 + zR + hiliteZEps,
				x + .5,			y + .5,			z + .5 + zC + hiliteZEps,
				color)

			line3d(
				x + (u1 + .5), y + (v1 + .5), z + .5 + zL + hiliteZEps,
				x + (u2 + .5), y + (v2 + .5), z + .5 + zR + hiliteZEps,
				color, 2)
		end
	end
end

-- static method (so Entity can use it)
Client.hiliteTileSurface = hiliteTileSurface

--[[
open a dialog box
wait for client to push a button
text = text to display
args =
	async = returns immediately while still progressively showing the text
	hideBG = set the background to transparent <-> don't draw the window background and border
--]]
Client.dialog = |:, text, args| do

	-- wait for user to press
	local done
	local win
	win = Window{
		client = self,
		hideCursor = true,
		hideBG = args and args.hideBG,
		lines = {},
		ok = |:|do
			-- TODO ok to skip to full window
			-- TODO just use win.closed?
			done = true
		end,
		cancel = |:|do
			-- same as ok?
			done = true
		end,
	}

	-- auto wrap long lines?
	local maxline = UI.size.x-4	-- 2 border on either side
	local wrappedlines = table()
	local addWrappedLine = |line|do
		local frameDelayPerChar = 1			-- greater = slower, 1 = fastest
		local charsToAdvancePerDelay = 1	-- greater = faster, 1 = slowest
		local flip = ||do
			if done then return end
			for k=1,frameDelayPerChar do
				yield(win)
				if done then return end
			end
		end

		local i = #wrappedlines+1
		for j=1,#line-1,charsToAdvancePerDelay do
			wrappedlines[i] = line:sub(1,j)
			win:setLines(wrappedlines)
			yield(win)
			-- push mid text then it'll full text, push again to close
			if done then
				done = false
				break
			end
		end
		wrappedlines[i] = line
		win:setLines(wrappedlines)
	end
	local lines = string.split(text, '\n')
	local lineno = 1
	while lineno <= #lines do
		local line = lines[lineno]
		if #line <= maxline then
			addWrappedLine(line)
		else
			local words = string.split(line, ' ')
			local newline
			local nextline = table()
			repeat
				nextline:insert(1, words:remove())
				newline = words:concat' '
			until #words == 1 or #newline <= maxline
			lines:insert(lineno+1, nextline:concat' ')

			addWrappedLine(newline)
		end
		lineno += 1
	end

	win:setLines(wrappedlines)
	-- async = async = let the calling thread mess with the window?
	-- but that means you should run the window on a new thread?
	if args and args.async then
		return win
	else
		-- wait for keypress
		while not done do
			yield(win)
		end
	end
	win:close()
end

--[[
prompt
options = list of options to prompt the user for a choice of
	option[i] is string
header = optional text that goes above the options
NOTICE only run this in a separate thread, because it blocks
--]]
Client.prompt = |:, options, header, args| do
	yield()

	local resultKey
	local resultValue

	args = args or {}
	args.client = self
	args.lines = table()
	if header then
		args.lines:insert{
			text = header,
			cantSelect = true,
		}
	end
	for optionIndex,option in ipairs(options) do
		args.lines:insert{
			text = ' '..option,
			onSelect = |win| do
				resultKey = optionIndex
				resultValue = option
				win:close()
			end,
		}
	end

	local win = Window(args):doModal()

	return resultValue, resultKey
end



--[[
args:
	tiles = table of tile positions,
	areaGenerator = function of chosen tile -> action area
	ok = what to call upon choose
	TODO 'onSelect' to just 'ok'
		'cancel' to 'cancel' ?
	cancel = (optional) what to call when the user cancels
--]]
Client.pickTile = |:, args| do
	-- TODO tile = vec3 vs tile = tileinfo vs what does TileWindow need in tile other than its pos?
	local tilePoss = args!.tiles
	assert.gt(#tilePoss, 0, "can't pickTile no tiles!")

	local currentEnt =
		self.army
		and self.army.battle
		and self.army.battle.currentEnt

	local lastCursorPos =
--[[ memory? auto select the last selected place?  or should I bother?
		-- if we have a lat CursorPos then
		-- start our tile picker on the one closest to it
		self.lastCursorPos or
--]]
		-- try to use the closest to the tile in front of the battle's currentEnt
		(currentEnt and (currentEnt.standPos + dirForIndex[currentEnt.dirIndex]))
	local cursorPos
	if lastCursorPos then
--trace('pickTile looking at last', lastCursorPos)
		--[[
		cursorPos = tilePoss:inf(|tilePos|
			tilePos:distL1(lastCursorPos)
		)
		--]]
		-- [[
		local bestDist = math.huge
		for _,tilePos in ipairs(tilePoss) do
			local dist = tilePos:distL1(lastCursorPos)
			if bestDist > dist then
				bestDist = dist
				cursorPos = tilePos
			end
		end
		--]]
--trace('and using closest at', cursorPos)
	else
		-- otherwise just use the first in the list
		cursorPos = tilePoss[1]
--trace('no prev cursorPos, using first on list', cursorPos)
	end

	assert.ge(#tilePoss, 0, "client:pickTile() tiles is empty")
	local ok = args!.ok
	local cancel = args.cancel
	fork(|| do
		local TileWithOptionsWindow = require 'window.tilewithoptions'
		local win = TileWithOptionsWindow{
			client = self,
			tiles = table.mapi(tilePoss, |tilePos| {pos=tilePos}),
			areaGenerator = args.areaGenerator,
			cursorPos = cursorPos,
		}
		win.onMove = |win|do
			-- also track area generated tiles and show those
			TileWithOptionsWindow.onMove(win)
		end
		win.onPickTile = |win, tile| do
			-- save for our next pickTile
--trace('saving last pickTile', tile.pos)
			self.lastCursorPos = tile.pos:clone()

			ok(win, tile.pos)
			win:close()
		end
		win.cancel = |win| do
			if cancel then cancel() end
			win:close()
		end
		win:doModal()
	end)
end


Client.init = |:, ...|do
	Client.super.init(self, ...)

	self.view = View()

	-- always make a unique one?
	self.army = Army{
		client = self,
		affiliation = 'good',
	}

	-- put threads here to have them draw in this client
	self.drawThreads = Threads()
end

-- used by world map for random battles
Client.encounterStepCounter = 0

-- fork for drawing
Client.fork = |:, ...| self.drawThreads:add(...)

-- start these as false
-- scenes turn them to 'true' (after cut scene / giving client control)
Client.canTurnCamera = false
Client.canControlLeader = false

Client.update = |:|do
	-- let the user rotate view at any time:
	-- TODO only inside the non-intro-menu loop
	if self.canTurnCamera then
		if self:btnp'l' then
			self.view.destAngle += 90
		elseif self:btnp'r' then
			self.view.destAngle -= 90
		end
	end

	local winstack = self.army and self.army!.winstack
	-- see if we have a popup window:
	for i=#winstack,1,-1 do
		local win = winstack[i]
		if not win.noInteraction then
			-- nont sure if I should do all :update or just top without `noInteraction`'s :update
			local handled = win:update()
			return
		end
	end

	-- don't do walking if we're asked not to
	if not self.canControlLeader then return end

	-- no win open -- handle the main state
	-- TODO what if i want a window open while I walk?
	-- well then ... maybe I need win:update to return if it captured input or not (to block later calls)

	-- don't do walk when in battle ... or assert false?
	-- TODO just have battlestart / battlestop set canControlLeader=false
	local army = self.army
	if army.battle then return end
	local ent = army.leader
	if not ent then return end

	-- TODO do we ever want the client on a stage that its lead ent isn't on?
	-- ... yes
	local stage =
		self.stage	-- manual override, only used in ff6.scene so far...
		or ent.stage

	local view = self.view

	local vehicle = ent.vehicle or ent.eventVehicle
	local inAirship = vehicle == 'airship'

	local walkSpeed = ent.walkSpeed * dt
	if self:btn'y' then walkSpeed *= 2 end

	local walking = false
	local oldX, oldY, oldZ = ent.pos:unpack()
	local newX, newY, newZ = oldX, oldY, oldZ

	-- left/right to turn camera handled above
	if self:btnp'l2'
	or self:btnp'r2'
	then
		local cycleArmy = |pm|do
			local armyIndex = self.armies:findi(self.army)
			if not armyIndex then
				trace('!!! WARNING !!! cycleArmy('..pm..') failed -- current army not found in army list')
				return
			end
			for try=1,#self.armies do
				armyIndex = (armyIndex-1 + pm) % #self.armies + 1
				local army = self.armies[armyIndex]
				if not army.hidden	-- skip armies with .hidden
				and #army.ents:filteri(|e| e) > 0	-- skip empty armies
				then

					self.army = army
					-- TODO need a client refresh lead-army check
					-- for when the army is in a dif stage...
					client.stage = army?.leader?.stage or client.stage
					client:refreshStage(client.stage)
					-- this is only for vanilla ff6
					local gameState = require 'ff6.gamestate'
					gameState.initStagePalette()

					-- let non-leaders follow.  this might mess up scripts, but meh:
					for _,e in ipairs(army.ents) do
						if e then e.hidden = false end
					end
					return true
				end
			end
			trace('!!! WARNING !!! cycleArmy('..pm..') exhausted all options')
		end
		if self:btnp'l2' then
			cycleArmy(-1)
		elseif self:btnp'r2' then
			cycleArmy(1)
		end
	end

	if self:btn'up' then
		if inAirship then
			ent.vel.z += dt * 1
		else
			ent.dirIndex = (dirIndexForName.up + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
	end
	if self:btn'down' then
		if inAirship then
			ent.vel.z -= dt * 1
		else
			ent.dirIndex = (dirIndexForName.down + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
	end
	if self:btn'left' then
		if inAirship then
			self.view.destAngle += 90 * dt
		else
			ent.dirIndex = (dirIndexForName.left + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
	end
	if self:btn'right' then
		if inAirship then
			self.view.destAngle -= 90 * dt
		else
			ent.dirIndex = (dirIndexForName.right + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
	end

	if self:btnp'x' then
		if inAirship then
			-- (same as 'b' at first)
			-- dismount
			for _,e in ipairs(army.ents) do
				if e then
					e.vehicle = nil
					e.eventVehicle = nil
				end
			end
			local gameState = require 'ff6.gamestate'
			gameState.refreshViewForVehicle()

			-- return to airship deck
			local eventEnv = require 'ff6.event-env'
			eventEnv.run(require 'ff6.event.airship'!.AirshipDeck)
		else
			yield()	-- wait one frame for btnp to stop
			local MapOptionsWindow = require 'window.mapoptions'
			MapOptionsWindow{client = self}
		end
	end

	if inAirship
	--or vehicle == 'chocobo'	-- or should I let chocobos jump?
	then
		if self:btn'a' then
			local airshipSpeed = 5 * walkSpeed
			ent.dirIndex = (dirIndexForName.up + math.round(view.destAngle / 90) - 1) & 3
			--[[
			local dir = dirForIndex![ent.dirIndex]
			newX += airshipSpeed * dir.x
			newY += airshipSpeed * dir.y
			--]]
			-- [[
			local dir = dirForIndex![ent.dirIndex]
			newX += airshipSpeed * math.cos(math.rad(view.destAngle))
			newY += airshipSpeed * math.sin(math.rad(view.destAngle))
			--]]
			walking = true
		end
	else
		if self:btnp'a' then
			ent.seq = nil
			local dir = dirForIndex![ent.dirIndex]
			for _,o in ipairs(stage.ents) do
-- some objs like floating text don't have standPos
if not o.standPos then
	print('got a bad standPos on:')
	print('index', _)
	for k,v in pairs(o) do
		print(k,v)
	end
end
				if not o.removeMe
				and not o.scriptDeleted
				and not o.hidden
				and (o.say or o.onAct)
				and o.standPos.x == ent.standPos.x + dir.x
				and o.standPos.y == ent.standPos.y + dir.y
				and (o.standPos.z == ent.standPos.z + dir.z
					or o.standPos.z == ent.standPos.z + dir.z + 1	-- check treasures on the tile above the one in front of you ... I guess this is how I will make treasures-in-barrels work ...
				)
				-- army-hidden means 'hide army from menu'
				-- but its characters right now are the unused ones, who should still be visible on world map
				-- does that mean you can still talk to them?
				-- when can't you?
				-- will the airship help me determine that?
				--and (not o.army or not o.army.hidden)
				-- NOTICE this blocks celes opera, where she's in party #7...
				-- so instead, only block our own party (i.e. followers)
				and o.army ~= self.army
				then
					if o.say then
						walking = false
						fork(|| do
							coroutine.yield()
							self:dialog(o.say)
						end)
					elseif o.onAct then
						--[[ TODO
						fork seems nice at first but
						imperial base, map 117, treasure you kick, hit , or leave
						that is a NPC on top of the treasure
						and the NPC has to run first
						- and "leave it" runs an object-script that stalls and turns your party to the side, so that upon next interaction-resolution you are no longer facing to the treasure chest.
						so to reproduce this we would have to fork *around* the loop-over-all-objects...
						--]]
						fork(|| do
							o:onAct(ent, self)
						end)
					end
				end
			end
		end
	end

	ent.seq = walking and 'walk' or nil

	if inAirship then
		if self:btn'b' then
			-- lower until near the ground
			if ent.pos.z > .5 then	-- can I use 'onground' flag here?
				ent.vel.z -= dt * 1
			else
				ent.pos.z = .5

				local tileProps = stage.getTileProps and stage:getTileProps(1, ent.standPos.x, ent.standPos.y)
				if tileProps then
					local airshipCanLand = 0 == 2 & tileProps
					local phoenixCave = 0 ~= 0x4000 & tileProps
					local kefkasTower = 0 ~= 0x8000 & tileProps
					if airshipCanLand or phoenixCave or kefkasTower then
						-- (same as 'x' at first)
						-- dismount all in party
						for _,e in ipairs(army.ents) do
							if e then
								e.vehicle = nil
								e.eventVehicle = nil
							end
						end
						local gameState = require 'ff6.gamestate'
						gameState.refreshViewForVehicle()

						-- position the airship wherever the leader is
						gameState.airship.hidden = false
						gameState.airship:moveToStage(stage, ent.standPos)

						-- see if we are landing on anything
						if phoenixCave then
							local eventEnv = require 'ff6.event-env'
							eventEnv.run(require 'ff6.event.phoenix-cave'!.EnterPhoenixCave)
						elseif kefkasTower then
							local eventEnv = require 'ff6.event-env'
							eventEnv.run(require 'ff6.event.kefkas-tower'!.EnterKefkasTower)
						end
					end
				end
			end
		end
	elseif vehicle == 'chocobo' then	-- or should I let chocobos jump?
		if self:btnp'b' then
			-- dismount all in party
			for _,e in ipairs(army.ents) do
				if e then
					e.vehicle = nil
					e.eventVehicle = nil
				end
			end
		end
	else
		if self:btnp'b' then
			if ent.onground then
				ent.jumpTime = time()
			end
		end
	end

	local flying = inAirship

	-- test horizontal movement first
	local ioldX, ioldY, ioldZ = math.floor(oldX), math.floor(oldY), math.floor(oldZ)
	local inewX, inewY, inewZ = math.floor(newX), math.floor(newY), math.floor(newZ)
	local inewStandZ = ent.standPos.z

	-- TODO move one dimension at a time, so we don't jump through diagonals?
	-- or should we walk back integration to find the dt of collision, more difficult...
	if walking then
		local stepHeight = .5 + epsilon
		local hitXY, hitZ

		for testZ=inewZ-1,inewZ+1 do
			-- for snes vanilla compat, let some tiles block everything above them.
			if not flying
			and stage.blocksMovement
			and stage:blocksMovement(inewX, inewY, testZ)
			then
				hitXY = true
			else
				-- horitontal movement
				-- if we touch a new block
				--if inewX ~= ioldX or inewY ~= ioldY
				--and stage:canStand(inewX, inewY, testZ)
				-- or we want to always test, in case we walk through a slope while on the same voxel
				-- then test its solid
				-- if it's solid then get its slope
				local z = stage:getSurfaceZ(newX, newY, testZ)
				if z then
					z += epsilon
					-- if our position in it is within stepHeight of the slope height at our new point
					-- then walk up the slope
					-- if we're above stepHeight then ignore
					-- if we're below stepHeight then block
--trace('oldZ', oldZ, 'newZ', newZ, 'planeZ', z)
					if newZ > z then
						-- we are over the slope, then we are fine
					elseif newZ > z - stepHeight then
						-- if we are beneath the slope then step up
						newZ = z
						inewStandZ = testZ
						hitZ = true
					else
						-- we are blocked
						-- TODO clip vel and slide along wall
						hitXY = true
					end
				else
					-- no plane means no collision and is fine
				end
			end
		end

		if hitXY then
			newX, newY, newZ = oldX, oldY, oldZ
			inewX, inewY, inewZ = ioldX, ioldY, ioldZ
		elseif hitZ then	-- same as no-hit except just know that newZ has changed
			ent.pos:set(newX, newY, newZ)
			oldX, oldY, oldZ = newX, newY, newZ
			ioldX, ioldY, ioldZ = inewX, inewY, inewZ
		else
			ent.pos:set(newX, newY, newZ)
			oldX, oldY, oldZ = newX, newY, newZ
			ioldX, ioldY, ioldZ = inewX, inewY, inewZ
		end
		ent.standPos:set(inewX, inewY, inewStandZ)
		ent:updateStageBBox()
		-- TODO this:?
		ent.onground = false
	end

	if not flying
	and ent.jumpTime
	then
		local jumpDuration = .0334
		local jumpAccel = 10 * dt
		if time() < ent.jumpTime + jumpDuration and self:btn'b' then
			ent.onground = false
			ent.vel.z += jumpAccel
		else
			ent.jumpTime = nil
		end
	end

	-- ok here's me doing falling, just for the client
	-- TODO this somewhere else and maybe for more things
	if flying or not ent.onground then
		local grav = -2 * dt
		if not flying then
			ent.vel.z += grav
		end
		ent.pos.z += ent.vel.z
		if flying then
			ent.vel.z *= .9
		end
		newZ = ent.pos.z
		inewZ = math.floor(ent.pos.z)
		if ent.pos.z < 0 then
			ent.pos.z = 0
			ent.vel.z = 0
			ent.onground = true
			ent.standPos:set(math.floor(ent.pos.x), math.floor(ent.pos.y), -1)
		else
			for testZ = inewZ-1, inewZ+1 do
				local z = stage:getSurfaceZ(ent.pos.x, ent.pos.y, testZ)
				if z then
					z += epsilon
					if ent.pos.z < z then
						ent.pos.z = z
						ent.vel.z = 0
						ent.standPos:set(inewX, inewY, testZ)
						ent.onground = true
					end
				end
			end
		end
	end

	if inAirship then
		local dx = 0
		if self:btn'left' then dx = -1
		elseif self:btn'right' then dx = 1
		end
		local dy = 0
		if self:btn'up' then dy = -1
		elseif self:btn'down' then dy = 1
		end
		if dx == 0 and dy == 0 then
			ent.seq = 'back'
		end
		if dy < 0 then
			if dx < 0 then
				ent.seq = 'ul'
			elseif dx > 0 then
				ent.seq = 'ur'
			else
				ent.seq = 'u'
			end
		elseif dy > 0 then
			if dx < 0 then
				ent.seq = 'dl'
			elseif dx > 0 then
				ent.seq = 'dr'
			else
				ent.seq = 'd'
			end
		else
			if dx < 0 then
				ent.seq = 'l'
			elseif dx > 0 then
				ent.seq = 'r'
			else
				ent.seq = 'back'
			end
		end
	end

	-- handle map transitions here
	-- see if we walked outside the stage
	if not ent.battle
	and (
		math.floor(ent.lastpos.x) ~= math.floor(ent.pos.x)
		or math.floor(ent.lastpos.y) ~= math.floor(ent.pos.y)
		or math.floor(ent.lastpos.z) ~= math.floor(ent.pos.z)
	) then
		-- check for battles
		if stage.onClientStep then
			stage:onClientStep(ent)
		end
		-- clear our 'has stepped' flag
		if scene.onClientStep then
			scene:onClientStep(ent)
		end

--[[ show 2D/3D movement of client only
if debugDraw2D3D then
	local vec3 = require 'vec.vec3'
	local v = ent.pos:clone():floor()
	print('new pos', v)
	local c = vec3(stage:_3Dto2D(v:unpack()))
	print('new 3D->2D pos', c)
	local d = vec3(stage:_2Dto3D(c:unpack()))
	print('new 3D->2D->3D pos', d)
end
--]]
	end

	if not ent.battle
	and stage.onClientExitBorder
	and (ent.standPos.x < 0
		or ent.standPos.y < 0
		or ent.standPos.x >= stage.size.x
		or ent.standPos.y >= stage.size.y
	) then
		stage:onClientExitBorder(ent)
	end

	ent.lastpos:set(ent.pos:unpack())
end

-- TODO what about client.stage?
-- but this is only used with battle windows,
-- and battle requires all ents to be in armies
Client.getStage = |:| self.army.leader.stage

-- call this after setting client.sage
Client.refreshStage = |:, stage|do
	-- instead do it here
	-- "stage:onClientLoad(client)" or something:
	self.drawBackground = stage.drawBackground

	-- or maybe set it to the stage and poke it every frame?
	if stage.voxelmapCullSideFlags then
		poke(ramaddr'voxelmapCullSideFlags', stage.voxelmapCullSideFlags)
	end

	-- reset encounter counter
	self.encounterStepCounter = 0

	-- refresh all clients on all stages
	require 'stages'.refreshClients()
end

Client.render = |:|do
	local view = self.view

	matident()
	matident(1)
	matident(2)

	local screenWidth, screenHeight = peekw(ramaddr'screenWidth'), peekw(ramaddr'screenHeight')
	matortho(0, screenWidth, screenHeight, 0)

	-- TODO scene ... scene will be for scripted sequences?  for act-scene play format?
	-- what about when the client is in control and they are moving between stages?
	-- should the scene's .stage be updated?
	if self.drawBackground then
		self:drawBackground(screenWidth, screenHeight)
	end

	-- turn on lighting for view setup & drawing the illuminated scene.
	-- now our next viewMatrix is our permanent viewMatrix for lighting for the rest of this scene.
	poke(ramaddr'HD2DFlags', HD2DFlags)

	-- make sure to cls(nil, true) aka cls-depth, inside your HD2DFlags block, so that we clear the lightmap depth as well.
	cls(nil, true)

	local clientEnt = self.army.currentEnt or self.army.leader
	local stage = clientEnt and clientEnt.stage
		or self.stage
		or (scene and scene.stage)	-- should I use scene.stage?

	if not view.manual
	and clientEnt
	then
		view.destCenter:set(clientEnt.pos)
	end
	view:setup()

	-- NOTE TO SELF, try to setup all the lights before doing any geometry rendering...
	-- otherwise the light matrices will be off by one frame (right?)

	--updateLightsThisFrame = 0 == 0x1f & peekl(ramaddr'romUpdateCounter')
	updateLightsThisFrame = true

	Lights:beginFrame()

	local useSunlight = true
	local useTorch
	if stage then
		useSunlight = stage.useSunlight
		useTorch = stage.useTorch
	end

	-- daytime?
	if useSunlight then
		local sunx = view.center.x + 10 * math.sin(math.rad(Lights.sunlight.pitch)) * math.cos(math.rad(Lights.sunlight.yaw))
		local suny = view.center.y + 10 * math.sin(math.rad(Lights.sunlight.pitch)) * math.sin(math.rad(Lights.sunlight.yaw))
		local sunz = view.center.z + 10 * math.cos(math.rad(Lights.sunlight.pitch))
		Lights.sunlight.znear = -4
		Lights.sunlight.zfar = 30
		-- [[
		Lights:makeSunLight(64, sunx, suny, sunz)
		--]]
		--[[ can I get CSR to work?
		-- somehow this is looking worse...
		local addr1 = Lights:makeSunLight(64, sunx, suny, sunz)
--		local dist2 = 16+32
		local addr2 = Lights:makeSunLight(256, sunx, suny, sunz)
--			view.center.x + view.fwdx * dist2,
--			view.center.y + view.fwdy * dist2,
--			view.center.z) -- + view.fwdz * dist2)
--		local dist3 = 16+32*2+64
		local addr3 = Lights:makeSunLight(1024, sunx, suny, sunz)
--			view.center.x + view.fwdx * dist3,
--			view.center.y + view.fwdy * dist3,
--			view.center.z) -- + view.fwdz * dist3)
		-- tell CSR to skip past the batch upon hit
		pokew(addr1 + Lights.lightHitIncIndexOffset, 2)
		pokew(addr2 + Lights.lightHitIncIndexOffset, 1)
		--pokew(addr3 + Lights.lightHitIncIndexOffset, 0)
		--]]
	else
-- [[ spotlight/torchlight on main client only
		if useTorch == 2 then
			Lights.makeSpotLight(
				-- pos
				clientEnt.pos.x - 2 * view.fwdx,
				clientEnt.pos.y - 2 * view.fwdy,
				clientEnt.pos.z + 1,
				view.angle - 90,	-- yaw angle
				-30,				-- pitch angle
				60,					-- spotlight outer angle & frustum FOV angle
				30					-- spotlight inner angle
			)
		elseif useTorch then
			Lights.makePointLight(
				-- pos
				clientEnt.pos.x - view.fwdx,
				clientEnt.pos.y - view.fwdy,
				clientEnt.pos.z + 1
			)
		end
--]]
	end

	poke(ramaddr'cullFace', useCullFace)

	if stage and not hideVoxelMap then
		stage:draw(self)
	end

	poke(ramaddr'cullFace', 0)

	if stage then
		for _,ent in ipairs(stage.ents) do
			ent:draw(self)

			--[[ spotlight on any ent you have
			if not useSunlight then
				if useTorch == 2 then
					Lights.makeSpotLight(
						-- pos
						ent.pos.x - 2 * view.fwdx,
						ent.pos.y - 2 * view.fwdy,
						ent.pos.z + 2,
						view.angle - 90,	-- yaw angle
						-60,				-- pitch angle
						60,					-- spotlight outer angle & frustum FOV angle
						20					-- spotlight inner angle
					)
				elseif not useTorch then
					-- nothing
				else -- 1 or non-nil
					-- [=[ cube sides
					Lights.makePointLight(
						-- pos
						ent.pos.x - view.fwdx,
						ent.pos.y - view.fwdy,
						ent.pos.z + 1
					)
					--]=]
					--[=[ tetrahedron sides
					Lights.makePointLightTetrahedron(
						-- pos
						ent.pos.x - view.fwdx,
						ent.pos.y - view.fwdy,
						ent.pos.z + 1
					)
					--]=]
				end
			end
			--]]
		end
	end

	self.drawThreads:update()

	-- [[ draw stage water here if needed
	if stage and stage.waterLevel then
		-- ok TODO draw water
		-- how to tile a single tile
		-- I could draw n^2 of them individually ...
		-- or I could reserve a whole separate tilemap for the water pic, tiled
		-- or I could (better) use a brush
		-- or I could (for now) just draw a blue rectangle
		matpush()
		mattrans(0, 0, stage.waterLevel)
		blend(1)
		rect(0, 0, stage.size.x, stage.size.y, colors.blue)
		matpop()
	end
	--]]

	blend(-1)

	if not updateLightsThisFrame then
		-- not updating the lights?  then set all light flags to just enabled-for-calculations (clearing the update-depth-texture flag)
		--local LightEnabledFlags_updateDepthTex = 2
		local LightEnabledFlags_updateCalcs = 2
		for i=0,Lights.count-1 do
			local lightAddr = Lights.lightsAddr + i * Lights.lightStructSize
			poke(lightAddr + Lights.lightEnabledOffset, LightEnabledFlags_updateCalcs)
		end
	end

	Lights:endFrame()	-- write out light count for flushHD2D to use

	poke(ramaddr'cullFace', 0)
	poke(ramaddr'HD2DFlags', HD2DFlags)

	if useFlushHD2D then
		flushHD2D()

		-- lighting done, turn it back off so the menu rendering doesn't mess with it.
		poke(ramaddr'HD2DFlags', 0)
	end	-- call flush before clearing HD2D flags

	-- should we store battles in stage?
	-- should we draw battle borders at all?
	-- should we someday enforce battle borders?

	local winstack = self.army and self.army.winstack
	for _,win in ipairs(winstack) do
		if win.draw3D then
			win:draw3D(self)
		end
	end

	cls(nil, true)

-- [[ update menus.
-- TODO
-- shadows dont like menu cuz clearing the dpeth for menu rendering also clears shadows
-- also, resetting the matrices mean that they are bad during the final pass
-- i'll try to save the viewMat during triBuf draws ... or at the first triBuf draw when lighting is enabled ...

	matident()
	matident(1)
	matident(2)
	matortho(0, UI.size.x * 8, UI.size.y * 8, 0)

	-- hmm hack for ff6 script fade at the moment...
	if scene and scene.preDrawUI then scene:preDrawUI(client) end

	for _,win in ipairs(winstack) do
		if win.draw then
			win:draw()
		end
	end
	if #winstack > 0 then
		local mx, my = mouse()
		local sx, sy = getScreenSize()
		local x = mx / sx * UI.size.x
		local y = my / sy * UI.size.y
		text('\132', 8 * x, 8 * y, colors.white, colors.clear)
	end
--]]

-- [[ hack for showing party / script state
	if key'p' then
		local x, y = 0, 0
		local newline = ||do
			x = 0
			y += 8
		end
		local txt = |s|do
			if x + 8 * #s > 8*60 then
				newline()
			end
			text(s, x, y, colors.white, colors.clear, 1, 1)
			x += 8 * #s
		end
		txt'canTurnCamera=' txt(tostring(self.canTurnCamera)) newline()
		txt'canControlLeader=' txt(tostring(self.canControlLeader)) newline()
		txt'view.manual=' txt(tostring(self.view and self.view.manual)) newline()
		local gameState = require 'ff6.gamestate'
		txt'userControl=' txt(tostring(gameState.userControl)) newline()
		txt'screenLocked=' txt(tostring(gameState.screenLocked)) newline()
		txt'curParty=' txt(tostring((self.armies:findi(self.army)))) newline()
		if gameState.eventPartyCharIndexes then
			txt'activeParty={'
			local sep = ''
			for _,i in ipairs(gameState.eventPartyCharIndexes) do
				txt(sep)
				sep = ', '
				txt'#'
				txt(tostring(i))
			end
			txt'}'
			newline()
		end
		local checkent=|ent|do
			if gameState.view == ent then
				txt'view'
			else
				local charIndex = self.ents:findi(ent)
				if charIndex then
					txt'#'
					txt(tostring(charIndex-1))
				else
					txt'???'
				end
			end
			if ent.solid then
				txt' so'
			end
			if ent.hidden then
				txt' hi'
			end
			if ent.scriptDeleted then
				txt' de'
			end
		end
		for i,army in ipairs(self.armies) do
			txt(('army[%d] = {'):format(i))
			local sep = ''
			for j,ent in ipairs(army.ents) do
				txt(sep)
				sep = ', '
				if ent then checkent(ent) end
			end
			txt'}'
			newline()
		end
		for i=1,18 do
			checkent(self.ents[i])
			txt', '
			if i % 4 == 0 then newline() end
		end

		if clientEnt
		and stage.getTileProps
		and stage.originalIndex
		and stage.originalIndex > 3	-- TODO make another one for world props, but they are a different set of flags
		then
			for layer=1,2 do
				local tileProps = stage:getTileProps(layer, clientEnt.standPos.x, clientEnt.standPos.y)
				if tileProps then
					newline()
					txt(('layer=%d'):format(layer))
					txt((' tileProps=%04x'):format(tileProps))
					if tileProps == 7 then
						txt' thruTile'
					elseif tileProps == 0xfff7 then
						txt' impassible'
					else
						txt((' zLevel=%d'):format(tileProps&7))
						if 0 ~= 8 & tileProps then txt' topPrio' end
						if 0 ~= 0x10 & tileProps then txt' botPrio' end
						if 0 ~= 0x20 & tileProps then txt' door' end
						if 0 ~= 0x40 & tileProps then txt' stairUR' end
						if 0 ~= 0x80 & tileProps then txt' stairUL' end
						if 0 ~= 0x100 & tileProps then txt' passR' end
						if 0 ~= 0x200 & tileProps then txt' passL' end
						if 0 ~= 0x400 & tileProps then txt' passD' end
						if 0 ~= 0x800 & tileProps then txt' passU' end
						if 0 ~= 0x1000 & tileProps then txt' unk14' end
						if 0 ~= 0x2000 & tileProps then txt' unk15' end
						if 0 ~= 0x4000 & tileProps then txt' ladder' end
						if 0 ~= 0x8000 & tileProps then txt' passNPC' end
					end
				end
			end
		end
	end
--]]

	-- end of update, after GUI, turn on DoF and HDR so the post pass will apply it (to everything except the GUI)
	-- not needed anymore, only needs to be set before calling flushHD2D()
	--poke(ramaddr'HD2DFlags', HD2DFlags_lightingCastShadows | HD2DFlags_useDoF | HD2DFlags_useHDR)
	--poke(ramaddr'HD2DFlags', HD2DFlags)
end

Client.closeAllWindows = |:|do
	for _,army in ipairs(self.armies) do
		army:closeAllWindows()
	end
end

-- add save/load functions...
require 'save'(Client)

return Client
