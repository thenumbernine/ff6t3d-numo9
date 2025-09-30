Client = class()
Client.maxArmySize=4

WindowLine=class{
	text='',
	init=|:,args|do
		if type(args) == 'string' then args = {text=args} end
		self.text = args.text
--trace('text', self.text)
		self.cantSelect = args.cantSelect
		self.onSelect = args.onSelect
	end,
}

Window=class{
	init=|:,args|do
		self.fixed = args.fixed
		self.currentLine = 1
		self.firstLine = 1
		self.pos = (args.pos or vec2(1,1)):clone()
		self.size = (args.size or vec2(1,1)):clone()
		self:refreshBorder()
		self:setLines(args.lines or {})
	end,
	setPos=|:,pos|do
		self.pos:set(assert(pos))
		self:refreshBorder()
	end,
	refreshBorder=|:|do
		self.border = box2(self.pos, self.pos + self.size - 1)
	end,
	setLines=|:,lines|do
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
	moveCursor=|:,ch|do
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
	chooseCursor=|:|do
		if #self.selectableLines > 0 then
			self.currentLine = (self.currentLine - 1) % #self.selectableLines + 1
			local line = self.selectableLines[self.currentLine]
			if line.onSelect then line.onSelect() end
		end
	end,
	draw=|:|do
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

DoneWindow=Window:subclass{
	refresh=|:,text|do
		self:setLines{text}
	end,
}

QuitWindow=Window:subclass{
	init=|:,args|do
		local client = args!.client
		QuitWindow.super.init(self, args)
		self:setLines{
			{text='Quit?', cantSelect=true},
			{text='-----', cantSelect=true},
			{text='Yes', onSelect=||do
				-- TODO exit to title or something
			end},
			{text='No', onSelect=||client:popState()},
		}
	end,
}

ClientBaseWindow=Window:subclass{
	init=|:,args|do
		ClientBaseWindow.super.init(self, args)
		self.client = args!.client
		self.army = self.client.army
	end,
}

MoveFinishedWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local lines = table()
		local solidfound
		for _,e in ipairs(entsAtPos(self.client.army!.currentEnt.pos)) do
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
			text='Cancel',
			onSelect=||do
				local currentEnt=self.client.army!.currentEnt
				currentEnt:setPos(currentEnt.turnStartPos + vec3(.5, .5, 0))
				currentEnt.movesLeft = currentEnt:stat'move'
				self.client:popState()
				self.client:popState()
			end,
		}
		self:setLines(lines)
	end,
}

MapOptionsWindow=ClientBaseWindow:subclass{
	init=|:,args|do
		MapOptionsWindow.super.init(self, args)
		self:refresh()
	end,
	refresh=|:|do
		local lines = table()
		lines:insert{
			text = 'Status',
			onSelect = ||self.client:pushState(Client.armyCmdState),
		}
		lines:insert{
			text = 'Inspect',
			onSelect = ||self.client:pushState(Client.inspectCmdState),
		}
		if #self.client.army.ents < Client.maxArmySize then
			lines:insert{
				text = 'Recruit',
				onSelect = ||do
					if #self.client.army.ents < Client.maxArmySize then
						self.client:pushState(Client.recruitCmdState)
					end
				end,
			}
		end
		--[[ TODO quit-to-title
		lines:insert{
			text = 'Quit',
			onSelect = ||self.client:pushState(Client.quitCmdState),
		}
		--]]
		lines:insert{
			text = 'Done',
			onSelect = ||self.client:popState(),
		}
		self:setLines(lines)
	end,
}

refreshWinPlayers=|client|do
	local player = client.army.ents[client.armyWin.currentLine]
	for _,field in ipairs{'statWin','equipWin','itemWin'} do
		local win = client[field]
		win.player = player
	end
end

ArmyWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local lines = table()
		for _,ent in ipairs(self.army.ents) do
			lines:insert(ent.name)
		end
		self:setLines(lines)
	end,
	moveCursor=|:,ch|do
		ArmyWindow.super.moveCursor(self, ch)
		refreshWinPlayers(self.client)
		self.client.statWin:refresh()
	end,
}

local shorthandStat={
	level='Lv. ',
	exp='Exp.',
	hpMax='HP  ',
	speed='Spd.',
	attack='Atk.',
	defense='Def.',
	hitChance='Hit%',
	evade='Ev.%',
}
StatWindow=ClientBaseWindow:subclass{
	noInteraction=true,
	refresh=|:,field,equip|do
		local recordStats=|dest|do
			local stats=table()
			for _,field in ipairs(self.player.statFields) do
				stats[field]=self.player:stat(field)
			end
			return stats
		end
		local currentStats=recordStats()
		local equipStats
		if field then
			local lastEquip=self.player[field]
			self.player[field]=equip
			equipStats=recordStats()
			self.player[field]=lastEquip
		end
		local lines=table()
		for _,field in ipairs(self.player.statFields) do
			local fieldName=shorthandStat[field]or field
			local value=currentStats[field]
			if equipStats and equipStats[field] then
				local dif=equipStats[field] - currentStats[field]
				if dif ~= 0 then
					local sign=dif>0 and'+'or''
					value='('..sign..dif..')'
				end
			end
			if self.client.army.battle and field == 'hpMax' then
				value=self.player.hp..'/'..value
			end
			local s=fieldName..' '..value
			lines:insert(s)
		end
		lines:insert('gold '..self.client.army.gold)

		self:setLines(lines)

		self:setPos(vec2(1,10))
		self.size.x = ui.size.x
		self:refreshBorder()
	end,
}

local shorthandFields={
	weapon='\132',
	shield='\141',
	armor='\143',
	helmet='\142',
}
EquipWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local lines=table()
		local width=0
		for _,field in ipairs(self.player.equipFields) do
			local fieldName=shorthandFields[field]or field
			width=math.max(width, #fieldName)
		end
		for _,field in ipairs(self.player.equipFields) do
			local fieldName=shorthandFields[field]or field
			local s=(' '):rep(width - #fieldName)..fieldName..': '
			local equip=self.player[field]
			if equip then
				s..=equip.name
			else
				s..='[Empty]'
			end
			lines:insert(s)
		end
		self:setLines(lines)
	end,
}

local refreshEquipStatWin=|client|do
	local item=client.itemWin.items[client.itemWin.currentLine]
	if item then
		local field=client.itemWin.player.equipFields![client.equipWin.currentLine]
		if field then
			client.statWin:refresh(field, item)
		end
	end
end

ItemWindow=ClientBaseWindow:subclass{
	moveCursor=|:,ch|do
		ItemWindow.super.moveCursor(self, ch)
		if self.client.cmdstate==Client.chooseEquipCmdState then
			refreshEquipStatWin(self.client)
		end
	end,
	chooseCursor=|:|do
		local client = self.client
		ItemWindow.super.chooseCursor(self)
		if client.cmdstate==Client.chooseEquipCmdState then
			local player=client.equipWin.player
			local field=player.equipFields![client.equipWin.currentLine]
			local equip=client.itemWin.items[client.itemWin.currentLine]
			if player[field] == equip then
				player[field]=nil
			else
				player[field]=equip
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
	refresh=|:,filter|do
		local lines=table()
		self.items=table()
		for _,item in ipairs(self.client.army.items) do
			local good=true
			if filter then good=filter(item) end
			if good then
				self.items:insert(item)
				lines:insert(item.name)
			end
		end
		for _,player in ipairs(self.client.army.ents) do
			for _,field in ipairs(player.equipFields) do
				if player[field] then
					local index=self.items:find(player[field])
					if index then lines[index]=lines[index] .. ' (E)' end
				end
			end
		end
		self:setLines(lines)
	end,
}

PlayerWindow=ClientBaseWindow:subclass{
	init=|:,args|do
		PlayerWindow.super.init(self, args)
		self:setLines{
			{
				text='Equip',
				onSelect=||self.client:pushState(Client.equipCmdState),
			},
			{
				text='Use',
				onSelect=||self.client:pushState(Client.itemCmdState),
			},
			{
				text='Drop',
				onSelect=||self.client:pushState(Client.dropItemCmdState),
			},
		}
	end,
}

BattleWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local client=self.client
		local currentEnt=client.army.currentEnt
		local lines=table()

-- TODO in the original this isn't reached, why is it now?
if not currentEnt then
	self:setLines(lines)
	return
end

		if currentEnt.movesLeft > 0 then
			lines:insert{
				text='Move',
				onSelect=||client:pushState(Client.battleMoveCmdState),
			}
		end
		if not currentEnt.acted then
			lines:insert{
				text='Attack',
				onSelect=||client:pushState(Client.attackCmdState),
			}
			if #client.army.items > 0 then
				lines:insert{
					text='Use',
					onSelect=||client:pushState(Client.itemCmdState),
				}
			end
		end
		local getEnt
		for _,ent in ipairs(entsAtPos(currentEnt.pos)) do
			if ent.get then
				getEnt=true
				break
			end
		end
		if getEnt then
			lines:insert{
				text='Get',
				onSelect=||do
					for _,ent in ipairs(entsAtPos(currentEnt.pos)) do
						if ent.get then
							currentEnt.movesLeft=0
							ent:get(currentEnt)
						end
					end
				end,
			}
		end
		lines:insert{
			text='End Turn',
			onSelect=||currentEnt:endTurn(),
		}
		lines:insert{
			text='Party',
			onSelect=||client:pushState(Client.armyCmdState),
		}
		lines:insert{
			text='Inspect',
			onSelect=||self.client:pushState(Client.inspectCmdState),
		}
		--[[ TODO quit-to-title
		lines:insert{
			text = 'Quit',
			onSelect = ||client:pushState(Client.quitCmdState),
		}
		--]]
		self:setLines(lines)
	end,
}


