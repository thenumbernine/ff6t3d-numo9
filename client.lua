Client = class()
Client.maxArmySize = 4

WindowLine = class()
WindowLine.text = ''
WindowLine.init = |:,args|do
	if type(args) == 'string' then args = {text = args} end
	self.text = args.text
	self.cantSelect = args.cantSelect		-- true <-> cursor skips this line
	self.onSelect = args.onSelect			-- callback <-> on pressing 'a' on this line
	self.disabled = args.disabled			-- callback <-> if 'true', shows grey and can't 'a' on this line (but still can select hmm....)
--trace('WindowLine', self.text, self.cantSelect, self.onSelect, self.disabled)
end

Window = class()
Window.init = |:,args|do
	args ??= {}
	self.fixed = args.fixed
	self.currentLine = 1
	self.firstLine = 1
	self.pos = (args.pos or vec2(1,1)):clone()
	self.size = (args.size or vec2(1,1)):clone()
	self:refreshBorder()
	self:setLines(args.lines or {})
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
Window.moveCursor = |:,ch|do
	if #self.selectableLines == 0 then
		self.currentLine = 1
	else
		if ch == 'down' then
			self.currentLine = self.currentLine % #self.selectableLines + 1
		elseif ch == 'up' then
			self.currentLine = (self.currentLine - 2) % #self.selectableLines + 1
		end
		local row = self.selectableLines[self.currentLine].row
		if row < self.firstLine then
			self.firstLine = row
		elseif row > self.firstLine + (self.size.y - 3) then
			self.firstLine = row - (self.size.y - 3)
		end
	end
end
Window.chooseCursor = |:|do
	if #self.selectableLines > 0 then
		self.currentLine = (self.currentLine - 1) % #self.selectableLines + 1
		local line = self.selectableLines[self.currentLine]
		local disabled
		if line.disabled then
			disabled = line:disabled()
		end
		if not disabled then
			if line.onSelect then line.onSelect() end
		end
	end
end
Window.draw = |:|do
	ui:drawWindow(self.border)
	local box = box2(self.border.min+1, self.border.max-1)
	local cursor = box.min - 1
	local i = self.firstLine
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
		if not self.noInteraction
		and line == self.selectableLines[self.currentLine]
		then
			text('>', cursor.x * 8, cursor.y * 8, colors.white, colors.clear)
		end
		text(line.text, (cursor.x + 1) * 8, cursor.y * 8, disabled and colors.darkgrey or colors.white, colors.clear)
		cursor.y += 1
		i += 1
	end
end

DoneWindow = Window:subclass()
DoneWindow.refresh = |:,text|do
	self:setLines{text}
end

local ClientBaseWindow
ClientBaseWindow = Window:subclass()
ClientBaseWindow.init = |:,args|do
	ClientBaseWindow.super.init(self, args)
	self.client = args!.client
	self.army = self.client.army
end

CmdState = class()
CmdState.init = |:,args| do
	self.client = args!.client
end
CmdState.update=|:|do
	local client = self!.client
	local ch
	if btnp'up' then
		ch = 'up'
	elseif btnp'down' then
		ch = 'down'
	elseif btnp'left' then
		ch = 'left'
	elseif btnp'right' then
		ch = 'right'
	elseif btnp'a' then
		ch = 'a'
	elseif btnp'b' then
		ch = 'b'
	elseif btnp'x' then
		ch = 'x'
	elseif btnp'y' then
		ch = 'y'
	else
		return
	end
	if client.dead then
		if not QuitCmdState:isa(client:getState()) then
			client:pushState(QuitCmdState{client = client})
		end
	end
	if client.dead and not QuitCmdState:isa(client:getState()) then return end
	if self.cmds then
		local cmd = self.cmds[ch]
		if cmd then
			local disabled
			if cmd.disabled then
				disabled = cmd:disabled()
			end
			if not disabled then
				cmd:exec(client, ch)
			end
		end
	end
end



local RecruitCmdState = CmdState:subclass()
RecruitCmdState.init = |:,args| do
	RecruitCmdState.super.init(self, args)

	self.doneWin = DoneWindow{
		client = self.client,
		lines = {'Cancel'},
	}

	local cmdRecruit = {
		name = 'Recruit',
		exec = |cmd, client, ch|do
			if #client.army.ents >= Client.maxArmySize then
				client:dialog"party is full"
			else
				local view = client.view
				local dirIndex = (dirIndexForName[ch] + math.round(view.destAngle / 90) - 1) & 3
				local standPos = client.army.leader.standPos + dirForIndex![dirIndex]
				if stage.bbox:contains(standPos) then
					local armies = table()
					for _,ent in ipairs(entsAtPos(standPos:unpack())) do
						if ent.army ~= client.army
						and ent.army.affiliation == client.army.affiliation
						then
							armies:insertUnique(ent.army)
						end
					end

					-- TODO what was this supposed to do, because I'm glad it's not doing anything...
					if #armies then
						for _,army in ipairs(armies) do
							client.army:addArmy(army)
						end
					end
				end
			end
			client:popState()
		end,
	}

	self.cmds = {
		up = cmdRecruit,
		down = cmdRecruit,
		left = cmdRecruit,
		right = cmdRecruit,
		a = cmdPopState,
	}
