Client = class()
Client.maxArmySize = 4

WindowLine = class{
	text = '',
	init = |:,args|do
		if type(args) == 'string' then args = {text = args} end
		self.text = args.text
--trace('text', self.text)
		self.cantSelect = args.cantSelect
		self.onSelect = args.onSelect
	end,
}

Window = class{
	init = |:,args|do
		self.fixed = args.fixed
		self.currentLine = 1
		self.firstLine = 1
		self.pos = (args.pos or vec2(1,1)):clone()
		self.size = (args.size or vec2(1,1)):clone()
		self:refreshBorder()
		self:setLines(args.lines or {})
	end,
	setPos = |:,pos|do
		self.pos:set(assert(pos))
		self:refreshBorder()
	end,
	refreshBorder = |:|do
		self.border = box2(self.pos, self.pos + self.size - 1)
	end,
	setLines = |:,lines|do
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
	end,
	moveCursor = |:,ch|do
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
	end,
	chooseCursor = |:|do
		if #self.selectableLines > 0 then
			self.currentLine = (self.currentLine - 1) % #self.selectableLines + 1
			local line = self.selectableLines[self.currentLine]
			if line.onSelect then line.onSelect() end
		end
	end,
	draw = |:|do
		ui:drawWindow(self.border)
		local box = box2(self.border.min+1, self.border.max-1)
		local cursor = box.min:clone()
		local i = self.firstLine
		while cursor.y < self.border.max.y
		and i <= #self.lines
		do
			local line = self.lines[i]
			con.locate(cursor:unpack())
			if not self.noInteraction
			and line == self.selectableLines[self.currentLine]
			then
				con.write'>'
			else
				con.write' '
			end
			con.write(line.text)
			cursor.y += 1
			i += 1
		end
	end,
}

DoneWindow = Window:subclass{
	refresh = |:,text|do
		self:setLines{text}
	end,
}

QuitWindow = Window:subclass{
	init = |:,args|do
		local client = args!.client
		QuitWindow.super.init(self, args)
		self:setLines{
			{text = 'Quit?', cantSelect = true},
			{text = '-----', cantSelect = true},
			{text = 'Yes', onSelect = ||do
				-- TODO exit to title or something
			end},
			{text = 'No', onSelect = ||client:popState()},
		}
	end,
}

ClientBaseWindow = Window:subclass{
	init = |:,args|do
		ClientBaseWindow.super.init(self, args)
		self.client = args!.client
		self.army = self.client.army
	end,
}

MoveFinishedWindow = ClientBaseWindow:subclass{
	refresh = |:|do
		local lines = table()
		local solidfound
		for _,e in ipairs(entsAtPos(self.client.army.currentEnt.standPos:unpack())) do
			if e ~= self.client.army!.currentEnt and e.solid then
				solidfound = true
				break
			end
		end
		if not solidfound then
			lines:insert{
				text = 'Ok',
				onSelect = ||do
					self.client.army!.currentEnt.movesLeft = 0
					self.client:popState()
					self.client:popState()
				end,
			}
		end
		lines:insert{
			text = 'Cancel',
			onSelect = ||do
				local currentEnt = self.client.army!.currentEnt
				currentEnt:setStandPos(currentEnt.turnStartPos:unpack())
				currentEnt.movesLeft = currentEnt:stat'move'
				self.client:popState()
				self.client:popState()
			end,
		}
		self:setLines(lines)
	end,
}

local RecruitCmdState = class()
RecruitCmdState.init=|:,args| do
	self.client = args!.client
	self.cmds = {
		up = cmdRecruit,
		down = cmdRecruit,
		left = cmdRecruit,
		right = cmdRecruit,
		ok = cmdPopState,
	}
end
RecruitCmdState.enter = |:, client|do
	self.client.doneWin:refresh'Cancel'
	self.client.doneWin:setPos(vec2(1,1))
end
RecruitCmdState.draw = |:, client|do
	self.client.doneWin:draw()
end

MapOptionsWindow = ClientBaseWindow:subclass{
	init = |:,args|do
		MapOptionsWindow.super.init(self, args)
		self:refresh()
	end,
	refresh = |:|do
		local lines = table()
		local client = self.client
		lines:insert{
			text = 'Status',
			onSelect = ||client:pushState(Client.armyCmdState),
		}
		lines:insert{
			text = 'Inspect',
			onSelect = ||client:pushState(InspectCmdState{client = client}),
		}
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
		--[[ TODO quit-to-title
		lines:insert{
			text = 'Quit',
			onSelect = ||client:pushState(QuitCmdState{client=client}),
		}
		--]]
		lines:insert{
			text = 'Done',
			onSelect = ||client:popState(),
		}
		self:setLines(lines)
	end,
}

refreshWinPlayers = |client| do
	local player = client.army.ents[client.armyWin.currentLine]
	for _,field in ipairs{'statWin','equipWin','itemWin'} do
		local win = client[field]
		win.player = player
	end
end

ArmyWindow = ClientBaseWindow:subclass{
	refresh = |:|do
		local lines = table()
		for _,ent in ipairs(self.army.ents) do
			lines:insert(ent.name)
		end
		self:setLines(lines)
	end,
	moveCursor = |:,ch|do
		ArmyWindow.super.moveCursor(self, ch)
		refreshWinPlayers(self.client)
		self.client.statWin:refresh()
	end,
}

local shorthandStat = {
	level = 'Lv. ',
	exp = 'Exp.',
	hpMax = 'HP  ',
	speed = 'Spd.',
	attack = 'Atk.',
	defense = 'Def.',
	hitChance = 'Hit%',
	evade = 'Ev.%',
}
StatWindow = ClientBaseWindow:subclass{
	noInteraction = true,
	refresh = |:,field,equip|do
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
	end,
}