local cmdPopState={
	name='Done',
	exec=|client,cmd,ch|client:popState(),
}

local makeCmdPushState=|name,state,disabled|do
	assert(state)
	return {
		name=name,
		exec=|:,cmd,ch|self:pushState(state),
		disabled=disabled,
	}
end

local makeCmdWindowMoveCursor=|winField|do
	return {
		name='Scroll',
		exec=|client,cmd,ch|do
			local win=assert(client[winField])
			win:moveCursor(ch)
		end,
	}
end

local makeCmdWindowChooseCursor=|winField|do
	return {
		name='Choose',
		exec=|client,cmd,ch|do
			local win=assert(client[winField])
			win:chooseCursor()
		end,
	}
end

local cmdMove={
	name='Move',
	exec=|client,cmd,ch|do
		local dirIndex = (dirIndexForName[ch]  + math.round(client.view.destAngle / 90) - 1) & 3
		if not client.army.battle then
			client.army.leader:walk(dirIndex)
		else
			client.army!.currentEnt:walk(dirIndex)
		end
	end,
}

local refreshStatusToInspect=|client|do
	local ents=entsAtPos(client.inspectPos)
	if #ents>0 then
		local ent=ents[tstamp()%#ents+1]
		client.statWin.player=ent
		client.statWin:refresh()
	else
		client.statWin:setLines{'>Close'}
	end
end

local cmdInspectMove = {
	name='Move',
	exec=|client,cmd,ch|do
		local view = client.view
		local dirIndex = (dirIndexForName[ch] + math.round(view.destAngle / 90) - 1) & 3
		client.inspectPos += dirForIndex[dirIndex]
		if client.inspectPos.x >= 0
		and client.inspectPos.x < stage.size.x
		and client.inspectPos.y >= 0
		and client.inspectPos.y < stage.size.y
		then
			-- move down until solid
			while client.inspectPos.z > 0 do
				local blockType = stage:getBlockType(client.inspectPos:unpack())
				if blockType and not blockType.solid then
					client.inspectPos.z -= 1
				else
					break
				end
			end
			-- if inspect tile is solid then move it up until it's not ...
			while client.inspectPos.z <= stage.size.z do
				local blockType = stage:getBlockType(client.inspectPos:unpack())
				if blockType and blockType.solid then
					client.inspectPos.z += 1
				else
					break
				end
			end
		else
			client.inspectPos.z = 0
		end
		refreshStatusToInspect(client)
	end,
}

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
	tri3d(
		(x + 0) * 16, (y + 0) * 16, (z + .5 + zLL + 1e-2) * 16,
		(x + 1) * 16, (y + 0) * 16, (z + .5 + zRL + 1e-2) * 16,
		(x + 1) * 16, (y + 1) * 16, (z + .5 + zRR + 1e-2) * 16, color)
	tri3d(
		(x + 1) * 16, (y + 1) * 16, (z + .5 + zRR + 1e-2) * 16,
		(x + 0) * 16, (y + 1) * 16, (z + .5 + zLR + 1e-2) * 16,
		(x + 0) * 16, (y + 0) * 16, (z + .5 + zLL + 1e-2) * 16, color)
end

Client.inspectCmdState={
	cmds={
		up=cmdInspectMove,
		down=cmdInspectMove,
		left=cmdInspectMove,
		right=cmdInspectMove,
		ok=cmdPopState,
	},
	enter=|client, state|do
		client.inspectPos = client.army.leader.pos:clone():floor()
		refreshStatusToInspect(client)
	end,
	draw3D=|client, state|do
		if (time() * 10) % 2 < 1 then
			local x,y,z = client.inspectPos:unpack()
			hiliteTileSurface(x,y,z-1)
		end
	end,
	draw=|client, state|do
		client.statWin:draw()
	end,
}

Client.chooseEquipCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'itemWin',
		down=makeCmdWindowMoveCursor'itemWin',
		ok=makeCmdWindowChooseCursor'itemWin',
	},
	enter=|client, state|do
		local player=client.equipWin.player
		local field=player.equipFields![client.equipWin.currentLine]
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
		client.itemWin.currentLine=1
		if player[field] then
			client.itemWin.items:find(player[field])
		end
		refreshEquipStatWin(client)
		client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
	end,
	draw=|client, state|do
		client.itemWin:draw()
	end,
}