end
RecruitCmdState.draw = |:, client|do
	self.doneWin:draw()
end

MapOptionsWindow = ClientBaseWindow:subclass()
MapOptionsWindow.init = |:,args|do
	MapOptionsWindow.super.init(self, args)
	self:refresh()
end
MapOptionsWindow.refresh = |:|do
	local lines = table()
	local client = self.client
	lines:insert{
		text = 'Status',
		onSelect = || client:pushState(Client.ArmyCmdState{client = client}),
	}
	lines:insert{
		text = 'Inspect',
		onSelect = || client:pushState(InspectCmdState{client = client}),
	}
	--[[ TODO this through windows / dialog / interact button
	if #client.army.ents < Client.maxArmySize then
		lines:insert{
			text = 'Recruit',
			onSelect = ||do
				if #client.army.ents < Client.maxArmySize then
					client:pushState(RecruitCmdState{client = client})
				end
			end,
		}
	end
	--]]
	--[[ TODO quit-to-title
	lines:insert{
		text = 'Quit',
		onSelect = || client:pushState(QuitCmdState{client=client}),
	}
	--]]
	lines:insert{
		text = 'Done',
		onSelect = || client:popState(),
	}
	self:setLines(lines)
end

local refreshWinPlayers = |client| do
	local player = client.army.ents[client.armyWin.currentLine]
	for _,field in ipairs{'statWin','equipWin','itemWin'} do
		local win = client[field]
		win.player = player
	end
end

ArmyWindow = ClientBaseWindow:subclass()
ArmyWindow.refresh = |:|do
	local lines = table()
	for _,ent in ipairs(self.army.ents) do
		lines:insert(ent.name)
	end
	self:setLines(lines)
end
ArmyWindow.moveCursor = |:,ch|do
	ArmyWindow.super.moveCursor(self, ch)
	refreshWinPlayers(self.client)
	self.client.statWin:refresh()
end

local shorthandStat = {
	level = 'Lv. ',
	exp = 'Exp.',
	hpMax = 'HP  ',
	speed = 'Spd.',
	physPower = 'Atk.',
	physDefense = 'Def.',
	hitChance = 'Hit%',
	physEvade = 'Ev.%',
}
StatWindow = ClientBaseWindow:subclass()
StatWindow.noInteraction = true
StatWindow.refresh = |:,field,equip|do
	local recordStats = |dest|do
		local stats = table()
		for _,field in ipairs(self.player.statFields) do
			stats[field] = self.player:stat(field)
		end
		return stats
	end
	local currentStats = recordStats()
	local equipStats
	if field then
		local lastEquip = self.player[field]
		self.player[field] = equip
		equipStats = recordStats()
		self.player[field] = lastEquip
	end
	local lines = table()
	for _,field in ipairs(self.player.statFields) do
		local fieldName = shorthandStat[field]or field
		local value = currentStats[field]
		if equipStats and equipStats[field] then
			local dif = equipStats[field] - currentStats[field]
			if dif ~= 0 then
				local sign = dif>0 and'+'or''
				value = '('..sign..dif..')'
			end
		end
		if self.client.army.battle and field == 'hpMax' then
			value = self.player.hp..'/'..value
		end
		local s = fieldName..' '..value
		lines:insert(s)
	end
	lines:insert('gold '..self.client.army.gold)

	self:setLines(lines)

	self:setPos(vec2(1,10))
	self.size.x = ui.size.x
	self:refreshBorder()
end