local shorthandFields = {
	weapon = '\132',
	shield = '\141',
	armor = '\143',
	helmet = '\142',
}
EquipWindow = ClientBaseWindow:subclass{
	refresh = |:|do
		local lines = table()
		local width = 0
		for _,field in ipairs(self.player.equipFields) do
			local fieldName = shorthandFields[field]or field
			width = math.max(width, #fieldName)
		end
		for _,field in ipairs(self.player.equipFields) do
			local fieldName = shorthandFields[field]or field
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
	end,
}

local refreshEquipStatWin = |client| do
	local item = client.itemWin.items[client.itemWin.currentLine]
	if item then
		local field = client.itemWin.player.equipFields![client.equipWin.currentLine]
		if field then
			client.statWin:refresh(field, item)
		end
	end
end

ItemWindow = ClientBaseWindow:subclass{
	moveCursor = |:,ch|do
		ItemWindow.super.moveCursor(self, ch)
		if self.client.cmdstate == Client.chooseEquipCmdState then
			refreshEquipStatWin(self.client)
		end
	end,
	chooseCursor = |:|do
		local client = self.client
		ItemWindow.super.chooseCursor(self)
		if client.cmdstate == Client.chooseEquipCmdState then
			local player = client.equipWin.player
			local field = player.equipFields![client.equipWin.currentLine]
			local equip = client.itemWin.items[client.itemWin.currentLine]
			if player[field] == equip then
				player[field] = nil
			else
				player[field] = equip
			end
			client.equipWin:setPos(vec2(3, 3))
			client.equipWin:refresh()
			client.itemWin:refresh(|item|do
				if item.equip ~= field then return false end
				for _,p2 in ipairs(client.army.ents) do
					if p2 ~= player then
						for _,f2 in ipairs(p2.equipFields) do
							if p2[f2] == item then return false end
						end
					end
				end
				return true
			end)
			--client.itemWin:setPos(vec2(client.equipWin.border.max.x+1, client.equipWin.border.min.y))
			--client.itemWin:setPos(vec2(client.equipWin.border.min.x, client.equipWin.border.max.y+1))
			client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
			refreshEquipStatWin(client)
		end
	end,
	refresh = |:,filter|do
		local lines = table()
		self.items = table()
		for _,item in ipairs(self.client.army.items) do
			local good = true
			if filter then good = filter(item) end
			if good then
				self.items:insert(item)
				lines:insert(item.name)
			end
		end
		for _,player in ipairs(self.client.army.ents) do
			for _,field in ipairs(player.equipFields) do
				if player[field] then
					local index = self.items:find(player[field])
					if index then lines[index] = lines[index] .. ' (E)' end
				end
			end
		end
		self:setLines(lines)
	end,
}

BattleWindow = ClientBaseWindow:subclass{
	refresh = |:|do
		local client = self.client
		local currentEnt = client.army.currentEnt
		local lines = table()

-- TODO in the original this isn't reached, why is it now?
if not currentEnt then
	self:setLines(lines)
	return
end

		if currentEnt.movesLeft > 0 then
			lines:insert{
				text = 'Move',
				onSelect = ||client:pushState(BattleMoveCmdState{client = client}),
			}
		end
		if not currentEnt.acted then
			lines:insert{
				text = 'Attack',
				onSelect = ||client:pushState(AttackCmdState{client = client}),
			}
			if #client.army.items > 0 then
				lines:insert{
					text = 'Use',
					onSelect = ||client:pushState(Client.itemCmdState),
				}
			end
		end
		local getEnt
		for _,ent in ipairs(entsAtPos(currentEnt.standPos:unpack())) do
			if ent.get then
				getEnt = true
				break
			end
		end
		if getEnt then
			lines:insert{
				text = 'Get',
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
		lines:insert{
			text = 'End Turn',
			onSelect = ||currentEnt:endTurn(),
		}
		lines:insert{
			text = 'Party',
			onSelect = ||client:pushState(Client.armyCmdState),
		}
		lines:insert{
			text = 'Inspect',
			onSelect = ||client:pushState(InspectCmdState{client = client}),
		}
		--[[ TODO quit-to-title
		lines:insert{
			text = 'Quit',
			onSelect = ||client:pushState(QuitCmdState{client=client}),
		}
		--]]
		self:setLines(lines)
	end,
}


local cmdPopState = {
	name = 'Done',
	exec = |cmd, client, ch|client:popState(),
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
local CursorCmdState = class()
CursorCmdState.init = |:,args|do
	self.client = args!.client	-- make sure it's there
	self.ent = self.client.army!.leader
	self.cursorPos = self.ent.standPos:clone()
	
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
			self.cursorPos += dirForIndex[dirIndex]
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
		ok = {
			name = 'OK',
			exec = |cmd, client, ch| self?:onOK(),
		},
	}

	self?:onMove()
end
CursorCmdState.draw3D = |:|do
	if (time() * 10) % 2 >= 1 then return end
	local x,y,z = self.cursorPos:unpack()
	hiliteTileSurface(x,y,z, colors.red)
end

InspectCmdState = CursorCmdState:subclass{
	draw = |:| do
		self.client.statWin:draw()
	end,
	onMove = |:|
		refreshStatusToInspect(self.client, self.cursorPos),
	onOK = |:| do
		self.client:popState()
	end,
}

Client.chooseEquipCmdState = {
	cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|client| client.itemWin),
		down = makeCmdWindowMoveCursor(|client| client.itemWin),
		ok = makeCmdWindowChooseCursor(|client| client.itemWin),
	},
	enter = |:, client|do
		local player = client.equipWin.player
		local field = player.equipFields![client.equipWin.currentLine]
		client.itemWin:refresh(|item|do
			if item.equip ~= field then return false end
			for _,p2 in ipairs(client.army.ents) do
				if p2 ~= player then
					for _,f2 in ipairs(p2.equipFields) do
						if p2[f2] == item then return false end
					end
				end
			end
			return true
		end)
		client.itemWin.currentLine = 1
		if player[field] then
			client.itemWin.items:find(player[field])
		end
		refreshEquipStatWin(client)
		client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
	end,
	draw = |:, client|do
		client.itemWin:draw()
	end,
}

Client.equipCmdState = {
	cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|client| client.equipWin),
		down = makeCmdWindowMoveCursor(|client| client.equipWin),
		right = makeCmdPushState('Choose', || Client.chooseEquipCmdState),
		ok = makeCmdPushState('Choose', || Client.chooseEquipCmdState),
		menu = cmdPopState,
	},
	enter = |:, client|do
		client.statWin:refresh()
		client.equipWin:setPos(vec2(3, 3))
		client.equipWin:refresh()
	end,
	draw = |:, client|do
		client.statWin:draw()
		client.equipWin:draw()
	end,
}