Client.equipCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'equipWin',
		down=makeCmdWindowMoveCursor'equipWin',
		right=makeCmdPushState('Choose', Client.chooseEquipCmdState),
		ok=makeCmdPushState('Choose', Client.chooseEquipCmdState),
		menu=cmdPopState,
	},
	enter=|client, state|do
		client.statWin:refresh()
		client.equipWin:setPos(vec2(3, 3))
		client.equipWin:refresh()
	end,
	draw=|client, state|do
		client.statWin:draw()
		client.equipWin:draw()
	end,
}

Client.itemCmdState={
	cmds={
		up=makeCmdWindowMoveCursor'itemWin',
		down=makeCmdWindowMoveCursor'itemWin',
		left=cmdPopState,
		ok={
			name = 'Use',
			exec=|client,cmd,ch|do
				local player = client.itemWin.player
				if #client.itemWin.items == 0 then return end
				client.itemWin.currentLine = (client.itemWin.currentLine - 1) % #client.itemWin.items + 1
				local item=client.itemWin.items[client.itemWin.currentLine]
				if item.use then
					-- TODO action or something
					item:use(client.army.currentEnt)
					player.army:removeItem(item)
					client.itemWin:refresh()
				end
			end,
		},
	},
	enter=|client,state|do
		--client.itemWin:setPos(vec2(1,1))
		client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
		client.itemWin:refresh()
	end,
	draw=|client,state|do
		client.itemWin:draw()
	end,
}