local equipFieldIcons = {
	equipLHand = '\132',
	equipRHand = '\141',
	equipBody = '\143',
	equipHead = '\142',
	equipRelic1 = '?',
	equipRelic2 = '?',
	equipEsper = '?',

}
EquipWindow = ClientBaseWindow:subclass()
EquipWindow.refresh = |:|do
	local lines = table()
	local width = 0
	for _,field in ipairs(self.player.equipFields) do
		local fieldName = equipFieldIcons[field]or field
		width = math.max(width, #fieldName)
	end
	for _,field in ipairs(self.player.equipFields) do
		local fieldName = equipFieldIcons[field]or field
		local s = (' '):rep(width - #fieldName)..fieldName..': '
		local equip = self.player[field]
		if equip then
			s ..= equip.name
		else
			s ..= '[Empty]'
		end
		lines:insert(s)
	end
	self:setLines(lines)
end

local refreshEquipStatWin = |client| do
	local item = client.itemWin.items[client.itemWin.currentLine]
	if item then
		local field = client.itemWin.player.equipFields![client.equipWin.currentLine]
		if field then
			client.statWin:refresh(field, item)
		end
	end
end

ItemWindow = ClientBaseWindow:subclass()
ItemWindow.moveCursor = |:,ch|do
	ItemWindow.super.moveCursor(self, ch)
	if Client.ChooseEquipCmdState:isa(self.client:getState()) then
		refreshEquipStatWin(self.client)
	end
end
ItemWindow.chooseCursor = |:|do
	local client = self.client
	ItemWindow.super.chooseCursor(self)
	if Client.ChooseEquipCmdState:isa(client:getState()) then
		local player = client.equipWin.player
		local field = player.equipFields![client.equipWin.currentLine]
		local equip = client.itemWin.items[client.itemWin.currentLine]
		if player[field] == equip then
			player:setEquip(field, nil)
		else
			player:setEquip(field, equip)
		end
		client.equipWin:setPos(vec2(3, 3))
		client.equipWin:refresh()
		client.itemWin:refresh(|item|do
			return player:canEquip(field, item)
		end)
		--client.itemWin:setPos(vec2(client.equipWin.border.max.x+1, client.equipWin.border.min.y))
		--client.itemWin:setPos(vec2(client.equipWin.border.min.x, client.equipWin.border.max.y+1))
		client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
		refreshEquipStatWin(client)
	end
end
ItemWindow.refresh = |:,filter|do
	local lines = table()
	self.items = table()
	for _,item in ipairs(self.client.army.items) do
		local good = true
		if filter then
			good = filter(item)
		end
		if good then
			self.items:insert(item)
			lines:insert(item.name)
		end
	end

	for _,player in ipairs(self.client.army.ents) do
		for _,field in ipairs(player.equipFields) do
			if player[field] then
				local index = self.items:find(player[field])
				if index then
					lines[index] = lines[index] .. ' (E)'
				end
			end
		end
	end

	self:setLines(lines)
end

BattleWindow = ClientBaseWindow:subclass()
BattleWindow.refresh = |:|do
	local client = self.client
	local currentEnt = client.army.currentEnt
	local lines = table()

	-- TODO in the original this isn't reached, why is it now?
	if not currentEnt then
		self:setLines(lines)
		return
	end

	lines:insert{
		text = 'Move',
		onSelect = || client:pushState(BattleMoveCmdState{client = client}),
		disabled = || currentEnt.movesLeft == 0,
	}

	-- TODO here 'Act' or insert its sub-actions here:
	lines:insert{
		text = 'Attack',
		onSelect = || client:pushState(FightCmdState{client = client}),
		disabled = || currentEnt.acted,
	}
	-- TODO make use-item a skill?
	lines:insert{
		text = 'Item',
		onSelect = || client:pushState(Client.ItemCmdState{
			client = client,
		}),
		disabled = || currentEnt.acted
			-- or #client.army.items == 0
		,
	}
--[[ TODO pick up ... move-find ... always enabled?
	local getEnt
	for _,ent in ipairs(entsAtPos(currentEnt.standPos:unpack())) do
		if ent.get then
			getEnt = true
			break
		end
	end
	if getEnt then
		lines:insert{
			text = 'Pick Up',
			onSelect = ||do
				for _,ent in ipairs(entsAtPos(currentEnt.standPos:unpack())) do
					if ent.get then
						currentEnt.movesLeft = 0
						ent:get(currentEnt)
					end
				end
			end,
		}
	end
--]]
	lines:insert{
		text = 'Done',
		onSelect = || currentEnt:endTurn(),
	}
	lines:insert{
		text = 'Status',
		onSelect = || client:pushState(Client.ArmyCmdState{client = client}),
	}
	lines:insert{
		text = 'Inspect',
		onSelect = || client:pushState(InspectCmdState{client = client}),
	}
	--[[ TODO quit-to-title
	lines:insert{
		text = 'Quit',
		onSelect = || client:pushState(QuitCmdState{client = client}),
	}
	--]]
	self:setLines(lines)
end


local cmdPopState = {
	name = 'Done',
	exec = |cmd, client, ch| client:popState(),
}

local makeCmdPushState = |name, makeState, disabled|do
	return {
		name = name,
		exec = |cmd, client, ch|
			client:pushState(assert(makeState(client))),
		disabled = disabled,
	}
end

local makeCmdWindowMoveCursor = |getWin|do
	return {
		name = 'Scroll',
		exec = |cmd,client,ch|do
			local win = getWin(client)
			win:moveCursor(ch)
		end,
	}
end

local makeCmdWindowChooseCursor = |getWin|do
	return {
		name = 'Choose',
		exec = |cmd,client,ch|do
			local win = getWin(client)
			win:chooseCursor()
		end,
	}
end

local refreshStatusToInspect = |client, inspectPos|do
	local ents = entsAtPos(inspectPos:unpack())
	if #ents>0 then
		local ent = ents[tstamp()%#ents+1]
		client.statWin.player = ent
		client.statWin:refresh()
	else
		client.statWin:setLines{'>Close'}
	end
end

-- expects input to be integer'd
hiliteTileSurface = |x,y,z, color| do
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

	line3d(
		(x    ) * 16, (y    ) * 16, (z + .5 + zLL + 1e-2) * 16,
		(x + 1) * 16, (y    ) * 16, (z + .5 + zRL + 1e-2) * 16, color)
	line3d(
		(x + 1) * 16, (y    ) * 16, (z + .5 + zRL + 1e-2) * 16,
		(x + 1) * 16, (y + 1) * 16, (z + .5 + zRR + 1e-2) * 16, color)
	line3d(
		(x + 1) * 16, (y + 1) * 16, (z + .5 + zRR + 1e-2) * 16,
		(x    ) * 16, (y + 1) * 16, (z + .5 + zLR + 1e-2) * 16, color)
	line3d(
		(x    ) * 16, (y + 1) * 16, (z + .5 + zLR + 1e-2) * 16,
		(x    ) * 16, (y    ) * 16, (z + .5 + zLL + 1e-2) * 16, color)

	tri3d(
		(x + 0) * 16, (y + 0) * 16, (z + .5 + zLL + 1e-2) * 16,
		(x + 1) * 16, (y + 0) * 16, (z + .5 + zRL + 1e-2) * 16,
		(x + 1) * 16, (y + 1) * 16, (z + .5 + zRR + 1e-2) * 16, color)
	tri3d(
		(x + 1) * 16, (y + 1) * 16, (z + .5 + zRR + 1e-2) * 16,
		(x + 0) * 16, (y + 1) * 16, (z + .5 + zLR + 1e-2) * 16,
		(x + 0) * 16, (y + 0) * 16, (z + .5 + zLL + 1e-2) * 16, color)
end

-- TODO CmdState parent class
-- have it calc / display highlight tiles upon ctor
-- also have it store client on ctor
local CursorCmdState = CmdState:subclass()
CursorCmdState.init = |:,args|do
	CursorCmdState.super.init(self, args)

	local client = self.client
	local army = client!.army
	self.ent = army.currentEnt or army!.leader
	self.cursorPos = args.cursorPos or self.ent.standPos:clone()

	-- override anything
	if args then
		for k,v in pairs(args) do
			self[k] = v
		end
	end

	-- TODO buttons/options for up/down?
	-- should I add L/R buttons?
	local cmdMove = {
		name = 'Move',
		exec = |cmd, client, ch|do
			local view = self.client.view
			local dirIndex = (dirIndexForName[ch] + math.round(view.destAngle / 90) - 1) & 3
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
		end,
	}

	self.cmds = {
		up = cmdMove,
		down = cmdMove,
		left = cmdMove,
		right = cmdMove,
		a = {
			name = 'OK',
			exec = |cmd, client, ch| self?:onOK(),
		},
		-- always allow pop state?  nah.
		-- move-cmd doesn't want to pop state mid animation
		--b = cmdPopState,
	}

	self?:onMove()
end
CursorCmdState.draw3D = |:|do
	--if (time() * 10) % 2 >= 1 then return end
	local x,y,z = self.cursorPos:unpack()
	hiliteTileSurface(x,y,z, colors.red)
end

InspectCmdState = CursorCmdState:subclass()
InspectCmdState.draw = |:| do
	self.client.statWin:draw()
end
InspectCmdState.onMove = |:| do
	refreshStatusToInspect(self.client, self.cursorPos)
end
InspectCmdState.onOK = |:| do
	self.client:popState()
end

Client.ChooseEquipCmdState = CmdState:subclass()
Client.ChooseEquipCmdState.init = |:, args| do
	Client.ChooseEquipCmdState.super.init(self, args)
	local client = self.client
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|| client.itemWin),
		down = makeCmdWindowMoveCursor(|| client.itemWin),
		a = makeCmdWindowChooseCursor(|| client.itemWin),
	}
	local player = client.equipWin.player
	local field = player.equipFields![client.equipWin.currentLine]
	client.itemWin:refresh(|item|do
		return player:canEquip(field, item)
	end)
	client.itemWin.currentLine = 1
	if player[field] then
		client.itemWin.items:find(player[field])
	end
	refreshEquipStatWin(client)
	client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
end
Client.ChooseEquipCmdState.draw = |:|do
	self.client.itemWin:draw()
end

Client.EquipCmdState = CmdState:subclass()
Client.EquipCmdState.init = |:,args| do
	Client.EquipCmdState.super.init(self, args)
	local client = self.client
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|| client.equipWin),
		down = makeCmdWindowMoveCursor(|| client.equipWin),
		right = makeCmdPushState('Choose', || Client.ChooseEquipCmdState{client = client}),
		a = makeCmdPushState('Choose', || Client.ChooseEquipCmdState{client = client}),
		b = cmdPopState,
	}
	client.statWin:refresh()
	client.equipWin:setPos(vec2(3, 3))
	client.equipWin:refresh()