Client.itemCmdState = {
	cmds = {
		up = makeCmdWindowMoveCursor(|client| client.itemWin),
		down = makeCmdWindowMoveCursor(|client| client.itemWin),
		left = cmdPopState,
		ok = {
			name = 'Use',
			exec = |cmd,client,ch|do
				local player = client.itemWin.player
				if #client.itemWin.items == 0 then return end
				client.itemWin.currentLine = (client.itemWin.currentLine - 1) % #client.itemWin.items + 1
				local item = client.itemWin.items[client.itemWin.currentLine]
				if item.use then
					-- TODO action or something
					item:use(client.army.currentEnt)
					player.army:removeItem(item)
					client.itemWin:refresh()
				end
			end,
		},
	},
	enter = |:, client|do
		--client.itemWin:setPos(vec2(1,1))
		client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
		client.itemWin:refresh()
	end,
	draw = |:, client|do
		client.itemWin:draw()
	end,
}

Client.dropItemCmdState = {
	cmds = {
		up = makeCmdWindowMoveCursor(|client| client.itemWin),
		down = makeCmdWindowMoveCursor(|client| client.itemWin),
		left = cmdPopState,
		ok = {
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
	},
	enter = |:, client|do
		--client.itemWin:setPos(vec2(1,1))
		client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
		client.itemWin:refresh()
	end,
	draw = |:, client|do
		client.itemWin:draw()
	end,
}

PlayerWindow = ClientBaseWindow:subclass{
	init = |:,args|do
		PlayerWindow.super.init(self, args)
		self:setLines{
			{
				text = 'Equip',
				onSelect = ||self.client:pushState(Client.equipCmdState),
			},
			{
				text = 'Use',
				onSelect = ||self.client:pushState(Client.itemCmdState),
			},
			{
				text = 'Drop',
				onSelect = ||self.client:pushState(Client.dropItemCmdState),
			},
		}
	end,
}

local PlayerCmdState = class()
PlayerCmdState.init = |:, args| do
	self.client = args!.client
	self.win = PlayerWindow{client = self.client}
	self.win:setPos(vec2(
		self.client.armyWin.border.min.x+1, 
		self.client.armyWin.border.min.y+1)
	)
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|client| self.win),
		down = makeCmdWindowMoveCursor(|client| self.win),
		right = makeCmdWindowChooseCursor(|client| self.win),
		ok = makeCmdWindowChooseCursor(|client| self.win),
	}
end
PlayerCmdState.draw = |:, client|do
	self.win:draw()
end

Client.armyCmdState = {
	cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|client| client.armyWin),
		down = makeCmdWindowMoveCursor(|client| client.armyWin),
		right = makeCmdPushState('Player', |client| PlayerCmdState{client=client}),
		ok = makeCmdPushState('Player', |client| PlayerCmdState{client=client}),
	},
	enter = |:, client|do
		refreshWinPlayers(client)
		client.statWin:refresh()
		client.armyWin:setPos(vec2(1, 1))
		client.armyWin:refresh()
		game.paused = true
	end,
	draw = |:, client|do
		game.paused = false
		client.statWin:draw()
		client.armyWin:draw()
	end,
}

local cmdRecruit = {
	name = 'Recruit',
	exec = |cmd, client, ch|do
trace('cmdRecruit.exec')
		if #client.army.ents >= Client.maxArmySize then
			log("party is full")
		else
			local view = client.view
			local dirIndex = (dirIndexForName[ch] + math.round(view.destAngle / 90) - 1) & 3
			local pos = client.army.leader.pos + dirForIndex[dirIndex]
			if stage.bbox:contains(pos) then
				local armies = table()
				for _,ent in ipairs(entsAtPos(pos:unpack())) do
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

local MapOptionsCmdState = class()
MapOptionsCmdState.init = |:,args| do
	self.client = args!.client
	self.win = MapOptionsWindow{client = self.client}
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|client| self.win),
		down = makeCmdWindowMoveCursor(|client| self.win),
		right = makeCmdWindowChooseCursor(|client| self.win),
		ok = makeCmdWindowChooseCursor(|client| self.win),
		menu = cmdPopState,
	}
end
MapOptionsCmdState.enter = |:, client|do
	self.win:setPos(vec2(1,1))
	self.win:refresh()
end
MapOptionsCmdState.draw = |:, client|do
	self.win:refresh()
	self.win:draw()
end


local stepHeight = .5 + epsilon
local MainCmdState = class()
Client.MainCmdState = MainCmdState
MainCmdState.init = |:,args| do
	self.client = args!.client