Client.dropItemCmdState={
	cmds={
		up=makeCmdWindowMoveCursor'itemWin',
		down=makeCmdWindowMoveCursor'itemWin',
		left=cmdPopState,
		ok={
			name='Drop',
			exec=|client, cmd, ch|do
				if #client.army.items == 0 then return end
				client.itemWin.currentLine=(client.itemWin.currentLine - 1) % #client.army.items + 1
				local item=client.itemWin.items[client.itemWin.currentLine]
				client.army:removeItem(item)
				if #client.army.items > 0 then
					client.itemWin.currentLine=(client.itemWin.currentLine - 1) % #client.army.items + 1
				end
				client.itemWin:refresh()
			end,
		},
	},
	enter=|client,state|do
		--client.itemWin:setPos(vec2(1,1))
		client.itemWin:setPos(vec2(math.floor(ui.size.x/2), 1))
		client.itemWin:refresh()
	end,
	draw=|client,state|do
		client.itemWin:draw()
	end,
}

Client.playerCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'playerWin',
		down=makeCmdWindowMoveCursor'playerWin',
		right=makeCmdWindowChooseCursor'playerWin',
		ok=makeCmdWindowChooseCursor'playerWin',
	},
	enter=|client,state|do
		client.playerWin:setPos(vec2(client.armyWin.border.min.x+1, client.armyWin.border.min.y+1))
	end,
	draw=|client,state|do
		client.playerWin:draw()
	end,
}

Client.armyCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'armyWin',
		down=makeCmdWindowMoveCursor'armyWin',
		right=makeCmdPushState('Player', Client.playerCmdState),
		ok=makeCmdPushState('Player', Client.playerCmdState),
	},
	enter=|client, state|do
		refreshWinPlayers(client)
		client.statWin:refresh()
		client.armyWin:setPos(vec2(1, 1))
		client.armyWin:refresh()
		game.paused=true
	end,
	draw=|client, state|do
		game.paused=false
		client.statWin:draw()
		client.armyWin:draw()
	end,
}

local cmdRecruit={
	name='Recruit',
	exec=|client, cmd, ch|do
		if #client.army.ents >= Client.maxArmySize then
			log("party is full")
		else
			local view = client.view
			local dirIndex = (dirIndexForName[ch] + math.round(view.destAngle / 90) - 1) & 3
			local pos = client.army.leader.pos + dirForIndex[dirIndex]
			if stage.bbox:contains(pos) then
				local armies=table()
				for _,ent in ipairs(entsAtPos(pos)) do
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

Client.recruitCmdState={
	cmds={
		up=cmdRecruit,
		down=cmdRecruit,
		left=cmdRecruit,
		right=cmdRecruit,
		ok=cmdPopState,
	},
	enter=|client, state|do
		client.doneWin:refresh'Cancel'
		client.doneWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.doneWin:draw()
	end,
}

Client.mapOptionsCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'mapOptionsWin',
		down=makeCmdWindowMoveCursor'mapOptionsWin',
		right=makeCmdWindowChooseCursor'mapOptionsWin',
		ok=makeCmdWindowChooseCursor'mapOptionsWin',
		menu=cmdPopState,
	},
	enter=|client, state|do
		client.mapOptionsWin:setPos(vec2(1,1))
		client.mapOptionsWin:refresh()
	end,
	draw=|client, state|do
		client.mapOptionsWin:refresh()
		client.mapOptionsWin:draw()
	end,
}