end
Client.EquipCmdState.draw = |:|do
	local client = self.client
	client.statWin:draw()
	client.equipWin:draw()
end

Client.ItemCmdState = CmdState:subclass()
Client.ItemCmdState.init = |:,args| do
	Client.ItemCmdState.super.init(self, args)
	local client = self.client
	self.cmds = {
		up = makeCmdWindowMoveCursor(|| client.itemWin),
		down = makeCmdWindowMoveCursor(|| client.itemWin),
		left = cmdPopState,
		a = {
			-- TODO instead of use -> player -> item
			-- how about the old fashioned item -> player (to use on)
			name = 'Use',
			exec = |cmd,client,ch|do
				local player = client.itemWin.player
				if #client.itemWin.items == 0 then return end
				client.itemWin.currentLine = (client.itemWin.currentLine - 1) % #client.itemWin.items + 1
				local item = client.itemWin.items[client.itemWin.currentLine]
				if item.type == 'Item' then
					-- TODO action or something
					item:use(client.army.currentEnt)
					player.army:removeItem(item)
					client.itemWin:refresh()
				end
			end,
		},
	}
	--client.itemWin:setPos(vec2(1,1))
	client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
	client.itemWin:refresh()
end
Client.ItemCmdState.draw = |:|do
	self.client.itemWin:draw()
