local dirNameForIndex = require 'util'.dirNameForIndex
local colors = require 'util'.colors
local dirIndexForName = require 'util'.dirIndexForName
local dirForIndex = require 'util'.dirForIndex

local Window = require 'window'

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

local mousePosAddr = ramaddr'mousePos'
local lastMousePosAddr = ramaddr'lastMousePos'
local getScreenSize = require 'numo9.screen'.getScreenSize

TileWindow.update = |:|do
	local client = self.client

	if self.zOptions and #self.zOptions > 1 then
		local t = math.floor(time())
		if t ~= self.zOptionIndexLastTime then
			self.zOptionIndexLastTime = t
			self.zOptionIndex %= #self.zOptions
			self.zOptionIndex += 1
			self.cursorPos.z = self.zOptions[self.zOptionIndex]
			self:onMove()
			return
		end
	end

	-- mouse support
	local mx, my = peekw(mousePosAddr), peekw(mousePosAddr+2)
	local lmx, lmy = peekw(lastMousePosAddr), peekw(lastMousePosAddr+2)
	local needsRefresh = not (mx == lmx and my == lmy)
	if needsRefresh then
		local sx, sy = getScreenSize()
		-- inverse-project
		-- inverse-view
		-- (inverse-model or nah?)
		-- then find where it clicked
		-- (but I can't read a depth buffer?)
		-- (without depth buffer, do I need to traceline through the voxelmap?)
		-- (should I put the depth buffer in FC RAM as well?)
	end


	if client:btnp'a' then
		self?:chooseTile()
		return true
	end
	if client:btnp'b' then
		self:cancel()
		return true
	end
	local stage = client:getStage()
	for dirIndex=0,3 do
		local dirname = dirNameForIndex[dirIndex]
		if client:btnp(dirname) then
			self.zOptions = table()

			local view = client.view
			local dirIndex = (dirIndexForName[dirname] + math.round(view.destAngle / 90) - 1) & 3
			self.cursorPos += dirForIndex![dirIndex]
			if self.cursorPos.x >= 0
			and self.cursorPos.x < stage.size.x
			and self.cursorPos.y >= 0
			and self.cursorPos.y < stage.size.y
			then
				-- TODO instead collect all traversable tiles in this column
				-- and cycle between them
				-- for a battle region, zmin/zmax?

				-- another TODO ... cursor validity vs battle-movement validity

				for z=-1,stage.size.z-1 do
					local blockType = stage:getBlockType(self.cursorPos.x, self.cursorPos.y, z)
					local blockAboveType = stage:getBlockType(self.cursorPos.x, self.cursorPos.y, z+1)
					-- solid? canstand?
					-- who is using the picker?
					if blockType and blockType.solid
					and not (blockAboveType and blockAboveType.solid)
					then
						self.zOptions:insert(z)
					end
				end
				if #self.zOptions == 0 then
					self.zOptions:insert(-1)
				end
				self.cursorPos.z = self.zOptions:last()
			else
				self.cursorPos.z = -1
				self.zOptions:insert(-1)
			end
			self.zOptionIndexLastTime = math.floor(time())
			self.zOptionIndex = self.zOptions:inf(|z| math.abs(z - self.cursorPos.z)) or 1
			self:onMove()
			return true
		end
	end
end

TileWindow.onMove = |:|do
	self.client.view.destCenter:set(self.cursorPos:unpack())
end

TileWindow.draw3D = |:|do
	local Client = require 'client'
	local hiliteTileSurface = Client.hiliteTileSurface
	local hiliteZEps = Client.hiliteZEps

	--if (time() * 10) % 2 >= 1 then return end
	local x,y,z = self.cursorPos:unpack()
	hiliteTileSurface(self.client:getStage(), x,y,z + 3*hiliteZEps, colors.red)
end

TileWindow.close = |:|do
	self.client.view.manual = self.pushViewManual
	TileWindow.super.close(self)
end

return TileWindow
