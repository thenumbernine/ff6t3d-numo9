local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local box2 = require 'vec.box2'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Lights = require 'numo9.lights'
local ClientAbs = require 'clientabs'
local jobs = require 'jobs'
local View = require 'view'
local Threads = require 'ext.threads'
local dt = require 'util'.dt
local threads = require 'util'.threads
local fork = require 'util'.fork
local join = require 'util'.join
local sleep = require 'util'.sleep
local colors = require 'util'.colors
local dirIndexForName = require 'util'.dirIndexForName
local dirForIndex = require 'util'.dirForIndex
local dirNameForIndex = require 'util'.dirNameForIndex
local animGetFrame = require 'anim'.animGetFrame
local anims = require 'anims'
local Battle = require 'battle'	-- for Battle.battles
local Window = require 'window'
local Army = require 'army'
local skills = require 'skills'

-- I'm writing and reading .size and .bbox to this between main.lua and window.lua ...
local UI = require 'ui'


-- global for console's sake but  meh
useCullFace = true

local epsilon = 1e-7


-- forward declaration
local BattleMoveWindow
local InspectTileWindow


-- used a lot by the window system
local drawJob = |job, x,y, seq, palBlob, palOfs|do
	if not job then return end
	local frame = animGetFrame(
		anims[job.sprite],
		seq or 'stand',
		nil,
		90
	)
	if not frame then return end

	local palette = job.palette or palBlob or 0
	local paletteOffset = job.paletteOffset or palOfs or 0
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


local Client = ClientAbs:subclass()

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
	args.finally?()
end

--[[ hmm nobody's using this?
local DoneWindow = Window:subclass()
DoneWindow.refresh = |:,text|do
	self:setLines{text}
end
--]]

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
local StatWindow = Window:subclass()
StatWindow.init = |:, args| do
	StatWindow.super.init(self, args)
	self.pos.x = UI.size.x / 2
	self.size.x = UI.size.x / 2
	self:refreshBorder()
	self:refresh()