end

Client.DropItemCmdState = CmdState:subclass()
Client.DropItemCmdState.init = |:, args| do
	Client.DropItemCmdState.super.init(self, args)
	local client = self.client
	self.cmds = {
		up = makeCmdWindowMoveCursor(|| client.itemWin),
		down = makeCmdWindowMoveCursor(|| client.itemWin),
		left = cmdPopState,
		a = {
			name = 'Drop',
			exec = |cmd, client, ch|do
				if #client.army.items == 0 then return end
				client.itemWin.currentLine = (client.itemWin.currentLine - 1) % #client.army.items + 1
				local item = client.itemWin.items[client.itemWin.currentLine]
				client.army:removeItem(item)
				if #client.army.items > 0 then
					client.itemWin.currentLine = (client.itemWin.currentLine - 1) % #client.army.items + 1
				end
				client.itemWin:refresh()
			end,
		},
	}
	--client.itemWin:setPos(vec2(1,1))
	client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
	client.itemWin:refresh()
end
Client.DropItemCmdState.draw = |:|do
	self.client.itemWin:draw()
end

-- TODO I've got so many of these ...
-- args = window args, except client which is cmdstate arg too
local pushChooseListWinCmdState = |args| do
	local win = Window(args)
	args!.client:pushState(
		Client.ChooseWindowCmdState{
			client = args!.client,
			cancel = true,	-- 'b' cancels
			cancelLeft = true,	-- left cancels (quick arrow navigation)
			okRight = true,
			win = win,
		}
	)
	return win
end

PlayerWindow = ClientBaseWindow:subclass()
PlayerWindow.init = |:,args|do
	PlayerWindow.super.init(self, args)
	local client = self.client
	local ent = args!.ent
	local refreshPlayerWin
	refreshPlayerWin = ||
		self:setLines{
			{
				text = 'Equip',
				onSelect = ||
					client:pushState(Client.EquipCmdState{
						client = client
					}),
			},
			{
				-- TODO instead of use -> player -> item
				-- how about the old fashioned item -> player (to use on)
				text = 'Item',
				onSelect = ||
					client:pushState(Client.ItemCmdState{
						client = client
					}),
			},
			{
				text = 'Job : '..(ent?.job?.name ?? '-'),
				onSelect = ||
					pushChooseListWinCmdState{
						client = client,
						pos = vec2(3,3),
						lines = table.mapi(jobs, |job, i, t|  do
							local jobInfo = ent.jobInfo[job.name]
							if jobInfo and jobInfo.unlocked then
								return {
									text = tostring(job.name),
									onSelect = ||do
										ent:setJob(job)
										client:popState()
										refreshPlayerWin()
									end,
								}, #t+1
							end
						end),
					},
			},
			{
				text = 'Skills',
				onSelect = ||do
					local skillFieldWin = pushChooseListWinCmdState{
						client = client,
						pos = vec2(3,3),
					}

					local skillFieldIcons = {
						skillCommand = 'Cmd',
						skillPassive1 = '1',
						skillPassive2 = '2',
						skillPassive3 = '3',
					}


					local refreshSkillFieldWin
					refreshSkillFieldWin = ||
						skillFieldWin:setLines(Unit.skillFields:mapi(|skillField| {
							text = skillFieldIcons[skillField]..': '..(ent[skillField]?.name ?? '-'),
							onSelect = || do
								local skillList = table()

								for _,job in ipairs(jobs) do
									local jobInfo = ent.jobInfo[job.name]
									if jobInfo and jobInfo.unlocked then
										for _,skill in ipairs(job.skills) do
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

								pushChooseListWinCmdState{
									client = client,
									pos = vec2(3,3),
									lines = skillList:mapi(|skill| {
										text = tostring(skill.name),
										onSelect = ||do
											ent:setSkill(skillField, skill)

											-- close skill list
											client:popState()

											-- refresh skill field display
											refreshSkillFieldWin()
										end,
									}),
								}
							end,
						}))
					refreshSkillFieldWin()
				end,
			},
			{
				-- TODO move this into the item menu? or nah not at all?
				text = 'Drop Item',
				onSelect = ||
					client:pushState(Client.DropItemCmdState{
						client = client
					}),
			},
		}
	refreshPlayerWin()