local stepHeight = .5 + epsilon
Client.mainCmdState={
	--[[ handle button-press only ...
	cmds={
		up=cmdMove,
		down=cmdMove,
		left=cmdMove,
		right=cmdMove,
		ok=makeCmdPushState('Party', Client.mapOptionsCmdState),
	},
	--]]
	-- [[ handle button-down ...
	update=|client, state|do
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

		local ioldX, ioldY, ioldZ = math.floor(oldX), math.floor(oldY), math.floor(oldZ)
		local inewX, inewY, inewZ = math.floor(newX), math.floor(newY), math.floor(newZ)

		-- TODO move one dimension at a time, so we don't jump through diagonals?
		-- or should we walk back integration to find the dt of collision, more difficult...
		if ent.walking then
			-- horitontal movement
			-- if we touch a new block
			if inewX ~= ioldX or inewY ~= ioldY then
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
			local cmd = makeCmdPushState('Party', Client.mapOptionsCmdState)
			flip()	-- wait one frame for btnp to stop
			cmd.exec(client, cmd, 'menu')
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
			for dz=-1,0 do
				local testZ = inewZ + dz
				-- single-slope collision
				-- TODO wall collision vs walk collision ...
				-- TODO get surface plane of z or z-1 ?
				local a,b,c,d = stage:getBlockSurfacePlane(inewX, inewY, testZ)
				if a then
					local fx = ent.pos.x - (inewX + .5)
					local fy = ent.pos.y - (inewY + .5)
					local fz = -(a * fx + b * fy + d) / c
					local z = fz + (testZ + .5) + epsilon
					if ent.pos.z < z then
						ent.pos.z = z
						ent.vel.z = 0
						ent.onground = true
					end
				end
			end
		end
	end,
	--]]
}

local cmdAttack={
	name='Attack',
	exec=|client, cmd, ch|do
		local dirIndex = (dirIndexForName[ch]  + math.round(client.view.destAngle / 90) - 1) & 3
		client.army.currentEnt:attackDir(dirIndex)
		client:popState()
	end,
}

Client.attackCmdState={
	cmds={
		up=cmdAttack,
		down=cmdAttack,
		left=cmdAttack,
		right=cmdAttack,
		ok=cmdPopState,
	},
	enter=|client, state|do
		client.doneWin:refresh'Cancel'
		client.doneWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.doneWin:draw()
	end,
}

Client.battleMoveCmdFinishedState={
	cmds={
		up=makeCmdWindowMoveCursor'moveFinishedWin',
		down=makeCmdWindowMoveCursor'moveFinishedWin',
		ok=makeCmdWindowChooseCursor'moveFinishedWin',
	},
	draw=|client, state|do
		client.moveFinishedWin:refresh()
		client.moveFinishedWin:draw()
	end,
}

local cmdMoveDone={
	name='Done',
	exec=|client, cmd, ch|do
		client:pushState(Client.battleMoveCmdFinishedState)
	end,
}

-- TODO instead of controller-based movement
--  have it FFT style where you select all possible squares to move on.
Client.battleMoveCmdState={
	cmds={
		up=cmdMove,
		down=cmdMove,
		left=cmdMove,
		right=cmdMove,
		ok=cmdMoveDone,
	},
	enter=|client, state|do
		client.doneWin:refresh'Done'
		client.doneWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.doneWin:draw()
	end,
}

Client.battleCmdState={
	cmds={
		up=makeCmdWindowMoveCursor'battleWin',
		down=makeCmdWindowMoveCursor'battleWin',
		ok=makeCmdWindowChooseCursor'battleWin',
	},
	enter=|client, state|do
		client.battleWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.battleWin:refresh()
		client.battleWin:draw()
	end,
}

Client.quitCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'quitWin',
		down=makeCmdWindowMoveCursor'quitWin',
		ok=makeCmdWindowChooseCursor'quitWin',
	},
	draw=|client,state| client.quitWin:draw(),
}

Client.setState=|:,state|do
	if self.cmdstate and self.cmdstate.exit then
		self.cmdstate.exit(self, self.cmdstate)
	end
	self.cmdstate=state
	if self.cmdstate and self.cmdstate.enter then
		self.cmdstate.enter(self, self.cmdstate)
	end
end

Client.removeToState=|:,state|do
	assert(state)
	if state == self.cmdstate then return end
	local i=assert(self.cmdstack:find(state))
	for i=i,#self.cmdstack do
		self.cmdstack[i]=nil
	end
	self.cmdstate=state