end
StatWindow.noInteraction = true
StatWindow.refresh = |:, field, equip|do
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
				local fieldName = shorthandStat[field] or field
				local value = currentStats[field]
				if equipStats and equipStats[field] then
					local dif = equipStats[field] - currentStats[field]
					if dif ~= 0 then
						local sign = dif>0 and'+'or''
						value = '('..sign..dif..') '..value
					end
				end
				--if self.client.army.battle then
					if field == 'hpMax' then
						value = ent.hp..'/'..value
					elseif field == 'mpMax' then
						value = ent.mp..'/'..value
					end
				--end
				local s = value..' - '..fieldName
				lines:insert(s)
			end
		end
	end

	if ent.attributes and #ent.attributes > 0 then
		lines:insert('attributes: '..ent.attributes:mapi(|v| v.name):concat', ')
	end

	local gold = ent.client?.gold
	if gold then
		lines:insert(tostring(gold)..' - gold')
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
					pos = vec2(math.floor(UI.size.x / 2), 1),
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
			local job = currentEnt.job
			drawJob(
				job,
				8 * (self.pos.x),
				8 * (self.pos.y),
				nil,	-- seq
				currentEnt.palette,
				currentEnt.paletteOffset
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
						local rangeTiles, areaGenerator, color = skill:getEntTargetingInfo(args)

						-- done already?
--print('client:pickTiles...')
						client:pickTile{
							tiles = rangeTiles,
							areaGenerator = areaGenerator,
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
									-- maybe performSkil should set .acted? idk...
									local battlePerformSkillResponse = battle:performSkill(args)
--print('client turn battlePerformSkillResponse', battlePerformSkillResponse)
									if battlePerformSkillResponse == 'cancel' then
										-- while running a skill, disable all menus
										self.runningSkill = false
										self:refresh()
										return cancel?(win)
									end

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

	--if currentEnt:hasAttribute'Magitek' then
	-- turns out hasAttribute goes really slow...
	-- TODO just key for name?  but then can't stack attributes...
	if currentEnt.vehicle == 'magitek' then
		addSkill(skills.Magitek)
		addSkill(skills.Item)
	else
		addSkill(skills.Fight)

		for _,skill in ipairs(battle:entGetPotentialActions(currentEnt)) do
			addSkill(skill)
		end

		-- it's already added in Battle:entGetPotentialActions but meh
		addSkill(skills.Item)
	end

--[[ TODO pick up ... move-find ... always enabled?
-- (note to self, this is done in battleent.lua)
	local getEnt
	for _,ent in ipairs(stage:entsAtPos(currentEnt.standPos:unpack())) do
		if not e.removeMe
		and ent.touch
		then
			getEnt = true
			break
		end
	end
	if getEnt then
		lines:insert{
			text = 'Pick Up',
			onSelect = ||do
				for _,ent in ipairs(stage:entsAtPos(currentEnt.standPos:unpack())) do
					if not ent.removeMe
					and ent.touch
					then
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
		onSelect = || InspectTileWindow{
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
local hiliteZEps = 1e-2
local hiliteTileSurface = |stage, x,y,z, color| do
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
		x + 0, y + 0, z + .5 + zLL + hiliteZEps,
		x + 1, y + 0, z + .5 + zRL + hiliteZEps,
		x + 1, y + 1, z + .5 + zRR + hiliteZEps, color)
	tri3d(
		x + 1, y + 1, z + .5 + zRR + hiliteZEps,
		x + 0, y + 1, z + .5 + zLR + hiliteZEps,
		x + 0, y + 0, z + .5 + zLL + hiliteZEps, color)

	line3d(
		x    , y    , z + .5 + zLL + hiliteZEps,
		x + 1, y    , z + .5 + zRL + hiliteZEps, color, 2)
	line3d(
		x + 1, y    , z + .5 + zRL + hiliteZEps,
		x + 1, y + 1, z + .5 + zRR + hiliteZEps, color, 2)
	line3d(
		x + 1, y + 1, z + .5 + zRR + hiliteZEps,
		x    , y + 1, z + .5 + zLR + hiliteZEps, color, 2)
	line3d(
		x    , y + 1, z + .5 + zLR + hiliteZEps,
		x    , y    , z + .5 + zLL + hiliteZEps, color, 2)
end

-- static method (so Entity can use it)
Client.hiliteTileSurface = hiliteTileSurface

--[[
args:
	Window args and ...
	cursorPos = where tile selection will start from
	ent = (optional) to init cursorPos from ent's standPos

window just that captures input, but doesn't draw
have it calc / display highlight tiles upon ctor

TileWindow subclasses:
	InspectTileWindow
	TileWithOptionsWindow
		BattleMoveWindow
--]]
local TileWindow = Window:subclass()
TileWindow.init = |:,args|do
	TileWindow.super.init(self, args)
	self.hidden = true
	self.cursorPos = (args.cursorPos or self!.ent.standPos):clone()

	self.pushViewManual = self.client.view.manual
	self.client.view.manual = 'TileWindow'

	self:onMove()
end

-- did I pick this order for a reason, or should I do 0-3?
local dirs = {'up', 'down', 'left', 'right'}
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
	for _,dirname in ipairs(dirs) do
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

			self:onMove()
			return true
		end
	end
end
TileWindow.onMove = |:|do
	self.client.view.destCenter:set(self.cursorPos:unpack())
end
TileWindow.draw3D = |:|do
	--if (time() * 10) % 2 >= 1 then return end
	local x,y,z = self.cursorPos:unpack()
	hiliteTileSurface(self.client:getStage(), x,y,z + 3*hiliteZEps, colors.red)
end
TileWindow.close = |:|do
	self.client.view.manual = self.pushViewManual
	TileWindow.super.close(self)
end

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
		hideBG = args?.hideBG,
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
	if args?.async then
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
	TileWindow args and ...
	tiles = tiles to choose from
	getTiles = getter ... TODO it's no dif from just calling it and assigning to args.tiles ...
	areaGenerator = (optional) extra tiles around the selected tile to show
--]]
local TileWithOptionsWindow = TileWindow:subclass()
TileWithOptionsWindow.init = |:, args| do
	TileWithOptionsWindow.super.init(self, args)
	self.getTiles = args.getTiles
	self.tiles = args.tiles or (self.getTiles and self:getTiles())
	self.areaGenerator = args.areaGenerator
	self:refreshAreaTiles()
end
TileWithOptionsWindow.onMove = |:|do
	TileWithOptionsWindow.super.onMove(self)
	self:refreshAreaTiles()
end
TileWithOptionsWindow.refreshAreaTiles = |:|do
	if not self.areaGenerator then return end
	self.areaTiles = self.areaGenerator(self.cursorPos)
end
TileWithOptionsWindow.draw3D = |:|do
	TileWithOptionsWindow.super.draw3D(self)

	blend(1)	-- average
	-- show area tiles
	if self.areaTiles then
		for _,tile in ipairs(self.areaTiles) do
			hiliteTileSurface(self.client:getStage(), tile.x, tile.y, tile.z + 2 * hiliteZEps, colors.green)
		end
	end

	-- show selected tiles
	for _,tile in ipairs(self.tiles) do
		hiliteTileSurface(self.client:getStage(), tile.pos.x, tile.pos.y, tile.pos.z + hiliteZEps)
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
			cancel?()
			win:close()
		end
		win:doModal()
	end)
end


--[[
args:
	TileWithOptionsWindow's args and ...
	ent is now required instead of optional
--]]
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

	-- wait for walk to finish
	--local pushUpdate = self.update
	-- disable so we don't get multiple move-tile-pick mid-move
	self.update = ||do end

	-- fork needed?
	fork(|| do
		ent:walkAlongPath(tile.path)

		local result = client:prompt{'Ok', 'Cancel'}
		-- no need to even restore since we are about to close
		--self.update = pushUpdate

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
	self.equipFieldWindow = args.equipFieldWindow
	self.statWin = args.statWin
	local nullItem = {name='-None-'}
	self:setLines(
		table{{item=nullItem, count=1}}
		:append(self.army.client.backpack)
		:mapi(|entry,i,t| do
			local item = entry.item
			local text = item.name..(entry.count == 1 and '' or ' x'..entry.count)
			if item == nullItem then item = nil end
			-- filter out unequippable?
			if item and not ent:canEquip(equipField, item) then return end
			return {
				text = text,
				onMove = || self.statWin:refresh(equipField, item),
				-- grey out unequippable?
				--disabled = || item and not ent:canEquip(equipField, item),
				onSelect = ||do
					self.army.client:addItem(ent[equipField])
					ent:setEquip(equipField, nil)

					self.army.client:removeItem(item)
					ent:setEquip(equipField, item)

					self:close()
				end,
			}, #t+1
		end)
	)
	self.statWin:refresh(equipField, nil)
end
Client.ChooseEquipItemWindow.close = |:, ...|do
	self.statWin:refresh()
	self.equipFieldWindow:refresh()
	Client.ChooseEquipItemWindow.super.close(self, ...)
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
	local client = self.army.client
	local backpack = client.backpack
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
					client:removeItem(item)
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
	self:setLines(self.army.client.backpack:mapi(|entry,i,t| {
			text = entry.item.name..' x'..entry.count,
			onSelect = || do
				ent.army.client:removeItem(item)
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
	local entArmy = ent!.army
	local lines = table()
	if #entArmy.ents > 1 then
		lines:insert{
			text = 'Lead',
			onSelect = ||do
				entArmy.ents:removeObject(ent)
				entArmy.ents:insert(1, ent)
				entArmy.leader = entArmy.ents[1]
				self.armyWin.currentLine = 1
				self.armyWin:refresh()
				self.partyWin:refresh()
				self:refresh()

				-- [[ now change gamestate
				xpcall(||do
					local gameState = require 'ff6.gamestate'
					local partyIndex = client.armies:find(entArmy)
					if partyIndex < 1 or partyIndex > 3 then
						-- this will still work fine as long as you're not playing an autogen ff6 map...
						error('!!! changing leader of a party outside the gamestate...')
					end
					-- warn if we have more than 4 chars in our party?
					assert.le(#entArmy.ents, 4, "!!! changing leader of party too big for gamestate...")
					for entArmyIndex=1,4 do
						local oent = entArmy.ents[entArmyIndex]
						if not oent then
							gameState.partyCharIndexes![partyIndex][entArmyIndex] = 255
						else
							local charIndex = gameState.characters:findi(oent)	-- 1-based
							assert(charIndex, "found a ent in army that wasn't a character...")
							gameState.partyCharIndexes![partyIndex][entArmyIndex] = charIndex-1
						end
					end
				end, |err|print(err..'\n'..traceback()))
				--]]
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
		-- TODO instead of use -> client -> item
		-- how about the old fashioned item -> client (to use on)
		text = 'Use Item',
		onSelect = ||
			Client.UseItemWindow{
				client = client,
				ent = ent,
				pos = vec2(math.floor(UI.size.x / 2), 1),
			},
	}
	lines:insert{
		-- TODO move this into the item menu? or nah not at all?
		text = 'Drop Item',
		onSelect = ||
			Client.DropItemWindow{
				ent = ent,
				client = client,
				pos = vec2(math.floor(UI.size.x / 2), 1),
			},
	}
	if not client.army.noSplitting
	and #client.army.ents > 1
	then
		lines:insert{
			text = 'New Party',
			onSelect = || do
				local newArmy = Army{
					client = client,
					-- don't need affiliations if you use client objects ...
					affiliation = client.army.affiliation,
					client = ClientAbs(),	-- temp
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
	-- TODO keep the vehicle as an entity at this tile?
	-- in fact, store the vehicle as its own Entity ...
	if ent.vehicle or ent.eventVehicle then
		lines:insert{
			text = 'Dismount',
			onSelect = ||do
				ent.vehicle = nil
				ent.eventVehicle = nil
				self:refresh()
			end,
		}
	end
	self:setLines(lines)
end


--[[
window.army pertains to the army of the client that opened the window
(that way I can put all the battle windows per-army)
I should store a separate variable for whatever army this ArmyWindow pertains to ...
how about .currentArmy ?
--]]
Client.ArmyWindow = Window:subclass()
Client.ArmyWindow.init = |:, args| do
	Client.ArmyWindow.super.init(self, args)
	local client = self.client

	-- which army the ArmyWindow is for
	self.currentArmy = args!.currentArmy

	self.partyWin = args!.partyWin

	self.statWin = StatWindow{
		client = client,
		ent = self.currentArmy.ents[1],
	}
	self.winstack:removeObject(self.statWin)
	self.winstack:insert(#self.winstack, self.statWin)

	self:refresh()
end
Client.ArmyWindow.refresh = |:|do
	local client = self.client
	local army = self.currentArmy
	-- hmm TODO how to insert a preview sprite next to each character's name ...
	-- with a few blank unselectable lines?
	local lines = table()
	-- TODO is partyWin.currentArmy the same as self.currentArmy ?
	if army ~= client.army then
		lines:insert{
			text = 'Switch',
			onSelect = ||do
				client.army = army
				--[[ winstack per client, just refresh the menu
				-- winstack per army, don't close anything
				self.partyWin.currentLine = 1
				self.partyWin:refresh()
				self.currentLine = 1
				self:refresh()
				--]]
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
					sel and 'cheer' or 'stand',
					ent.palette,
					ent.paletteOffset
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
		if not army.hidden then
			local padding = (' '):rep(9)
			lines:insert{
				text = padding..table(army.ents):sub(1,2):mapi(|e| e.name):concat' ',
				onMove = ||do
					self.currentArmy = army
				end,
				onSelect = ||do
					Client.ArmyWindow{
						client = client,
						currentArmy = army,
						partyWin = self,
					}
				end,
				onDraw = |line, x, y, sel|do
					for i,ent in ipairs(army.ents) do
						drawJob(
							ent.job,
							((self.border.min.x - 2) << 3) + (i << 4) + ((armyIndexOffset & 1) << 3) + 8,
							y,
							sel and 'cheer' or 'stand',
							ent.palette,
							ent.paletteOffset
						)
					end
				end,
			}
			lines:insert{
				text = padding..' '..table(army.ents):sub(3):mapi(|e| e.name):concat' ',
				cantSelect = true,
			}
		end
	end
	self:setLines(lines)
end


InspectTileWindow = Client.InspectTileWindow := TileWindow:subclass()
InspectTileWindow.init = |:, args| do
	-- init statWin before calling super.init because
	--  it calls onMove which calls chooseTile which references self.statWin
	local client = args!.client
	self.statWin = StatWindow{
		client = client,
		pos = vec2(1, 10),
	}
	local winstack = client!.army!.winstack
	winstack:removeObject(self.statWin)
	winstack:insert(#winstack, self.statWin)

	InspectTileWindow.super.init(self, args)
end
InspectTileWindow.onMove = |:| do
	InspectTileWindow.super.onMove(self)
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
InspectTileWindow.close = |:| do
	self.statWin:close()
	InspectTileWindow.super.close(self)
end
InspectTileWindow.chooseTile = |:| do
	self:close()
end


Client.MapOptionsWindow = Window:subclass()
Client.MapOptionsWindow.init = |:,args|do
	local client = args!.client
	args.lines = table()
	args.lines:insert{
		text = 'Party',
		onSelect = || Client.PartyWindow{client = client},
	}
	args.lines:insert{
		text = 'Inspect',
		onSelect = || InspectTileWindow{
			client = client,
			cursorPos = self.army.leader.standPos,
		},
	}
	args.lines:insert{
		text = 'Save',
		onSelect = || do
			client:save()
		end,
	}
	args.lines:insert{
		text = 'Zoom',
		onSelect = || do
			client.view.zoomed = not client.view.zoomed
		end,
	}
	args.lines:insert{
		text = 'Done',
		onSelect = || self:close(),
	}
	Client.MapOptionsWindow.super.init(self, args)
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

	-- used by world map for random battles
	self.worldEncounterStepCounter = 0
end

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

	local winstack = self.army?.winstack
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
	if not ent then
		trace'*** DANGER your army has no leader!!! is it empty??? ***'
		return
	end

	-- TODO do we ever want the client on a stage that its lead ent isn't on?
	-- ... yes
	local stage =
		self.stage	-- manual override, only used in ff6.scene so far...
		or ent.stage

	local walkSpeed = ent.walkSpeed * dt
	if self:btn'y' then walkSpeed *= 2 end

	local walking = false
	local view = self.view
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
				-- armies with .hidden will be skipped
				if not army.hidden then
					self.army = army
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

	if self:btnp'x' then
		yield()	-- wait one frame for btnp to stop
		Client.MapOptionsWindow{client = self}
	end
	if self:btnp'a' then
		ent.seq = nil
		local standPos = ent.standPos + dirForIndex![ent.dirIndex]
		local entsAtPos = stage:entsAtStandPos(standPos:unpack())
		for _,o in ipairs(entsAtPos) do
			if not o.removeMe
			and not (
				o.scriptDeleted
				or o.hidden
				-- army-hidden means 'hide army from menu'
				-- but its characters right now are the unused ones, who should still be visible on world map
				-- does that mean you can still talk to them?
				-- when can't you?
				-- will the airship help me determine that?
				or (o.army and o.army.hidden)
			) then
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
	and (
		math.floor(ent.lastpos.x) ~= math.floor(ent.pos.x)
		or math.floor(ent.lastpos.y) ~= math.floor(ent.pos.y)
		or math.floor(ent.lastpos.z) ~= math.floor(ent.pos.z)
	) then
		-- clear this flag every step
		local gameState = require 'ff6.gamestate'
		gameState.mapFlagSet(gameState.mapFlagIndex.clearWhenPartySteps, false, true)

		if stage.onClientStep then
			stage:onClientStep(ent)
		end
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
	local stage = clientEnt and clientEnt.stage or (scene and scene.stage)	-- TODO make this :getStage()
	if not view.manual and clientEnt then
		-- if we're running an event
		-- and it requested partySetChars() as to who (mid-event) the view should track
		-- then don't track the clientEnt aka battle-party leader
		local eventEnv = require 'ff6.event-env'
		if eventEnv.eventIsRunning()
		and eventEnv.mapPartyChars
		and #eventEnv.mapPartyChars > 0
		then
			-- then track the mapPartyChars leader
			-- this is done in ff6.scene.updateClient
		else
			-- do track the leader
			view.destCenter:set(clientEnt.pos)
		end
	end
	view:setup()

	--updateLightsThisFrame = 0 == 0x1f & peekl(ramaddr'romUpdateCounter')
	updateLightsThisFrame = true

	Lights:beginFrame()

	-- daytime?
	if stage and self.useSunlight then
		Lights:makeSunLight(stage.size)
	else
--[[ light on main client only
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
		stage:draw()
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

	local winstack = self.army?.winstack
	for _,win in ipairs(winstack) do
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

	-- hmm hack for ff6 script fade at the moment...
	if scene and scene.preDrawUI then scene:preDrawUI(client) end

	for _,win in ipairs(winstack) do
		if win.draw then
			win:draw()
		end
	end
--]]

-- [[ hack for showing party / script state
	if key'p' then
		poke(ramaddr'HD2DFlags', 0)
		local x, y = 0, 0
		local newline = ||do
			x = 0
			y += 8
		end
		local txt = |s|do
			text(s, x, y, colors.white, colors.clear, 1, 1)
			x += 8 * #s
			if x > 8*50 then
				newline()
				x = 8
			end
		end
		txt'canTurnCamera=' txt(tostring(self.canTurnCamera)) newline()
		txt'canControlLeader=' txt(tostring(self.canControlLeader)) newline()
		txt'view.manual=' txt(tostring(self.view and self.view.manual)) newline()
		local gameState = require 'ff6.gamestate'
		local eventEnv = require 'ff6.event-env'
		txt'userControl=' txt(tostring(gameState.userControl)) newline()
		txt'screenLocked=' txt(tostring(gameState.screenLocked)) newline()
		txt'curParty=' txt(tostring(gameState.currentPartyIndex)) newline()
		for i,charIndexes in ipairs(gameState.partyCharIndexes) do
			txt('party['..i..'] = {')
			local sep = ''
			for j,charIndex in ipairs(charIndexes) do
				txt(sep)
				txt(tostring(charIndex))
				sep = ', '
			end
			txt'}'
			newline()
		end
		for i,army in ipairs(self.armies) do
			txt('army['..i..'] = {')
			local sep = ''
			for j,ent in ipairs(army.ents) do
				txt(sep)
				sep = ', '
				if gameState.view == ent then
					txt'view'
				else
					local charIndex = gameState.characters:findi(ent)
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
			txt'}'
			newline()
		end
	end
--]]

--[[ hack for showing debug info on world maps
local voxelmapIndexForName = require 'blobs'.voxelmapIndexForName
	if clientEnt
	and stage.voxelmapIndex >= voxelmapIndexForName['World of Balance Cube Side 1']
	and stage.voxelmapIndex <= voxelmapIndexForName['World of Balance Cube SouthPole']
	then
		local x,y,z = clientEnt.standPos:unpack()
		x = math.clamp(x, 0, 143)
		y = math.clamp(y, 0, 143)
		local worldSide = stage.voxelmapIndex - voxelmapIndexForName['World of Balance Cube Side 1']
		local addr = blobaddr('data', dataBlobIndexForName.worldTilePropLayout) + ((x + 144 * (y + 144 * worldSide)) << 2)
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

		local randomBattleOption = require 'ff6.monster-formations'.randomBattleOptions![1+encounterOptionsIndex]
		for i=0,3 do
			local formationIndex = randomBattleOption![1+i]
			local chooseFromNextFour = randomBattleOption.chooseFromNextFour
			if not formationIndex then
				txt('formation '..i..': -')
			else
				txt('formationIndex '..tostring(formationIndex))
				local formation = require 'ff6.monster-formations'.formations[1+formationIndex]
				local s = ''
				local sep = ''
				for j=1,6 do
					local monsterIndex = formation.monsters[j]
					if monsterIndex then
						local monsterStats = require 'monsterstats'.monsterStats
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

Client.closeAllWindows = |:|do
	for _,army in ipairs(self.armies) do
		army:closeAllWindows()
	end
end

-- add save/load functions...
require 'save'(Client)

return Client