end

local PlayerCmdState = CmdState:subclass()
PlayerCmdState.init = |:, args| do
	PlayerCmdState.super.init(self, args)
	self.win = PlayerWindow{
		client = self.client,
		ent = args!.ent,
	}
	self.win:setPos(vec2(
		self.client.armyWin.border.min.x+1,
		self.client.armyWin.border.min.y+1)
	)
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|| self.win),
		down = makeCmdWindowMoveCursor(|| self.win),
		right = makeCmdWindowChooseCursor(|| self.win),
		a = makeCmdWindowChooseCursor(|| self.win),
	}
end
PlayerCmdState.draw = |:, client|do
	self.win:draw()
end

Client.ArmyCmdState = CmdState:subclass()
Client.ArmyCmdState.init = |:,args|do
	Client.ArmyCmdState.super.init(self, args)
	local client = self.client
	local openPlayerWin = ||do
		local ent = client.army.ents[client.armyWin.currentLine]
		return PlayerCmdState{
			client = client,
			ent = ent,
		}
	end
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|| client.armyWin),
		down = makeCmdWindowMoveCursor(|| client.armyWin),
		right = makeCmdPushState('Player', openPlayerWin),
		a = makeCmdPushState('Player', openPlayerWin),
	}
	refreshWinPlayers(client)
	client.statWin:refresh()
	client.armyWin:setPos(vec2(1, 1))
	client.armyWin:refresh()

	-- TODO why did I ever pasue this here?
	--game.paused = true
end
Client.ArmyCmdState.draw = |:|do
	local client = self.client
	--game.paused = false
	client.statWin:draw()
	client.armyWin:draw()
end

local MapOptionsCmdState = CmdState:subclass()
MapOptionsCmdState.init = |:,args| do
	MapOptionsCmdState.super.init(self, args)
	self.win = MapOptionsWindow{client = self.client}
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|| self.win),
		down = makeCmdWindowMoveCursor(|| self.win),
		right = makeCmdWindowChooseCursor(|| self.win),
		a = makeCmdWindowChooseCursor(|| self.win),
		b = cmdPopState,
	}
end
MapOptionsCmdState.draw = |:, client|do
	self.win:refresh()
	self.win:draw()
end


-- a cmdstate for a window that just shows text
-- not for picking options.
local WindowCmdState = CmdState:subclass()
WindowCmdState.init = |:, args| do
	WindowCmdState.super.init(self, args)
	self.win = args!.win
	self.cmds = {
		up = makeCmdWindowMoveCursor(|| self.win),
		down = makeCmdWindowMoveCursor(|| self.win),
		a = cmdPopState,
	}
end
WindowCmdState.draw = |:| do
	self.win?:refresh()
	self.win:draw()
end

--[[ open a dialog box, wait for prompt
args = window args
if args is a string then that's the window's lines
--]]
Client.dialog = |:, args| do
	if type(args) == 'string' then args = {lines={args}} end

	-- wait for btnp a to clear
	--flip()	-- flip is in fact just coroutine.yield cuz all the game update code is run on a separate thread
	coroutine.yield()

	self:pushState(
		WindowCmdState{
			client = self,
			win = Window(args),
		}
	)
end

-- a cmdstate for a window that lets you choose an option
Client.ChooseWindowCmdState = CmdState:subclass()
Client.ChooseWindowCmdState.init = |:, args| do
	Client.ChooseWindowCmdState.super.init(self, args)
	self.win = args!.win
	self.cmds = {
		up = makeCmdWindowMoveCursor(|| self.win),
		down = makeCmdWindowMoveCursor(|| self.win),
		left = args.cancelLeft and cmdPopState or nil,
		right = args.okRight and makeCmdWindowChooseCursor(|| self.win) or nil,
		a = makeCmdWindowChooseCursor(|| self.win),
		b = args.cancel and cmdPopState or nil,
	}
end
Client.ChooseWindowCmdState.draw = |:, client|do
	self.win?:refresh()
	self.win:draw()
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

	local result
	local done

	args ??= {}
	args.lines = table()
	if header then
		args.lines:insert{
			text = header,
			cantSelect = true,
		}
	end
	for _,option in ipairs(options) do
		args.lines:insert{
			text = option,
			onSelect = || do
				result = option
				done = true
			end,
		}
	end

	local win = Window(args)
	-- TODO save this cmdstate index ....
	local state = Client.ChooseWindowCmdState{
		client = self,
		win = win,
	}
	self:pushState(state)

	while not done do
		coroutine.yield()
	end

	-- TODO this should remove the state from the cmdstack *only if* it's the one we inserted
	self:popState()

	return result
end