end
MainCmdState.update = |:, client|do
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
	if btn'up' then
		ent.dirIndex = (dirIndexForName.up + math.round(view.destAngle / 90) - 1) & 3
		local dir = dirForIndex[ent.dirIndex]
		newX += walkSpeed * dir.x
		newY += walkSpeed * dir.y
		ent.walking = true
	end
	if btn'down' then
		ent.dirIndex = (dirIndexForName.down + math.round(view.destAngle / 90) - 1) & 3
		local dir = dirForIndex[ent.dirIndex]
		newX += walkSpeed * dir.x
		newY += walkSpeed * dir.y
		ent.walking = true
	end
	if btn'left' then
		ent.dirIndex = (dirIndexForName.left + math.round(view.destAngle / 90) - 1) & 3
		local dir = dirForIndex[ent.dirIndex]
		newX += walkSpeed * dir.x
		newY += walkSpeed * dir.y
		ent.walking = true
	end
	if btn'right' then
		ent.dirIndex = (dirIndexForName.right + math.round(view.destAngle / 90) - 1) & 3
		local dir = dirForIndex[ent.dirIndex]
		newX += walkSpeed * dir.x
		newY += walkSpeed * dir.y
		ent.walking = true
	end

	-- test horizontal movement first

	local ioldX, ioldY, ioldZ = math.floor(oldX), math.floor(oldY), math.floor(oldZ)
	local inewX, inewY, inewZ = math.floor(newX), math.floor(newY), math.floor(newZ)

	-- TODO move one dimension at a time, so we don't jump through diagonals?
	-- or should we walk back integration to find the dt of collision, more difficult...
	if ent.walking then
		-- horitontal movement
		-- if we touch a new block
		if inewX ~= ioldX or inewY ~= ioldY
		--and stage:canStand(inewX, inewY, inewZ)	inewZ-1 for solid cubes ...
		then
			-- then test its solid
			-- if it's solid then get its slope
			local a,b,c,d = stage:getBlockSurfacePlane(inewX, inewY, inewZ)
			if a then
				-- get [-.5, .5]^2 coord relative to voxel center
				local fx = newX - (inewX + .5)
				local fy = newY - (inewY + .5)
				-- find plane z for xy
				local fz = -(a * fx + b * fy + d) / c
				local z = fz + (inewZ + .5) + epsilon
				-- if our position in it is within stepHeight of the slope height at our new point
				-- then walk up the slope
				-- if we're above stepHeight then ignore
				-- if we're below stepHeight then block
--trace('oldZ', oldZ, 'newZ', newZ, 'planeZ', z)
				if newZ > z then
					-- we are over the slope, then we are fine
					ent.pos:set(newX, newY, newZ)
					oldX, oldY, oldZ = newX, newY, newZ
					ioldX, ioldY, ioldZ = inewX, inewY, inewZ
				elseif newZ > z - stepHeight then
					-- if we are beneath the slope then step up
					newZ = z
					ent.pos:set(newX, newY, newZ)
					oldX, oldY, oldZ = newX, newY, newZ
					ioldX, ioldY, ioldZ = inewX, inewY, inewZ
				else
					-- we are blocked
					-- TODO clip vel and slide along wall
					newX, newY, newZ = oldX, oldY, oldZ
					inewX, inewY, inewZ = ioldX, ioldY, ioldZ
				end
			else
				-- no plane means no collision and is fine
				ent.pos:set(newX, newY, newZ)
				oldX, oldY, oldZ = newX, newY, newZ
				ioldX, ioldY, ioldZ = inewX, inewY, inewZ
			end
		else
			-- inter-voxel walking is fine
			ent.pos:set(newX, newY, newZ)
			oldX, oldY, oldZ = newX, newY, newZ
			ioldX, ioldY, ioldZ = inewX, inewY, inewZ
		end
	end

	if btnp'x' then	-- aka cmd 'menu'
		local cmd = makeCmdPushState('Party', || MapOptionsCmdState{client = client})
		flip()	-- wait one frame for btnp to stop
		cmd:exec(client, 'menu')
	end

	if ent.onground and btnp'b' then
		ent.jumpTime = time()
	end

	if ent.jumpTime then
		local jumpDuration = .0334
		local jumpAccel = 10 * dt
		if time() < ent.jumpTime + jumpDuration and btn'b' then
			ent.vel.z += jumpAccel
		else
			ent.jumpTime = nil
		end
	end

	-- ok here's me doing falling, just for the client
	-- TODO this somewhere else and maybe for more things
	local grav = -2 * dt
	ent.vel.z += grav
	ent.onground = false
	ent.pos.z += ent.vel.z
	newZ = ent.pos.z
	inewZ = math.floor(ent.pos.z)
	if ent.pos.z < 0 then
		ent.pos.z = 0
		ent.vel.z = 0
		ent.onground = true
	else
		for dz = -1,0 do
			local testZ = inewZ + dz
			local z = stage:getSurfaceZ(inewX, inewY, testZ)
				+ epsilon
			if ent.pos.z < z then
				ent.pos.z = z
				ent.vel.z = 0
				ent.standPos:set(inewX, inewY, inewZ)
				ent.onground = true
			end
		end
	end
