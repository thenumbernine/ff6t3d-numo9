local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local box2 = require 'vec.box2'
local getScreenSize = require 'numo9.screen'.getScreenSize
local colors = require 'util'.colors

-- I'm writing and reading .size and .bbox to this between main.lua and window.lua ...
local UI = require 'ui'
local ui = UI()


local WindowLine = class()

WindowLine.text = ''
WindowLine.init = |:,args|do
	if type(args) == 'string' then args = {text = args} end
	self.text = args.text
	self.cantSelect = args.cantSelect		-- true <-> cursor skips this line
	self.onMove = args.onMove				-- callback <-> on up/down, call this
	self.onDraw = args.onDraw				-- callback ....
	self.onSelect = args.onSelect			-- callback <-> on pressing 'a' on this line
	self.disabled = args.disabled			-- callback <-> if 'true', shows grey and can't 'a' on this line (but still can select hmm....)
	self.color = args.color					-- callback
--trace('WindowLine', self.text, self.cantSelect, self.onSelect, self.disabled)
end

-- default color:
WindowLine.color=|:,disabled|
	disabled and colors.grey or colors.white


local Window = class()

-- useful for subclasses
Window.equipFieldIcons = {
	equipLHand = '\132',
	equipRHand = '\141',
	equipBody = '\143',
	equipHead = '\142',
	equipRelic1 = '\146',
	equipRelic2 = '\146',
	equipEsper = '\147',
}

Window.WindowLine = WindowLine

Window.canCancel = true	-- override with args canCancel=false

--[[
args:
	lines = lines to show.
		lines[i] = string for text, or args for WindowLine ctor above.
		TODO just use [i] for the lines
	a lot more, eventually all fields
--]]
Window.init = |:,args|do
	args = args or {}

	self.client = args!.client

	-- ok now that winstack is per-army, now all windows need armies
	self.army = self.client!.army
	self.winstack = self.army.winstack

	self.winstack:insert(self)

	-- if the caller wants us to hold it ... used by BattleMoveWindow
	self.ent = args.ent

	self.fixed = args.fixed
	self.currentLine = args.currentLine or 1
	self.firstLine = 1	-- for scrolling
	self.pos = args.pos
		and vec2(args.pos)
		or (vec2() + (1 + #self.winstack))
	self.border = box2()
	self.size = (args.size or vec2(1,1)):clone()
	self.canCancel = args.canCancel
	self.update = args.update
	self.draw = args.draw
	self.draw3D = args.draw3D
	self.ok = args.ok
	self.cancel = args.cancel
	self.close = args.close
	self.refresh = args.refresh			-- often enough but not used here
	self.transparent = args.transparent
	self.hidden = args.hidden
	self.noInteraction = args.noInteraction	-- hides >, disables arrow input
	self.hideCursor = args.hideCursor		-- hides > only
	self.hideBG = args.hideBG
	self:refreshBorder()
	self:setLines(args.lines or {})

	-- start off any line:onMove()
	self:moveCursor(0)
end

Window.setPos = |:,pos|do
	self.pos:set(pos)
	self:refreshBorder()
end

Window.refreshBorder = |:|do
	self.border.min.x = self.pos.x
	self.border.min.y = self.pos.y
	self.border.max.x = self.pos.x + self.size.x - 1
	self.border.max.y = self.pos.y + self.size.y - 1
end

Window.setLines = |:,lines|do
--trace('setLines', table.unpack(lines))
	self.lines = table.mapi(lines, |line|((WindowLine(line))))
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
		self.size:set(self.textWidth + 3, #self.lines + 2):clamp(ui.bbox)
		self:refreshBorder()
	end
	return self
end

local mousePosAddr = ramaddr'mousePos'
local lastMousePosAddr = ramaddr'lastMousePos'
Window.update = |:|do
	if self.hidden then return end
	if self.noInteraction then return end

	--[[
	if mouse press then
	set line according to xy
	and then do an 'ok'
	(no cancel?  right-click?)
	--]]
	-- only reselect upon movement
	local mx, my = peekw(mousePosAddr), peekw(mousePosAddr+2)
	local lmx, lmy = peekw(lastMousePosAddr), peekw(lastMousePosAddr+2)
	local needsRefresh = not (mx == lmx and my == lmy)
	-- should we do an initial mouse update?
	-- yes if the client is using the mouse
	-- no if it they're not (or it'll make the menu init at a random location)
	if needsRefresh then
		local sx, sy = getScreenSize()
		local x = mx / sx * ui.size.x * 8
		local y = my / sy * ui.size.y * 8
		if (self.pos.x + 1) * 8 <= x and x < (self.pos.x + self.size.x - 1) * 8
		and (self.pos.y + 1) * 8 <= y and y < (self.pos.y + self.size.y - 1) * 8
		then
			-- already +1 since border offsets by 1
			local lineIndex = math.floor(y / 8 - self.pos.y)
			lineIndex += self.firstLine
			while lineIndex > 1
			and self.lines[lineIndex]
			and self.lines[lineIndex].cantSelect
			do
				lineIndex -= 1
			end
			self.currentLine = self.lines[lineIndex] and self.selectableLines:findi(self.lines[lineIndex]) or 1
			self:moveCursor(0)
		end
	end
	if keyp'mouse_left' then
		self:ok()
	elseif keyp'mouse_right' then
		self:cancel()
	end

	-- TODO what should page-up / page-down be?
	-- note that I've already got l/r for rotate camera and l2/r2 for switch party ...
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
		if self.onMenu then self:onMenu() end
		return true
	elseif self.client:btnp'l' then
		self:moveCursor(-ui.size.y)
		return true
	elseif self.client:btnp'r' then
		self:moveCursor(ui.size.y)
		return true
	end

	-- if a menu option became disabled ... advance
	local line = self.selectableLines[self.currentLine]
	if line and line.disabled and line:disabled() then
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
	self.winstack:removeObject(self)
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
	until not (line.disabled and line:disabled())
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
	if not self.hideBG then
		ui:drawWindow(self.border)
	end
	local cursorx, cursory = self.border.min:unpack()
	-- TODO some (more) and (less) display
	local i = math.max(1, self.firstLine)
	while
	--cursory < self.border.max.y and
	i <= #self.lines
	do
		local line = self.lines[i]

		local lhs
		local sel = line == self.selectableLines[self.currentLine]
		if cursory >= 0 and cursory <= ui.size.y then
			if not (self.noInteraction or self.hideCursor)
			and sel
			then
				text('>', cursorx * 8, cursory * 8, colors.white, colors.clear)
			end
			local x, y = (cursorx + 1) * 8, cursory * 8

			if line.text and #line.text > 0 then
				local disabled
				if line.disabled then
					disabled = line:disabled()
				end

				text(line.text, x, y, line:color(disabled), colors.clear)
			end

			if line.onDraw then line:onDraw(x,y, sel) end
		end
		cursory += 1
		i += 1
	end
	if self.transparent then
		blend(-1)
	end
end

Window.doModal = |:| do	-- :run() or nah?
	-- modal wait for close
	while not self.closed do
		yield(self)
	end
	return self
end

return Window
