local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local box2 = require 'vec.box2'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Lights = require 'numo9.lights'
local Player = require 'player'
local jobs = require 'jobs'
local View = require 'view'
local Threads = require 'ext.threads'
local threads = require 'util'.threads
local fork = require 'util'.fork
local join = require 'util'.join
local colors = require 'util'.colors
local dirIndexForName = require 'util'.dirIndexForName
local dirForIndex = require 'util'.dirForIndex
local Battle = require 'battle'	-- for Battle.battles


-- global for console's sake but  meh
useCullFace = true

local epsilon = 1e-7


-- divide 8 cuz font size is 8
local UI=class()
UI.size = vec2(60, 34)	-- later use aspect ratio
UI.bbox=box2(1, UI.size)
--	center=(UI.size/2):ceil(),
-- used for both game and ui
UI.drawWindow=|:,b|do
	local bmin = b.min
	local bmax = b.max
	drawbrush(
		1,								-- brush #
		8*(bmin.x-.5), 8*(bmin.y-.5),	-- screen pos
		math.max(2, bmax.x - bmin.x),	-- tiles wide
		math.max(2, bmax.y - bmin.y),	-- tiles high
		nil,							-- orientation
		nil,							-- draw16x16
		8)								-- sheetBlobIndex
end
local ui=UI()


-- used a lot by the window system
local drawJob = |job, x,y, seq|do
	if not job then return end
	local frame = animGetFrame(
		anims[job.sprite],
		seq or 'stand',
		nil,
		90
	)
	if not frame then return end

	local palette = job.palette or 0
	local paletteOffset = job.paletteOffset or 0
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


local Client = class()
Client.maxArmySize = 4	-- terminology ... this should be 'group' or 'team' or 'party' or idk...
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
	args.finally?()
end

WindowLine = class()
WindowLine.text = ''
WindowLine.init = |:,args|do
	if type(args) == 'string' then args = {text = args} end
	self.text = args.text
	self.cantSelect = args.cantSelect		-- true <-> cursor skips this line
	self.onMove = args.onMove				-- callback <-> on up/down, call this
	self.onDraw = args.onDraw				-- callback ....
	self.onSelect = args.onSelect			-- callback <-> on pressing 'a' on this line
	self.disabled = args.disabled			-- callback <-> if 'true', shows grey and can't 'a' on this line (but still can select hmm....)
--trace('WindowLine', self.text, self.cantSelect, self.onSelect, self.disabled)
end

Window = class()
Window.canCancel = true	-- override with args canCancel=false