end

local cmdAttack = {
	name = 'Attack',
	exec = |cmd, client, ch|do
		local dirIndex = (dirIndexForName[ch]  + math.round(client.view.destAngle / 90) - 1) & 3
		client.army.currentEnt:attackDir(dirIndex)
		client:popState()
	end,
}

AttackCmdState = class()
AttackCmdState.init = |:, args| do
	self.client = args!.client
	self.cmds = {
		up = cmdAttack,
		down = cmdAttack,
		left = cmdAttack,
		right = cmdAttack,
		ok = cmdPopState,
	}
end
AttackCmdState.enter = |:, client|do
	self.client.doneWin:refresh'Cancel'
	self.client.doneWin:setPos(vec2(1,1))
end
AttackCmdState.draw = |:, client|do
	self.client.doneWin:draw()
end


BattleMoveCmdFinishedState = class()
BattleMoveCmdFinishedState.init = |:,args| do
	self.client = args!.client
	self.win = MoveFinishedWindow{client = self}
	self.cmds = {
		up = makeCmdWindowMoveCursor(|client| self.win),
		down = makeCmdWindowMoveCursor(|client| self.win),
		ok = makeCmdWindowChooseCursor(|client| self.win),
	}
end
BattleMoveCmdFinishedState.draw = |:, client|do
	self.win:refresh()
	self.win:draw()
end


local cmdMoveDone = {
	name = 'Done',
	exec = |cmd, client, ch|do
		client:pushState(BattleMoveCmdFinishedState{client = client})
	end,
}

BattleMoveCmdState = CursorCmdState:subclass{
	init = |:, args| do
		CursorCmdState.init(self, args)
		
		-- TODO determine movement tiles here
		-- TODO proper movement
		local searchRadius = 3
		self.tiles = stage:floodFillTiles(
			self.cursorPos,
			box3(
				self.cursorPos - searchRadius,
				self.cursorPos + searchRadius
			)
		)
	end,
	draw3D = |:|do
		CursorCmdState.draw3D(self)

		-- show selected tiles
		blend(1)	-- average
		for _,tile in ipairs(self.tiles) do
			hiliteTileSurface(tile.x, tile.y, tile.z)
		end
		blend(-1)
	end,
	onOK = |:|do
		-- only if it's a valid tile then pop state
		if self.tiles:find(self.cursorPos) then
			self.ent:setStandPos(self.cursorPos:unpack())
			self.client:pushState(BattleMoveCmdFinishedState{client = self.client})
		end
	end,
}

BattleCmdState = class()
BattleCmdState.init = |:, args| do
	self.client = args!.client
	self.win = BattleWindow{client = self.client}
	self.cmds = {
		up = makeCmdWindowMoveCursor(|client| self.win),
		down = makeCmdWindowMoveCursor(|client| self.win),
		ok = makeCmdWindowChooseCursor(|client| self.win),
	}
end
BattleCmdState.enter = |:, client|do
	self.win:setPos(vec2(1,1))
end
BattleCmdState.draw = |:, client|do
	self.win:refresh()
	self.win:draw()
end

local QuitCmdState = class()
QuitCmdState.init = |:,args| do
	self.client = args!.client
	self.cmds = {
		left = cmdPopState,
		up = makeCmdWindowMoveCursor(|client| self.win),
		down = makeCmdWindowMoveCursor(|client| self.win),
		ok = makeCmdWindowChooseCursor(|client| self.win),
	}
	self.win = QuitWindow{client = self.client}
end
QuitCmdState.draw = |:, client| self.win:draw()