local stepHeight = .5 + epsilon
Client.MainCmdState = CmdState:subclass()
Client.MainCmdState.update = |:|do
	local client = self.client
	-- don't do walk when in battle ... or assert false?
	local army = client.army
	if army.battle then return end
	local ent = army.leader

	local walkSpeed = ent.walkSpeed * dt
	ent.walking = false
	local view = client.view
	local oldX, oldY, oldZ = ent.pos:unpack()
	local newX, newY, newZ = oldX, oldY, oldZ
	if not btn'y' then
		if btn'up' then
			ent.dirIndex = (dirIndexForName.up + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			ent.walking = true
		end
		if btn'down' then
			ent.dirIndex = (dirIndexForName.down + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			ent.walking = true
		end
		if btn'left' then
			ent.dirIndex = (dirIndexForName.left + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			ent.walking = true
		end
		if btn'right' then
			ent.dirIndex = (dirIndexForName.right + math.round(view.destAngle / 90) - 1) & 3
			local dir = dirForIndex![ent.dirIndex]
			newX += walkSpeed * dir.x
			newY += walkSpeed * dir.y
			ent.walking = true
		end
	end
	if btnp'x' then	-- aka cmd 'x'
		local cmd = makeCmdPushState('Status', || MapOptionsCmdState{client = client})
		flip()	-- wait one frame for btnp to stop
		cmd:exec(client, 'x')
	end
	if btnp'a' then
		local standPos = ent.standPos + dirForIndex![ent.dirIndex]
		for _,o in ipairs(entsAtStandPos(standPos:unpack())) do
			if o.say then
				ent.walking = false
				fork(|| do
					coroutine.yield()
					client:dialog{lines={o.say}}
				end)
			elseif o.onAct then
				fork(|| do
					o:onAct(ent)
				end)
			end
		end
	end

	ent.seq = ent.walking and 'walk' or 'stand'

	if ent.onground and btnp'b' then
		ent.jumpTime = time()
	end


	-- test horizontal movement first

	local ioldX, ioldY, ioldZ = math.floor(oldX), math.floor(oldY), math.floor(oldZ)
	local inewX, inewY, inewZ = math.floor(newX), math.floor(newY), math.floor(newZ)
	local inewStandZ = ent.standPos.z

	-- TODO move one dimension at a time, so we don't jump through diagonals?
	-- or should we walk back integration to find the dt of collision, more difficult...
	if ent.walking then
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
		if time() < ent.jumpTime + jumpDuration and btn'b' then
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
	ent.lastpos:set(ent.pos:unpack())

	Client.MainCmdState.super.update(self)
end

CursorTilesCmdState = CursorCmdState:subclass()
CursorTilesCmdState.init = |:, args| do
	CursorTilesCmdState.super.init(self, args)
	self.getTiles = args.getTiles
	self.tiles = args.tiles or (self.getTiles and self:getTiles())
end
CursorTilesCmdState.draw3D = |:|do
	CursorCmdState.draw3D(self)

	-- show selected tiles
	blend(1)	-- average
	for _,tile in ipairs(self.tiles) do
		hiliteTileSurface(tile.pos:unpack())
	end
	blend(-1)
end
CursorTilesCmdState.onOK = |:|do
	-- only if it's a valid tile then pop state
	local _, tile = self.tiles:find(nil, |tile| tile.pos == self.cursorPos)
	if not tile then return end
	self:onPickTile(tile)
end

BattleMoveCmdState = CursorTilesCmdState:subclass()
BattleMoveCmdState.getTiles = |:|do
	local army = self.client.army
	--local searchRadius = 3	-- TODO bounding bbox?
	return stage:calcMoveTiles{
		start = self.cursorPos,
		horz = 3,
		vert = 3,
		occludeEnemies = true,
		armies = army.battle.armies,
		currentArmy = army,
	}
end
BattleMoveCmdState.onPickTile = |:, tile| do
	-- TODO disable BattleMoveCmdState while we wait ...
	-- disalbe everything while we wait ...

	-- animate walk movement to here:
	fork(|| do
		local ent = self.ent
		local client = self.client
		local path = tile.path

		local startTime = time()
		local lastSeq = ent.seq
		local lastFrame = ent.frameIndex
		ent.seq = 'walk'
		ent.frameIndex = nil

		coroutine.yield()

		while true do
			local t = time()
			local dt = t - startTime
			dt = dt * 4	-- 1/4 a second on each tile
			local index = math.floor(dt)
			local frac = dt - index
			index = index + 1		-- because lua is 1-based
			if index >= #path then break end

			local src = path[index]
			local dst = path[index+1]
			local delta = dst - src
			-- TODO path's pos's are standpos's ...
			-- TODO fractional setStandPos. ..
			ent:lookAt(dst:unpack())
			ent.pos = src + delta * frac
			ent.pos.z += 1	-- TODO slopes ...
			ent.pos.x = ent.pos.x + .5
			ent.pos.y = ent.pos.y + .5
			coroutine.yield()
		end

		ent.seq = lastSeq
		ent.frameIndex = lastFrame

		ent:setStandPos(tile.pos:unpack())

		local result = client:prompt{'Ok', 'Cancel'}
		if result == 'Ok' then
			ent.movesLeft = 0
		elseif result == 'Cancel' then
			ent:setStandPos(ent.turnStartPos:unpack())
			ent.movesLeft = ent:stat'move'
		end

		-- TODO remove our BattleMoveCmdState
		-- or for now assert it's there ...
		client:popState()
	end)
end


-- TODO actions in general
FightCmdState = CursorTilesCmdState:subclass()
FightCmdState.getTiles = |:| do
	local army = self.client.army
	local tiles = stage:calcTargettingTiles{
		start = self.cursorPos,
		horz = 1,
		vert = 3,
		armies = army.battle.armies,
		--entsToIgnore = ...
	}:mapi(|tilePos| {pos=tilePos})
	self.cursorPos += dirForIndex![self.ent.dirIndex]
	return tiles
end
FightCmdState.onPickTile = |:, tile| do
	-- TODO fight animation
	local client = self.client
	client.army.currentEnt:attackPos(tile.pos)
	client:popState()
end


-- used by army.lua
-- has to be a subclass for detection's sake
BattleCmdState = Client.ChooseWindowCmdState:subclass()
BattleCmdState.init = |:,args| do
	args.win = BattleWindow{client = args!.client}
	BattleCmdState.super.init(self, args)
end


local QuitWindow = Window:subclass()
QuitWindow.init = |:,args|do
	local client = args!.client
	QuitWindow.super.init(self, args)
	self:setLines{
		{text = 'Quit?', cantSelect = true},
		{text = '-----', cantSelect = true},
		{text = 'Yes', onSelect = ||do
			-- TODO exit to title or something
		end},
		{text = 'No', onSelect = || client:popState()},
	}
end

local QuitCmdState = CmdState:subclass()
QuitCmdState.init = |:,args| do
	QuitCmdState.super.init(self, args)
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|| self.win),
		down = makeCmdWindowMoveCursor(|| self.win),
		a = makeCmdWindowChooseCursor(|| self.win),
	}

	self.win = QuitWindow{client = self.client}
end
QuitCmdState.draw = |:, client| self.win:draw()

Client.pushState = |:, state|do
	self.cmdstack:insert(state)
end

Client.popState = |:|do
	self.cmdstack:remove()
end

Client.getState = |:| self.cmdstack:last()

Client.removeToState = |:,test|do
	for i=#self.cmdstack,1,-1 do
		local state = self.cmdstack[i]
		if test(state) then
			for j=i+1,#self.cmdstack do
				self.cmdstack[j] = nil
			end
			return
		end
	end
end

Client.init = |:|do
	self.view = View()
	self.army = ClientArmy(self)
	self.cmdstack = table()
	self.armyWin = ArmyWindow{client = self}
	self.statWin = StatWindow{client = self}
	self.equipWin = EquipWindow{client = self}
	self.itemWin = ItemWindow{client = self}
	self:pushState(Client.MainCmdState{client = self})
end

Client.update = |:|do
	-- all cmd states get this:
	if btn'y' then
		if btnp'left' then
			self.view.destAngle += 90
		elseif btnp'right' then
			self.view.destAngle -= 90
		end
	end

	if self:getState() then
		self:getState():update()
	end
end

Client.render = |:|do
	local view = self.view

	cls(0xd5)	-- colors.black)
	matident()
	matident(1)
	matortho(0, peekw(ramaddr'screenWidth'), peekw(ramaddr'screenHeight'), 0)

	spr(
		716 | (8 << 10),
		0, 0, 20, 10, nil, nil, nil, nil,
		peekw(ramaddr'screenWidth') / 160,
		peekw(ramaddr'screenHeight') / 80
	)
	cls(nil, true)

	-- TODO change input to 3D
	do
		local src = (self.army.currentEnt or self.army.leader).pos
		view.center:set(src:unpack())
	end
	view:setup()

	--[[ floor?
	map(0, 0, 32, 32, 0, 0, 0, true, 8)
	--]]
	-- [[
	if not hideVoxelMap then
		matpush()
		matscale(16, 16, 16)
		voxelmap(stage.index, 8)
		matpop()
	end
	--]]

	for _,ent in ipairs(ents) do
		ent:draw(self)
	end

	for _,battle in ipairs(battles) do
		view:drawBorder(battle.bbox)
	end

	if self:getState() and self:getState().draw3D then
		self:getState():draw3D(self)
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
						hiliteTileSurface(x,y,z)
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
		hiliteTileSurface(leader.standPos.x, leader.standPos.y, leader.standPos.z, colors.red)
		blend(-1)
	end
--]]

	local aspectRatio = getAspectRatio()
	UI.size.y = math.floor(UI.size.x / aspectRatio)
	UI.bbox.max:set(UI.size)

	matident()
	matident(1)
	matortho(0, UI.size.x * 8, UI.size.y * 8, 0)
	cls(nil, true)

	for _,state in ipairs(self.cmdstack) do
		if state and state.draw then
			state:draw()
		end
	end
	if self:getState() and self:getState().draw then
		self:getState():draw()
	end
end