--[[
args:
	lines = lines to show.
		lines[i] = string for text, or args for WindowLine ctor above.
		TODO just use [i] for the lines
	a lot more, eventually all fields
--]]
Window.init = |:,args|do
	args ??= {}

	self.client = args!.client
	self.client.winstack:insert(self)

	-- if the caller gave us a client, store the army ...
	-- TODO ArmyWindow does this for a dif army, so don't do this.
	self.army = self.client?.army
	-- if the caller wants us to hold it ...
	self.ent = args.ent

	self.fixed = args.fixed
	self.currentLine = args.currentLine or 1
	self.firstLine = 1	-- for scrolling
	self.pos = args.pos
		and args.pos:clone()
		or (vec2() + (1 + #self.client.winstack))
	self.size = (args.size or vec2(1,1)):clone()
	self.canCancel = args.canCancel
	self.update = args.update
	self.draw = args.draw
	self.draw3D = args.draw3D
	self.ok = args.ok
	self.cancel = args.cancel
	self.transparent = args.transparent
	self.hidden = args.hidden
	self.noInteraction = args.noInteraction	-- hides >, disables arrow input
	self.hideCursor = args.hideCursor		-- hides > only
	self:refreshBorder()
	self:setLines(args.lines or {})

	-- start off any line:onMove()
	self:moveCursor(0)
end
Window.setPos = |:,pos|do
	self.pos:set(assert(pos))
	self:refreshBorder()
end
Window.refreshBorder = |:|do
	self.border = box2(self.pos, self.pos + self.size - 1)
end
Window.setLines = |:,lines|do
--trace('setLines', table.unpack(lines))
	self.lines = table.map(lines, |line|((WindowLine(line))))
	self.textWidth = 0
	self.selectableLines = table()
	for index,line in ipairs(self.lines) do
		self.textWidth = math.max(self.textWidth, #line.text)
		line.row = index
		if not line.cantSelect then
			self.selectableLines:insert(line)
		end
	end
	if not self.fixed then
		self.size = (vec2(self.textWidth + 1, #self.lines) + 2):clamp(ui.bbox)
		self:refreshBorder()
	end
end
Window.update = |:|do
	if self.hidden then return end
	if self.noInteraction then return end

	if self.client:btnp'up' then
		self:moveCursor(-1)
		return true
	elseif self.client:btnp'down' then
		self:moveCursor(1)
		return true
	elseif self.client:btnp'a' then
		self:ok()
		return true
	elseif self.client:btnp'b' then
		self:cancel()
		return true
	elseif self.client:btnp'x' then
		self?:onMenu()
		return true
	end

	-- if a menu option became disabled ... advance
	local line = self.selectableLines[self.currentLine]
	if line and line?:disabled() then
		self:moveCursor(0)
	end
end
Window.cancel = |:| do
	if self.canCancel then
		self:close()
	end
end
Window.close = |:| do
	self.closed = true
	self.client.winstack:removeObject(self)
end
Window.moveCursor = |:,step|do
	if #self.selectableLines == 0 then
		self.currentLine = 1
		return
	end

	local line
	local startLine = self.currentLine
	repeat
		self.currentLine = (self.currentLine - 1 + step) % #self.selectableLines + 1
		line = self.selectableLines[self.currentLine]

		-- TODO hmm if a window is bigger than the screen, hmm
		-- we will also need to setSize
		-- and if we're setting size by lines and lines overflows window,
		--  we should position the window up ....
		local visibleLines = ui.size.y - self.pos.y - 2

		local row = line.row
		if row < self.firstLine then
			self.firstLine = row
		elseif row > self.firstLine + visibleLines then
			self.firstLine = math.max(1, row - visibleLines)
		end

		-- if we got a moveCursor(0) to refresh disabled, then cycle fwd if it's disabled:
		if step == 0 then step = 1 end
	until not line?:disabled()
	or self.currentLine == startLine

	line.onMove?()
end
Window.ok = |:|do
	if #self.selectableLines > 0 then
		self.currentLine = (self.currentLine - 1) % #self.selectableLines + 1
		local line = self.selectableLines[self.currentLine]
		if not line.disabled?() then
			line.onSelect?(self)
		end
	end
end
Window.draw = |:|do
	if self.hidden then return end
	if self.transparent then
		blend(0)	-- add
		--blend(1)	-- avg
	end
	ui:drawWindow(self.border)
	local box = box2(self.border.min+1, self.border.max-1)
	local cursor = box.min - 1
	-- TODO some (more) and (less) display
	local i = math.max(1, self.firstLine)
	while
	--cursor.y < self.border.max.y and
	i <= #self.lines
	do
		local line = self.lines[i]
		local disabled
		if line.disabled then
			disabled = line:disabled()
		end
		local lhs
		local sel = line == self.selectableLines[self.currentLine]
		if not (self.noInteraction or self.hideCursor) and sel then
			text('>', cursor.x * 8, cursor.y * 8, colors.white, colors.clear)
		end
		local x, y = (cursor.x + 1) * 8, cursor.y * 8
		text(line.text, x, y, disabled and colors.grey or colors.white, colors.clear)
		line?:onDraw(x,y, sel)
		cursor.y += 1
		i += 1
	end
	if self.transparent then
		blend(-1)
	end
end
Window.doModal = |:| do	-- :run() or nah?
	-- modal wait for close
	while not self.closed do
		yield()
	end
end

DoneWindow = Window:subclass()
DoneWindow.refresh = |:,text|do
	self:setLines{text}
end

local shorthandStat = {
	level = 'Lv. ',
	exp = 'Exp.',
	hpMax = 'HP  ',
	mpMax = 'MP  ',
	speed = 'Spd.',
	physPower = 'Atk.',
	physDefense = 'Def.',
	hitChance = 'Hit%',
	physEvade = 'Ev.%',
}
Client.StatWindow = Window:subclass()
Client.StatWindow.init = |:, args| do
	Client.StatWindow.super.init(self, args)
	self.pos.x = UI.size.x / 2
	self.size.x = UI.size.x / 2
	self:refreshBorder()
	self:refresh()
end
Client.StatWindow.noInteraction = true
Client.StatWindow.refresh = |:, field, equip|do
	local ent = self.ent
	if not ent then return end
	local recordStats = |dest|do
		local stats = table()
		if ent.statFields then
			for _,field in ipairs(ent.statFields) do
				stats[field] = ent:stat(field)
			end
		end
		return stats
	end
	local currentStats = recordStats()
	local equipStats
	if field then
		local lastEquip = ent[field]
		ent[field] = equip
		equipStats = recordStats()
		ent[field] = lastEquip
	end

	local lines = table()
	lines:insert(ent.name)
	if ent.statFields then
		for _,field in ipairs(ent.statFields) do
			if field ~= 'hp'
			and field ~= 'mp'
			then
				local fieldName = shorthandStat[field]or field
				local value = currentStats[field]
				if equipStats and equipStats[field] then
					local dif = equipStats[field] - currentStats[field]
					if dif ~= 0 then
						local sign = dif>0 and'+'or''
						value = '('..sign..dif..')'
					end
				end
				--if self.client.army.battle then
					if field == 'hpMax' then
						value = ent.hp..'/'..value
					elseif field == 'mpMax' then
						value = ent.mp..'/'..value
					end
				--end
				local s = fieldName..' '..value
				lines:insert(s)
			end
		end
	end

	local gold = self.client.player.gold
	if gold then
		lines:insert('gold '..tostring(gold))
	end

	self:setLines(lines)

	self.pos.x = UI.size.x / 2
	self.size.x = UI.size.x / 2
	self:refreshBorder()
end

local equipFieldIcons = {
	equipLHand = '\132',
	equipRHand = '\141',
	equipBody = '\143',
	equipHead = '\142',
	equipRelic1 = '\146',
	equipRelic2 = '\146',
	equipEsper = '\147',
}

Client.EquipFieldWindow = Window:subclass()
Client.EquipFieldWindow.init = |:, args| do
	Client.EquipFieldWindow.super.init(self, args)
	self.statWin = args.statWin
	self:refresh()	-- TODO always on init
end
Client.EquipFieldWindow.refresh = |:|do
	local client = self.client
	local ent = self.ent
	local lines = table()
	local width = 0
	for _,equipField in ipairs(ent.equipFields) do
		local fieldName = equipFieldIcons[equipField] or equipField
		width = math.max(width, #fieldName)
	end
	for _,equipField in ipairs(ent.equipFields) do
		local fieldName = equipFieldIcons[equipField] or equipField
		local s = (' '):rep(width - #fieldName)..fieldName..': '
		local equip = ent[equipField]
		if equip then
			s ..= equip.name
		else
			s ..= '[Empty]'
		end
		lines:insert{
			text = s,
			onSelect = ||do
				Client.ChooseEquipItemWindow{
					client = client,
					ent = ent,
					equipField = equipField,
					equipFieldWindow = self,
					statWin = self.statWin,
					pos = vec2(math.floor(ui.size.x / 2), 1),
				}
			end,
		}
	end
	self:setLines(lines)
end


-- used by army.lua
-- has to be a subclass for detection's sake
-- TODO maybe just do a popup whe its your turn, no need to keep this window around forever
Client.BattleWindow = Window:subclass()
Client.BattleWindow.init = |:, args| do
	Client.BattleWindow.super.init(self, args)
	self:refresh()
end
Client.BattleWindow.refresh = |:|do
	local client = self.client
	local view = client.view
	local army = client.army
	local currentEnt = army.currentEnt or army.leader	-- TODO on army init this is called when currentEnt doesn't yet exist
	local stage = currentEnt.stage
	local battle = client.army?.battle
	local lines = table()

	-- TODO in the original this isn't reached, why is it now?
	if not currentEnt
	or not battle
	or battle.currentEnt ~= currentEnt
	then
		self.currentLine = 1
		self:setLines(lines)
		self.hidden = true
		return
	end
	self.hidden = false


	-- [[ if we're here then its our turn
	-- so popup an extra indicator window on the lower corner that shows the current unit and its HP and MP and other useful things
	-- like a concise stats window
	if self.conciseStatsWin then
		self.conciseStatsWin:close()
	end
	self.conciseStatsWin = Window{
		client = client,
		noInteraction = true,
		pos = UI.size - vec2(10, 4),
		lines = {
			-- remember when you had to cast 'Scan' to see this ...
			' '..currentEnt.name,
			' '..currentEnt.hp..'/'..currentEnt.hpMax,
			' '..currentEnt.mp..'/'..currentEnt.mpMax,
		},
		draw = |:| do
			Window.draw(self)
			-- add on our char here
			drawJob(
				currentEnt.job,
				8 * (self.pos.x),
				8 * (self.pos.y)
			)
		end,
	}
	--]]


	lines:insert{
		text = 'Move',
		disabled = || self.runningSkill or currentEnt.movesLeft == 0,
		onSelect = || BattleMoveWindow{
			client = client,
			ent = currentEnt,
		},
	}

	-- TODO here 'Act' or insert its sub-actions here:
	local addedSoFar = table()
	local addSkill = |skill| do
		if not skill then return end
		if addedSoFar:find(skill) then return end
		addedSoFar:insert(skill)
		lines:insert{
			text = skill.name,
			disabled = || self.runningSkill or currentEnt.acted,
			onSelect = || do

				-- while running a skill, disable all menus
				self.runningSkill = true
				self:refresh()

				skill:onClick{
					client = client,
					battle = client.army.battle,
					ent = currentEnt,

					-- subskill-selection cancel?
					-- TODO not working...
					cancel = ||do
						self.runningSkill = false
						self:refresh()
					end,

					-- comes from skill:onClick
					doSkill = |args|do
						-- ironically this is just forwarded anways so... its in the scope above us.
						args = table(args):setmetatable(nil)
						local cancel = args.cancel
						args.cancel = nil
						args.ent = currentEnt
						args.skill = skill	-- why isnt this saved?

						-- HERE clientBattleCurrentEntCalcActionRangeTiles
						-- TODO pass it subskill, prompt client to choose that from a list if its availabe.
						-- on cancel do cancel
						-- on done do done
						local rangeTiles, areaGenerator, color = skill:getEntTargettingInfo(args)

						-- done already?
						client:pickTile{
							tiles = rangeTiles,
							--[==[
							tile = currentEnt.standPos,
							-- wait is this just the highlight around the targetted tile to show its effect before the 'ok/cancel' ?
							areaGenerator = skill:getAreaGenerator{
								battle = battle,
								ent = currentEnt,
							},
							--]==]
							ok = |win, tile|do
--trace('pickTile result', tile)

								-- forward all from doSkill
								args = table(args):setmetatable(nil)
								args.tile = tile

								-- TODO this was Battle:currentEntPerformAction
								-- which then called Battle:entPerformActionInMenu
								-- which then called Battle:entPerformActionNewThread
								fork(||do
									-- which then called Battle:entPerformAction .. which I renamed to Battle:performSkill
									-- which then called netcom battleCurrentEntPerformedAction

									-- have a unit act via a skill object
									battle:performSkill(args)

									-- end turn?
									-- refresh window?
									-- idk?
									-- just close window?
									-- block thread while animations run?

									currentEnt.acted = true

									-- while running a skill, disable all menus
									self.runningSkill = false
									self:refresh()

									if not battle:entCanContinueTurn(currentEnt) then
										battle:endTurn()
										return
									end
								end)
							end,
							cancel = |...|do

								-- while running a skill, disable all menus
								self.runningSkill = false
								self:refresh()

								return cancel?(...)
							end,
						}
					end,
				}
			end,
		}
	end

	if currentEnt.magitech then
		addSkill(skills.MagiTech)
		addSkill(skills.Item)
	else
		addSkill(skills.Fight)

		-- should everyone get Item?
		addSkill(skills.Item)

		for _,skill in ipairs(battle:entGetPotentialActions(currentEnt)) do
			addSkill(skill)
		end
	end

--[[ TODO pick up ... move-find ... always enabled?
-- (note to self, this is done in battleent.lua)
	local getEnt
	for _,ent in ipairs(stage:entsAtPos(currentEnt.standPos:unpack())) do
		if ent.touch then
			getEnt = true
			break
		end
	end
	if getEnt then
		lines:insert{
			text = 'Pick Up',
			onSelect = ||do
				for _,ent in ipairs(stage:entsAtPos(currentEnt.standPos:unpack())) do
					if ent.touch then
						currentEnt.movesLeft = 0
						ent:touch(currentEnt)
					end
				end
			end,
		}
	end
--]]
	lines:insert{
		text = 'Done',
		disabled = || self.runningSkill,
		onSelect = || do
			fork(||do
				Window{
					client = client,
					lines = {'Choose Direction'},
					update = |win|do
						--[[ THIS DOESNT WORK BECAUSE MY BUTTON DIR ORDER IS RIGHT DOWN LEFT UP
						-- TO COINCIDE WITH ROTATIONS OF A Y-DOWN COORDINATE SYSTEM
						-- I AM ALREADY STICKING WITH THAT Y-DOWN CONVENTION
						for dirIndex=0,3 do
							if client:btnp(dirIndex) then
								currentEnt.dirIndex = (dirIndex + math.round(view.destAngle / 90) - 1) & 3
							end
						end
						--]]
						-- [[
						for dirIndex=0,3 do
							if client:btnp(dirNameForIndex[dirIndex]) then
								currentEnt.dirIndex = (dirIndex + math.round(view.destAngle / 90) - 1) & 3
							end
						end
						--]]

						if client:btnp'b' then
							-- on cancel, just leave?
							-- or should this be 'cancel' the done and go back to turn choice?
							win:close()
						end
						if client:btnp'a' then
							win:close()
						end
					end,
					draw3D = |win| do
						-- why isn't this working.
						-- TODO LIGHTING IS DISABLED, SO WHY IS THE LIGHTMAP DISPLAYING DURING THIS DRAW OPERATION?
						-- this is affecting the lightmap for some reason
						-- maybe lightmap rendering isnt using model matrix?
						matpush()
						mattrans(currentEnt.pos:unpack())
						matscale(view.spriteZoomScale, view.spriteZoomScale, view.spriteZoomScale)

						matrot(math.rad(90 * currentEnt.dirIndex), 0, 0, 1)
						mattrans(0, -.25, 2)
						matscale(1/8, 1/8, 1/8)
						--text('\xe0', colors.white)
						drawTextWithBorder'\xe0'
						--rect(0, 0, 8, 8, colors.white)
						matpop()
					end,
				}:doModal()

				client.army.battle:endTurn()
			end)
		end,
	}
	lines:insert{
		text = 'Party',
		disabled = || self.runningSkill,
		onSelect = || Client.PartyWindow{client = client},
	}
	lines:insert{
		text = 'Inspect',
		disabled = || self.runningSkill,
		onSelect = || Client.InspectTileWindow{
			client = client,
			cursorPos = self.army.leader.standPos,
		},
	}
	lines:insert{
		text = 'Zoom',
		onSelect = || do
			view.zoomed = not view.zoomed
		end,
	}
	self:setLines(lines)
end
-- don't allow cancel
Client.BattleWindow.cancel = |:|do end
-- on close also close
Client.BattleWindow.close = |:,...|do
	if self.conciseStatsWin then
		self.conciseStatsWin:close()
	end
	return Client.BattleWindow.super.close(self, ...)
end


-- expects input to be integer'd
hiliteTileSurface = |stage, x,y,z, color| do
	color = color or colors.white
	local a,b,c,d = stage:getBlockSurfacePlane(x,y,z)
	if not a then
		-- default to z+ plane ...
		-- ... but this is only hit for empty tiles right? in that case ... ?
		a,b,c,d = 0,0,1,-.5
	end
	-- a x + b y + c z + d = 0
	-- z = -(a x + b y + d) / c
	local zLL = -(a * -.5 + b * -.5 + d) / c
	local zRL = -(a *  .5 + b * -.5 + d) / c
	local zLR = -(a * -.5 + b *  .5 + d) / c
	local zRR = -(a *  .5 + b *  .5 + d) / c

	tri3d(
		x + 0, y + 0, z + .5 + zLL + 1e-2,
		x + 1, y + 0, z + .5 + zRL + 1e-2,
		x + 1, y + 1, z + .5 + zRR + 1e-2, color)
	tri3d(
		x + 1, y + 1, z + .5 + zRR + 1e-2,
		x + 0, y + 1, z + .5 + zLR + 1e-2,
		x + 0, y + 0, z + .5 + zLL + 1e-2, color)

	line3d(
		x    , y    , z + .5 + zLL + 1e-2,
		x + 1, y    , z + .5 + zRL + 1e-2, color, 2)
	line3d(
		x + 1, y    , z + .5 + zRL + 1e-2,
		x + 1, y + 1, z + .5 + zRR + 1e-2, color, 2)
	line3d(
		x + 1, y + 1, z + .5 + zRR + 1e-2,
		x    , y + 1, z + .5 + zLR + 1e-2, color, 2)
	line3d(
		x    , y + 1, z + .5 + zLR + 1e-2,
		x    , y    , z + .5 + zLL + 1e-2, color, 2)
end

--[[
TODO should .ent be required?
	its only used for .cursorPos ... and it is used in subclasses

window just that captures input, but doesn't draw
have it calc / display highlight tiles upon ctor
--]]
local TileWindow = Window:subclass()
TileWindow.init = |:,args|do
	TileWindow.super.init(self, args)
	self.hidden = true

	self.cursorPos = (args.cursorPos or self!.ent.standPos):clone()

	-- override anything
	if args then
		for k,v in pairs(args) do
			self[k] = v
		end
	end

	self?:onMove()
end
TileWindow.update = |:|do
	local client = self.client
	if client:btnp'a' then
		self?:chooseTile()
		return true
	end
	if client:btnp'b' then
		self:cancel()
		return true
	end
	local stage = client:getStage()
	for _,dirname in ipairs{'up', 'down', 'left', 'right'} do
		if client:btnp(dirname) then

			local view = client.view
			local dirIndex = (dirIndexForName[dirname] + math.round(view.destAngle / 90) - 1) & 3
			self.cursorPos += dirForIndex![dirIndex]
			if self.cursorPos.x >= 0
			and self.cursorPos.x < stage.size.x
			and self.cursorPos.y >= 0
			and self.cursorPos.y < stage.size.y
			then
				-- move down until solid
				while self.cursorPos.z > 0 do
					local blockType = stage:getBlockType(self.cursorPos:unpack())
					if blockType and not blockType.solid then
						self.cursorPos.z -= 1
					else
						break
					end
				end
				-- if inspect tile is solid then move it up until it's not ...
				while self.cursorPos.z <= stage.size.z do
					local blockType = stage:getBlockType(self.cursorPos:unpack())
					if blockType and blockType.solid then
						self.cursorPos.z += 1
					else
						break
					end
				end
				-- and now step back down
				if self.cursorPos.z > 0 then self.cursorPos.z -= 1 end
			else
				self.cursorPos.z = 0
			end

			self?:onMove()
			return true
		end
	end
end
TileWindow.draw3D = |:|do
	--if (time() * 10) % 2 >= 1 then return end
	local x,y,z = self.cursorPos:unpack()
	hiliteTileSurface(self.client:getStage(), x,y,z, colors.red)
end


--[[
open a dialog box
wait for client to push a button
text = text to display
--]]
Client.dialog = |:, text| do

	-- wait for user to press
	local done
	local win = Window{
		client = self,
		hideCursor = true,
		lines = {},
		ok = |:|do
			-- TODO ok to skip to full window
			done = true
		end,
		cancel = |:|do
			-- same as ok?
			done = true
		end,
	}

	-- auto wrap long lines?
	local maxline = ui.size.x-4	-- 2 border on either side
	local wrappedlines = table()
	local addWrappedLine = |line|do
		local frameDelayPerChar = 1			-- greater = slower, 1 = fastest
		local charsToAdvancePerDelay = 1	-- greater = faster, 1 = slowest
		local flip = ||do
			if done then return end
			for k=1,frameDelayPerChar do
				yield()
				if done then return end
			end
		end

		local i = #wrappedlines+1
		for j=1,#line-1,charsToAdvancePerDelay do
			wrappedlines[i] = line:sub(1,j)
			win:setLines(wrappedlines)
			flip()
			if done then break end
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
	while not done do
		yield()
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
	coroutine.yield()

	local resultKey
	local resultValue
	local done

	args ??= {}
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
			onSelect = || do
				resultKey = optionIndex
				resultValue = option
				done = true
			end,
		}
	end

	local win = Window(args)
	while not done do yield() end
	win:close()

	return resultValue, resultKey
end


TileWithOptionsWindow = TileWindow:subclass()
TileWithOptionsWindow.init = |:, args| do
	TileWithOptionsWindow.super.init(self, args)
	self.getTiles = args.getTiles
	self.tiles = args.tiles or (self.getTiles and self:getTiles())
end
TileWithOptionsWindow.draw3D = |:|do
	TileWithOptionsWindow.super.draw3D(self)

	-- show selected tiles
	blend(1)	-- average
	for _,tile in ipairs(self.tiles) do
		hiliteTileSurface(self.client:getStage(), tile.pos:unpack())
	end
	blend(-1)
end
TileWithOptionsWindow.chooseTile = |:|do
	-- only if it's a valid tile then pop state
	local _, tile = self.tiles:find(nil, |tile| tile.pos == self.cursorPos)
	if not tile then return end
	self:onPickTile(tile)
end


--[[
args:
	tiles = table of tile positions,
	ok = what to call upon choose
	TODO 'onSelect' to just 'ok'
		'cancel' to 'cancel' ?
	cancel = (optional) what to call when the user cancels
--]]
Client.pickTile = |:, args| do
	-- TODO tile = vec3 vs tile = tileinfo vs what does TileWindow need in tile other than its pos?
	local tilePoss = args!.tiles
	assert.gt(#tilePoss, 0, "can't pickTile no tiles!")

	local currentEnt = self.army?.battle?.currentEnt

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
		local win = TileWithOptionsWindow{
			client = self,
			tiles = table.mapi(tilePoss, |tilePos| {pos=tilePos}),
			cursorPos = cursorPos,
		}
		win.onPickTile = |win, tile| do
			-- save for our next pickTile
--trace('saving last pickTile', tile.pos)
			self.lastCursorPos = tile.pos:clone()

			ok(win, tile.pos)
			win:close()
		end
		win.cancel = |win| do
			cancel?()
			win:close()
		end
		win:doModal()
	end)
end


BattleMoveWindow = TileWithOptionsWindow:subclass()
BattleMoveWindow.getTiles = |:|do
	local ent = self!.ent
	--local searchRadius = 3	-- TODO bounding bbox?
	return self.army.battle:calcEntMoveTiles(ent)
end
BattleMoveWindow.onPickTile = |:, tile| do
	local ent = self.ent
	local client = self.client
	local battle = client.army.battle
	-- TODO disable BattleMoveWindow while we wait ...
	-- disalbe everything while we wait ...

	-- fork needed?
	fork(|| do
		ent:walkAlongPath(tile.path)

		local result = client:prompt{'Ok', 'Cancel'}
		if result == 'Ok' then
			ent.movesLeft = 0
		elseif result == 'Cancel'
		or result == nil	-- cancel-button will produce nil result
		then
			ent:setStandPos(ent.turnStartPos:unpack())
			ent.movesLeft = ent:stat'move'
		end

		self:close()
	end)
end

Client.ChooseEquipItemWindow = Window:subclass()
Client.ChooseEquipItemWindow.init = |:, args| do
	Client.ChooseEquipItemWindow.super.init(self, args)
	local client = self.client
	local ent = self.ent
	local equipField = args!.equipField
	local equipFieldWindow = args.equipFieldWindow
	local statWin = args.statWin
	local nullItem = {name='-None-'}
	self:setLines(
		table{{item=nullItem, count=1}}
		:append(self.army.player.backpack)
		:mapi(|entry,i,t| do
			local item = entry.item
			local text = item.name..(entry.count == 1 and '' or ' x'..entry.count)
			if item == nullItem then item = nil end
			-- filter out unequippable?
			if item and not ent:canEquip(equipField, item) then return end
			return {
				text = text,
				onMove = || statWin:refresh(equipField, item),
				-- grey out unequippable?
				--disabled = || item and not ent:canEquip(equipField, item),
				onSelect = ||do
					self.army.player:addItem(ent[equipField])
					ent:setEquip(equipField, nil)

					self.army.player:removeItem(item)
					ent:setEquip(equipField, item)

					equipFieldWindow:refresh()

					statWin:refresh()
					self:close()
				end,
			}, #t+1
		end)
	)
end


local padright = |s,n,ch| (s..(ch or ' '):rep(n-#s))
local padleft = |s,n,ch| ((ch or ' '):rep(n-#s)..s)

Client.UseItemWindow = Window:subclass()
Client.UseItemWindow.init = |:, args|do
	self.onUse = args.onUse	-- for battle Use Item
	Client.UseItemWindow.super.init(self, args)
	self:refresh()
end
Client.UseItemWindow.refresh = |:|do
	local ent = self!.ent
	local player = self.army.player
	local backpack = player.backpack
	self:setLines(backpack:mapi(|entry,i,t| do
		local item = entry.item
		if not item.useInMenu then return end
		return {
			text = padleft('x'..entry.count, 4)..' '..item.name,
			--disabled = || not item.useInMenu,
			onSelect = || do
				-- TODO action or something
				if item?:use(ent) then
					-- TODO backpack:removeItem
					player:removeItem(item)
					self:refresh()
					self?.onUse()
				end
			end,
		},#t+1
	end))
end


Client.DropItemWindow = Window:subclass()
Client.DropItemWindow.init = |:, args|do
	Client.DropItemWindow.super.init(self, args)
	self:refresh()
end
Client.DropItemWindow.refresh = |:|do
	local ent = self!.ent
	self:setLines(self.army.player.backpack:mapi(|entry,i,t| {
			text = entry.item.name..' x'..entry.count,
			onSelect = || do
				ent.army.player:removeItem(item)
				self:refresh()
			end,
		}
	))
end


Client.UnitWindow = Window:subclass()
Client.UnitWindow.init = |:,args|do
	Client.UnitWindow.super.init(self, args)
	-- Window.init saves .ent, idk why ...
	self.armyWin = args.armyWin
	self.partyWin = args.partyWin
	self.statWin = args.statWin
	self:refresh()
end
Client.UnitWindow.refresh = |:|do
	local client = self.client
	local ent = self!.ent
	local lines = table()
	if #ent.army.ents > 1 then
		lines:insert{
			text = 'Lead',
			onSelect = ||do
				ent.army.ents:removeObject(ent)
				ent.army.ents:insert(1, ent)
				ent.army.leader = ent.army.ents[1]
				self.armyWin.currentLine = 1
				self.armyWin:refresh()
				self.partyWin:refresh()
				self:refresh()
			end,
		}
	end
	lines:insert{
		text = 'Job : '..(ent?.job?.name ?? '-'),
		onSelect = || do
			-- TODO "ChooseJobWindow"
			local jobWin

			local currentLine
			local lines = table.mapi(jobs, |job, i, t|  do
				if job == ent.job then currentLine = #t+1 end
				local jobInfo = ent.jobInfo[job.name]
				if jobInfo and jobInfo.unlocked then
					return {
						text = padright(tostring(job.name), 10 + 6),	-- 10 letter names + 2 8x8 tiles x 3 chars wide
						onDraw = |:, x, y, sel|do
							drawJob(
								job,
								((jobWin.border.min.x + 1) << 3) + (10<<3) + ((y % 3) << 4),
								y,
								sel and 'cheer' or 'stand'
							)
						end,
						onSelect = ||do
							ent:setJob(job)
							jobWin:close()
							self:refresh()
						end,
					}, #t+1
				end
			end)

			jobWin = Window{
				client = client,
				currentLine = currentLine,
				lines = lines,
				pos = vec2(
					self.border.min.x + 1,
					1
				),
			}
		end,
	}
	lines:insert{
		text = 'Skills',
		onSelect = ||do
			local skillFieldWin = Window{
				client = client,
			}

			local skillFieldIcons = {
				skillCommand = 'Cmd',
				skillPassive1 = '1',
				skillPassive2 = '2',
				skillPassive3 = '3',
			}

			local refreshSkillFieldWin
			refreshSkillFieldWin = || do
				local lines = ent.skillFields:mapi(|skillField| {
					text = skillFieldIcons[skillField]..': '..(ent[skillField]?.name ?? '-'),
					onSelect = || do
						local nullSkill = {name = '-None-'}
						local skillList = table{nullSkill}

						for _,job in ipairs(jobs) do
							local jobInfo = ent.jobInfo[job.name]
							if jobInfo and jobInfo.unlocked then
								for _,skill in ipairs(job.skills) do

									-- see if we have it equipped anywhere.  if so, hide it.
									local alreadyEquipped
									for _,otherSkillField in ipairs(ent.skillFields) do
										if ent[otherSkillField] == skill then
											alreadyEquipped = true
											break
										end
									end
									if not alreadyEquipped then
										if ent:canSetSkill(skillField, skill) then

											-- only don't put the primary if it's of our current job cuz its already automatically set?
											--if skill ~= job.primarySkill
											-- skill equipment restrictions?
											-- or 'canSetSkill' maybe, like 'canEquip'?
											--and skillField:sub(6) == skill.type
											--then
											if ent.skillsUnlocked[skill.name] then
												skillList:insert(skill)
											end
											--[[ subskills is a FFT thing
											if skill.subskills then
												for _,subskill in ipairs(skill.subskills) do
													skillList:insert(subskill)
												end
											end
											--]]
										end
									end
								end
							end
						end

						local skillListWin
						skillListWin = Window{
							client = client,
							lines = skillList:mapi(|skill| do
								return {
									text = skill.name,
									onSelect = ||do
										ent:setSkill(skillField, skill ~= nullSkill and skill or nil)
										skillListWin:close()
										refreshSkillFieldWin()
									end,
								}
							end),
						}
					end,
				})

				skillFieldWin:setLines(lines)
			end
			refreshSkillFieldWin()
		end,
	}
	lines:insert{
		text = 'Equip',
		onSelect = ||
			Client.EquipFieldWindow{
				client = client,
				ent = ent,
				statWin = self.statWin,
			},
	}
	lines:insert{
		-- TODO instead of use -> player -> item
		-- how about the old fashioned item -> player (to use on)
		text = 'Use Item',
		onSelect = ||
			Client.UseItemWindow{
				client = client,
				ent = ent,
				pos = vec2(math.floor(ui.size.x / 2), 1),
			},
	}
	lines:insert{
		-- TODO move this into the item menu? or nah not at all?
		text = 'Drop Item',
		onSelect = ||
			Client.DropItemWindow{
				ent = ent,
				client = client,
				pos = vec2(math.floor(ui.size.x / 2), 1),
			},
	}
	if #client.army.ents > 1 then
		lines:insert{
			text = 'New Party',
			onSelect = || do
				local newArmy = Army{
					client = client,
					-- don't need affiliations if you use player/client objects ...
					affiliation = client.army.affiliation,
					player = Player(),	-- temp
				}

				newArmy:addEnt(ent)
				self.armyWin.currentLine = 1
				self.armyWin:refresh()
				self.partyWin:refresh()
				self:close()
			end,
		}
		-- TODO drop unit option?
	end
	self:setLines(lines)
end


Client.ArmyWindow = Window:subclass()
Client.ArmyWindow.init = |:, args| do
	Client.ArmyWindow.super.init(self, args)
	local client = self.client

	self.army = args!.army
	self.partyWin = args!.partyWin

	self.statWin = Client.StatWindow{
		client = client,
		ent = self.army.ents[1],
	}
	client.winstack:removeObject(self.statWin)
	client.winstack:insert(#client.winstack, self.statWin)

	self:refresh()
end
Client.ArmyWindow.refresh = |:|do
	local client = self.client
	local army = self.army
	-- hmm TODO how to insert a preview sprite next to each character's name ...
	-- with a few blank unselectable lines?
	local lines = table()
	if self.partyWin.currentArmy ~= client.army then
		lines:insert{
			text = 'Switch',
			onSelect = ||do
				client.army = army
				self.partyWin.currentLine = 1
				self.partyWin:refresh()
				self.currentLine = 1
				self:refresh()
			end,
		}
	end
	-- TODO how about a window for alll armies, not just current army?
	for _,ent in ipairs(army.ents) do
		lines:insert{
			text = ent.name,
			onMove = ||do
				self.statWin.ent = ent
				self.statWin:refresh()
			end,
			onSelect = ||do
				Client.UnitWindow{
					client = client,
					ent = ent,
					armyWin = self,
					partyWin = self.partyWin,
					statWin = self.statWin,
					pos = self.border.min + 1,
				}
			end,
			onDraw = |line, x, y, sel|do
				drawJob(
					ent.job,
					self.border.min.x << 3,
					y + 8,
					sel and 'cheer' or 'stand'
				)
			end,
		}

		-- insert a blank row after our current row
		-- use its onDraw for drawing sprite
		-- honestly maybe I should put onDraw on the current line for the party member
		lines:insert{
			text = ' Level: '..tostring(ent.level),
			cantSelect = true,
		}
		lines:insert{
			text = ' HP: '..tostring(ent.hp)..'/'..tostring(ent.hpMax),
			cantSelect = true,
		}
		lines:insert{
			text = ' MP: '..tostring(ent.mp)..'/'..tostring(ent.mpMax),
			cantSelect = true,
		}
	end
	self:setLines(lines)
end
Client.ArmyWindow.close = |:|do
	self.statWin:close()
	Client.ArmyWindow.super.close(self)
end


Client.PartyWindow = Window:subclass()
Client.PartyWindow.init = |:, args| do
	Client.PartyWindow.super.init(self, args)
	self:refresh()
end
Client.PartyWindow.refresh = |:|do
	local client = self.client
	local lines = table()
	local armyIndex = client.armies:find(client.army)
	if not armyIndex then
		error("ut oh, client.army isn't in client.armies")
		return
	end
	for armyIndexOffset=0,#client.armies-1 do
		local army = client.armies![((armyIndexOffset + armyIndex - 1) % #client.armies) + 1]
		local padding = (' '):rep(9)
		lines:insert{
			text = padding..table(army.ents):sub(1,2):mapi(|e| e.name):concat' ',
			onMove = ||do
				self.currentArmy = army
			end,
			onSelect = ||do
				Client.ArmyWindow{
					client = client,
					army = army,
					partyWin = self,
				}
			end,
			onDraw = |line, x, y, sel|do
				for i,ent in ipairs(army.ents) do
					drawJob(
						ent.job,
						((self.border.min.x - 2) << 3) + (i << 4) + ((armyIndexOffset & 1) << 3) + 8,
						y,
						sel and 'cheer' or 'stand'
					)
				end
			end,
		}
		lines:insert{
			text = padding..' '..table(army.ents):sub(3):mapi(|e| e.name):concat' ',
			cantSelect = true,
		}
	end
	self:setLines(lines)
end


Client.InspectTileWindow = TileWindow:subclass()
Client.InspectTileWindow.init = |:, args| do
	-- init statWin before calling super.init because
	--  it calls onMove which calls chooseTile which references self.statWin
	local client = args!.client
	self.statWin = Client.StatWindow{
		client = client,
		pos = vec2(1, 10),
	}
	client.winstack:removeObject(self.statWin)
	client.winstack:insert(#client.winstack, self.statWin)

	Client.InspectTileWindow.super.init(self, args)
end
Client.InspectTileWindow.onMove = |:| do
	local client = self.client

	local stage = client:getStage()
	local ents = stage:entsAtPos(self.cursorPos:unpack())
	if #ents > 0 then
		local ent = ents[math.floor(time() % #ents) + 1]
		self.statWin.transparent = true
		self.statWin.ent = ent
		-- 'Close' needed here too or nah?
		self.statWin:refresh()
	else
		self.statWin.transparent = false
		self.statWin:setLines{'>Close'}
	end
end
Client.InspectTileWindow.cancel= |:| do
	self.statWin:close()
	self:close()
end
Client.InspectTileWindow.chooseTile = |:| do
	self:cancel()
end


Client.MapOptionsWindow = Window:subclass()
Client.MapOptionsWindow.init = |:,args|do
	local client = args!.client
	args.lines = {
		{
			text = 'Party',
			onSelect = || Client.PartyWindow{client = client},
		},
		{
			text = 'Inspect',
			onSelect = || Client.InspectTileWindow{
				client = client,
				cursorPos = self.army.leader.standPos,
			},
		},
		{
			text = 'Save',
			onSelect = || do
				client:save()
			end,
		},
		{
			text = 'Zoom',
			onSelect = || do
				client.view.zoomed = not client.view.zoomed
			end,
		},
		{
			text = 'Done',
			onSelect = || self:close(),
		},
	}
	Client.MapOptionsWindow.super.init(self, args)
end


Client.init = |:|do
	self.view = View()

	-- holds items and gold, one per client
	self.player = Player()

	-- .army is your current army
	-- .armies[] is all your armies
	self.armies = table()

	-- always make a unique one?
	self.army = Army{
		client = self,
		affiliation = 'good',
	}

	self.winstack = table()

	-- put threads here to have them draw in this client
	self.drawThreads = Threads()

	-- used by world map for random battles
	self.worldEncounterStepCounter = 0
end

-- fork for drawing
Client.fork = |:, ...| self.drawThreads:add(...)

-- start these as false
-- scenes turn them to 'true' (after cut scene / giving player control)
Client.canTurnCamera = false
Client.canControlLeader = false

Client.update = |:|do
	-- let the user rotate view at any time:
	-- TODO only inside the non-intro-menu loop
	if self.canTurnCamera then
		if self:btn'y' then
			if self:btnp'left' then
				self.view.destAngle += 90
			elseif self:btnp'right' then
				self.view.destAngle -= 90
			end
		end
	end

	-- see if we have a popup window:
	for i=#self.winstack,1,-1 do
		local win = self.winstack[i]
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
	if not ent then
		trace'*** DANGER your army has no leader!!! is it empty??? ***'
		return
	end

	-- TODO do we ever want the client on a stage that its lead ent isn't on?
	local stage = ent.stage

	local walkSpeed = ent.walkSpeed * dt
	local walking = false
	local view = self.view
	local oldX, oldY, oldZ = ent.pos:unpack()
	local newX, newY, newZ = oldX, oldY, oldZ
	if self:btn'y' then
		-- left/right to turn camera handled above
		if self:btnp'up' then
			local armyIndex = self.armies:find(self.army)
			if armyIndex then
				self.army = self.armies[armyIndex % #self.armies + 1]
			end
		elseif self:btnp'down' then
			local armyIndex = self.armies:find(self.army)
			if armyIndex then
				self.army = self.armies[(armyIndex - 2) % #self.armies + 1]
			end
		end
	else
		if self:btn'up' then
			ent.dirIndex = (dirIndexForName.up + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
		if self:btn'down' then
			ent.dirIndex = (dirIndexForName.down + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
		if self:btn'left' then
			ent.dirIndex = (dirIndexForName.left + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
		if self:btn'right' then
			ent.dirIndex = (dirIndexForName.right + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			walking = true
		end
	end
	if self:btnp'x' then
		yield()	-- wait one frame for btnp to stop
		Client.MapOptionsWindow{client = self}
	end
	if self:btnp'a' then
		ent.seq = nil
		local standPos = ent.standPos + dirForIndex![ent.dirIndex]
		for _,o in ipairs(stage:entsAtStandPos(standPos:unpack())) do
			if o.say then
				walking = false
				fork(|| do
					coroutine.yield()
					self:dialog(o.say)
				end)
			elseif o.onAct then
				fork(|| do
					o:onAct(ent, self)
				end)
			end
		end
	end

	ent.seq = walking and 'walk' or nil

	if ent.onground and self:btnp'b' then
		ent.jumpTime = time()
	end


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
		-- TODO this:?
		ent.onground = false
	end

	if ent.jumpTime then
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
	if not ent.onground then
		local grav = -2 * dt
		ent.vel.z += grav
		ent.pos.z += ent.vel.z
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

	-- handle map transitions here
	-- see if we walked outside the stage
	if not ent.battle
	and stage.onClientStep
	and (
		math.floor(ent.lastpos.x) ~= math.floor(ent.pos.x)
		or math.floor(ent.lastpos.y) ~= math.floor(ent.pos.y)
		or math.floor(ent.lastpos.z) ~= math.floor(ent.pos.z)
	) then
		stage:onClientStep(ent)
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

-- TODO do we ever want the client on a stage that its lead ent isn't on?
Client.getStage = |:| self.army.leader.stage

Client.refreshStage = |:, stage|do
	-- instead do it here
	-- "stage:onClientLoad(client)" or something:
	self.drawBackground = stage.drawBackground

	-- lazy hack for now, if a client enters a stage then set its lighting stuff up
	self.useSunlight = stage.useSunlight ?? true	-- default to true? or only set if args has set?

	-- or maybe set it to the stage and poke it every frame?
	if stage.voxelmapCullSideFlags then
		poke(ramaddr'voxelmapCullSideFlags', stage.voxelmapCullSideFlags)
	end
end

Client.render = |:|do
	local view = self.view

	matident()
	matident(1)
	matident(2)

	local screenWidth, screenHeight = peekw(ramaddr'screenWidth'), peekw(ramaddr'screenHeight')
	matortho(0, screenWidth, screenHeight, 0)

	-- TODO scene ... scene will be for scripted sequences?  for act-scene play format?
	-- what about when the player is in control and they are moving between stages?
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
	local stage = clientEnt and clientEnt.stage or scene.stage	-- TODO make this :getStage()
	if clientEnt then
		view.destCenter:set(clientEnt.pos)
	end
	view:setup()

	--updateLightsThisFrame = 0 == 0x1f & peekl(ramaddr'romUpdateCounter')
	updateLightsThisFrame = true

	Lights:beginFrame()

	-- daytime?
	if stage and self.useSunlight then
		Lights:makeSunLight(stage.size)
	else
--[[ light on main player only
	if self.useTorch == 2 then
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
	elseif self.useTorch then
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
		poke(ramaddr'paletteBlobIndex', stage.palette)
		voxelmap(stage.voxelmapIndex, stage.sheet)
		poke(ramaddr'paletteBlobIndex', 0)
	end

	poke(ramaddr'cullFace', 0)

	if stage then
		for _,ent in ipairs(stage.ents) do
			ent:draw(self)

			-- [[ spotlight on any ent you have
			if ent.army
			and ent.army.client
			and not self.useSunlight
			then
				if self.useTorch == 2 then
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
				elseif not self.useTorch then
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

	-- lighting done, turn it back off so the menu rendering doesn't mess with it.
	poke(ramaddr'HD2DFlags', 0)

	Lights:endFrame()

	if not updateLightsThisFrame then
		-- not updating the lights?  then set all light flags to just enabled-for-calculations (clearing the update-depth-texture flag)
		--local LightEnabledFlags_updateDepthTex = 2
		local LightEnabledFlags_updateCalcs = 2
		for i=0,Lights.count-1 do
			local lightAddr = Lights.lightsAddr + i * Lights.lightStructSize
			poke(lightAddr + Lights.lightEnabledOffset, LightEnabledFlags_updateCalcs)
		end
	end

	if stage then
		for _,particle in ipairs(stage.particles) do
			particle:draw(view)
		end
	end
	-- particles will turn on blending, so turn it off here
	blend(-1)


	-- should we store battles in stage?
	-- should we draw battle borders at all?
	-- should we someday enforce battle borders?
	if stage then
		for _,battle in ipairs(Battle.battles) do
			if battle.stage == stage then
				battle:drawBorder()
			end
		end
	end

	for _,win in ipairs(self.winstack) do
		if win.draw3D then
			win:draw3D(self)
		end
	end

--[[ debug final pass show all the stand tiles as wireframe
	if self.army.leader then
		local color = colors.white
		blend(1)	-- average with background
		--pokew(ramaddr'blendColor', 0xffff)
		--blend(5)	-- average with constant color
		--cls(nil, true)	-- without depth testing?
		local cx, cy, cz = self.army.leader.pos:unpack()
		cx = math.floor(cx)
		cy = math.floor(cy)
		cz = math.floor(cz)
		local radius = 3
		for x = math.max(0, cx - radius), math.min(cx + radius, stage.size.x-1) do
			for y = math.max(0, cy - radius), math.min(cy + radius, stage.size.y-1) do
				--for z = math.max(0, cz - radius), math.min(cz + radius, stage.size.z-1) do
				for z = 0,stage.size.z-1 do
					if stage:canStand(x,y,z) then
						hiliteTileSurface(self.client:getStage(), x,y,z)
					end
				end
			end
		end
		blend(-1)
	end
--]]
--[[ debug show the surface of the tile we're standing on
	local leader = self.army.leader
	if leader then
		pokew(ramaddr'blendColor', 0xffff)
		blend(1)
		hiliteTileSurface(self.client:getStage(), leader.standPos.x, leader.standPos.y, leader.standPos.z, colors.red)
		blend(-1)
	end
--]]


-- [[ update menus.
-- TODO
-- shadows dont like menu cuz clearing the dpeth for menu rendering also clears shadows
-- also, resetting the matrices mean that they are bad during the final pass
-- i'll try to save the viewMat during triBuf draws ... or at the first triBuf draw when lighting is enabled ...

	matident()
	matident(1)
	matident(2)
	matortho(0, UI.size.x * 8, UI.size.y * 8, 0)
	cls(nil, true)

	for _,win in ipairs(self.winstack) do
		if win.draw then
			win:draw()
		end
	end
--]]

--[[ hack for showing debug info on world maps
	if clientEnt
	and stage.voxelmapIndex >= voxelmapIndexForName['World of Balance Cube Side 1']
	and stage.voxelmapIndex <= voxelmapIndexForName['World of Balance Cube SouthPole']
	then
		local x,y,z = clientEnt.standPos:unpack()
		x = math.clamp(x, 0, 143)
		y = math.clamp(y, 0, 143)
		local worldSide = stage.voxelmapIndex - voxelmapIndexForName['World of Balance Cube Side 1']
		local addr = blobaddr('data', 25) + ((x + 144 * (y + 144 * worldSide)) << 2)
		local v = peekl(addr)
		-- WorldMapTileProps_t:
		local blocksChocobo = 0 ~= (v & 1)
		local airshipCantLand = 0 ~= (v & 2)
		local airshipShadow = (v >> 2) & 3
		local blocksWalking = 0 ~= (v & 0x10)
		local forest = 0 ~= (v & 0x20)
		local monsters = 0 ~= (v & 0x40)
		local unknown07 = 0 ~= (v & 0x80)
		local battleBG = (v >> 8) & 0xF
		local unknown = 0 ~= (v & 0x1000)
		local veldt = 0 ~= (v & 0x2000)
		local phoenixCave = 0 ~= (v & 0x4000)
		local kefkasTower = 0 ~= (v & 0x8000)
		-- battle group ... points into data 29 ... which then points into data in 26, 27, 28
		local encounterOptionsIndex = (v >> 16) & 0xFF

		matpush()
		local txt = |s|do
			drawTextWithBorder(s, colors.grey, nil, 1, 1)
			mattrans(0,8,0)
		end
		txt('>'..tostring(clientEnt.standPos))
		txt(('0x%04x'):format(v))
		txt('blocksChocobo '..tostring(blocksChocobo))
		txt('airshipCantLand'..tostring(airshipCantLand))
		txt('airshipShadow '..tostring(airshipShadow))
		txt('blocksWalking '..tostring(blocksWalking))
		txt('forest '..tostring(forest))
		txt('monsters '..tostring(monsters))
		txt('battleBG '..tostring(battleBG))
		txt('unknown '..tostring(unknown))
		txt('veldt '..tostring(veldt))
		txt('phoenixCave '..tostring(phoenixCave))
		txt('kefkasTower '..tostring(kefkasTower))
		txt('encounterOptionsIndex '..tostring(encounterOptionsIndex))	-- 0-255

		local formationOptsAddr = blobaddr('data', 29) + (encounterOptionsIndex << 3)
		for i=0,3 do
			local formationData = peekw(formationOptsAddr + (i << 1))
			local formationIndex = 0x3ff & formationData
			local chooseFromNextFour = (formationData & 0x800) ~= 0
			if formationIndex == 0x3ff then
				txt('formation '..i..': -')
			else
				txt('formationIndex '..tostring(formationIndex))
				local formAddr = blobaddr('data', 26) + 0xf * formationIndex
				local s = ''
				local sep = ''
				for j=0,5 do
					local monsterIndex = peek(formAddr + 2 + j)
						| (((peek(formAddr + 0xe) >> j) & 1) << 8)
					if monsterIndex == 0x1ff then
					else
						local monsterStast = require 'monsterstats'
						local name = monsterStats[monsterIndex+1]?.name
						if name then
							s ..= sep..tostring(name)
						else
							s ..= sep..tostring('monster '..monsterIndex)
						end
						sep = ', '
					end
				end
				txt('formation '..i..':'..s)
			end
		end
		matpop()
	end
--]]

	-- end of update, after GUI, turn on DoF and HDR so the post pass will apply it (to everything except the GUI)
	poke(ramaddr'HD2DFlags', HD2DFlags_useDoF | HD2DFlags_useHDR)
end


-- add save/load functions...
require 'save'(Client)

return Client