Client.setState = |:, state|do
	if self.cmdstate and self.cmdstate.exit then
		self.cmdstate:exit(self)
	end
	self.cmdstate = state
	if self.cmdstate and self.cmdstate.enter then
		self.cmdstate:enter(self)
	end
end

Client.removeToState = |:,test|do
	if test(self.cmdstate) then return end
	for i=#self.cmdstack,1,-1 do
		local state = self.cmdstack[i]
		if test(state) then
			for j=i,#self.cmdstack do
				self.cmdstack[j] = nil
			end
			self.cmdstate = state
			return
		end
	end
end

Client.pushState = |:,state|do
	assert(state)
	self.cmdstack:insert(self.cmdstate)
	self:setState(state)
end

Client.popState = |:|do
	self:setState(self.cmdstack:remove())
end

Client.processCmdState = |:,state|do
	local ch
	if btnp'up' then
		ch = 'up'
	elseif btnp'down' then
		ch = 'down'
	elseif btnp'left' then
		ch = 'left'
	elseif btnp'right' then
		ch = 'right'
--	elseif btnp'a' then
--		ch = 'idk'
	elseif btnp'b' then
		ch = 'ok'
	elseif btnp'x' then
		ch = 'menu' -- equipCmdState has 'menu'
	else
		return
	end
	if self.dead then
		if not QuitCmdState:isa(self.cmdstate) then
			self:pushState(QuitCmdState{client = self})
		end
	end
	if self.dead and not QuitCmdState:isa(self.cmdstate) then return end
	if state and state.cmds then
		local cmd = state.cmds[ch]
		if cmd then
			if not (cmd.disabled and cmd:disabled(self)) then
				cmd:exec(self, ch)
			end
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
	self.doneWin = DoneWindow{client = self}
	self:setState(MainCmdState{client = self})
end

Client.update = |:|do
	if btn'y' then
		if btnp'left' then
			self.view.destAngle += 90
		elseif btnp'right' then
			self.view.destAngle -= 90
		end
	else
		if self.cmdstate and self.cmdstate.update then
			self.cmdstate:update(self)
		end
		self:processCmdState(self.cmdstate)
	end
end

Client.render = |:|do
	local view = self.view

	cls(0xd5)	-- colors.black)
	matident()

	spr(
		716 | (8 << 10),
		0, 0, 20, 10, nil, nil, nil, nil,
		peekw(ramaddr'screenWidth') / 160,
		peekw(ramaddr'screenHeight') / 80
	)
	cls(nil, true)

	-- TODO change input to 3D
	do
		local src
		if self.army.currentEnt then
			src = self.army.currentEnt.pos
		else
			src = self.army.leader.pos
		end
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

	if self.cmdstate and self.cmdstate.draw3D then
		self.cmdstate:draw3D(self)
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

	matident()

	local aspectRatio = getAspectRatio()
	UI.size.y = math.floor(UI.size.x / aspectRatio)
	UI.bbox.max:set(UI.size)

	matortho(0, UI.size.x * 8, 0, UI.size.y * 8)
	cls(nil, true)

	local y = 1
	local printright = |s|do
		if s then
			con.locate(ui.size.x+2,y)
			con.write(s)
		end
		y += 1
	end

	if self.army.battle then
		printright'Battle:'
		printright'-------'
		for _,ent in ipairs(self.army.ents) do
			printright('hp '..ent.hp..'/'..ent:stat'hpMax')
			printright('move '..ent.movesLeft..'/'..ent:stat'move')
			printright('ct '..ent.ct..'/100')
			printright()
		end
	end

	printright'Commands:'
	printright'---------'

	if self.cmdstate and self.cmdstate.cmds then
		for k,cmd in pairs(self.cmdstate.cmds) do
			if not (cmd.disabled and cmd:disabled(self)) then
				printright(k..' = '..cmd.name)
			end
		end
	end

	for _,state in ipairs(self.cmdstack) do
		if state and state.draw then
			state:draw(self)
		end
	end
	if self.cmdstate and self.cmdstate.draw then
		self.cmdstate:draw(self)
	end

	log:render()

	text('standPos: '..tostring(self.army.leader.standPos), 0, (UI.size.y-1)*8, colors.white, colors.black)
	text('standPos: '..tostring(self.army.leader.standPos), 0, (UI.size.y-2)*8, colors.white, colors.black)
	text('pos: '..tostring(self.army.leader.pos), 0, (UI.size.y-1)*8, colors.white)
end