end

Client.pushState=|:,state|do
	assert(state)
	self.cmdstack:insert(self.cmdstate)
	self:setState(state)
end

Client.popState=|:|do
	self:setState(self.cmdstack:remove())
end

Client.processCmdState=|:,state|do
	local ch
	if btnp'up' then
		ch='up'
	elseif btnp'down' then
		ch='down'
	elseif btnp'left' then
		ch='left'
	elseif btnp'right' then
		ch='right'
--	elseif btnp'a' then
--		ch='idk'
	elseif btnp'b' then
		ch='ok'
	elseif btnp'x' then
		ch='menu' -- equipCmdState has 'menu'
	else
		return
	end
	if self.dead then
		if self.cmdstate ~= Client.quitCmdState then
			self:pushState(Client.quitCmdState)
		end
	end
	if self.dead and self.cmdstate ~= Client.quitCmdState then return end
	if state and state.cmds then
		local cmd = state.cmds[ch]
		if cmd then
			if not (cmd.disabled and cmd.disabled(self, cmd)) then
				cmd.exec(self, cmd, ch)
			end
		end
	end
end

Client.init=|:|do
	self.view = View()
	self.army = ClientArmy(self)
	self.cmdstack = table()
	self.armyWin = ArmyWindow{client=self}
	self.statWin = StatWindow{client=self}
	self.equipWin = EquipWindow{client=self}
	self.itemWin = ItemWindow{client=self}
	self.quitWin = QuitWindow{client=self}
	self.playerWin = PlayerWindow{client=self}
	self.battleWin = BattleWindow{client=self}
	self.doneWin = DoneWindow{client=self}
	self.mapOptionsWin = MapOptionsWindow{client=self}
	self.moveFinishedWin = MoveFinishedWindow{client=self}
	self:setState(Client.mainCmdState)
end

Client.update=|:|do
	if btn'y' then
		if btnp'left' then
			self.view.destAngle += 90
		elseif btnp'right' then
			self.view.destAngle -= 90
		end
	else
		if self.cmdstate and self.cmdstate.update then
			self.cmdstate.update(self, self.cmdstate)
		end
		self:processCmdState(self.cmdstate)
	end
end

Client.render=|:|do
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
		self.cmdstate.draw3D(self, self.cmdstate)
	end
	
-- [[ debug final pass show all the stand tiles as wireframe 
	if self.army.leader then
		local color = colors.white
		blend(1)	-- average
		--blend(5)	-- average with constant color
		--cls(nil, true)	-- without depth testing?
		local cx, cy, cz = self.army.leader.pos:unpack()
		cx = math.floor(cx)
		cy = math.floor(cy)
		cz = math.floor(cz)
		local radius = 3
		for x = math.max(0, cx - radius), math.min(cx + radius, stage.size.x-1) do
			for y = math.max(0, cy - radius), math.min(cy + radius, stage.size.y-1) do
				for z = math.max(0, cz - radius), math.min(cz + radius, stage.size.z-1) do
					if stage:canStand(x,y,z) then
						local a,b,c,d = stage:getBlockSurfacePlane(x,y,z)
						if not a then
							-- if 'a' has no plane... does that mean it's empty?
							-- then I should default to z- plane ...
							a,b,c,d = 0,0,1,.5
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
				end
			end
		end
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
	local printright=|s|do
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
			if not (cmd.disabled and cmd.disabled(self, cmd)) then
				printright(k..' = '..cmd.name)
			end
		end
	end

	for _,state in ipairs(self.cmdstack) do
		if state and state.draw then
			state.draw(self, state)
		end
	end
	if self.cmdstate and self.cmdstate.draw then
		self.cmdstate.draw(self, self.cmdstate)
	end

	log:render()

	--text(tostring(self.army.leader.pos), 0, (UI.size.y-1)*8, colors.white)
end
