local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Entity = require 'entity'

local Entrance = Entity:subclass()
Entrance.name = 'Entrance'
Entrance.init = |:,args|do
	Entrance.super.init(self, args)
	if args.destStageIndex then
		self.destStageIndex = args.destStageIndex
	elseif args.destStage then
		local stageIndexForName = require 'stages'.stageIndexForName
		self.destStageIndex = stageIndexForName[args.destStage]
		if not self.destStageIndex then
			print(("!!! WARNING !!! destStage %q does not exist -- removing entrance"):format(args.destStage))
			self:delete()
			return
		end
	else
		error("Entrance needs either destStage or destStageIndex")
	end
	self.destPos = args!.destPos:clone()
	self.viewAngle = args.viewAngle
	self.turnDirIndex = args.turnDirIndex
	self.offsetDest = args.offsetDest	-- set to let touching bbox entrances offset into the destination
end
Entrance.solid = false
Entrance.canBattle = false

Entrance.draw = ||do end
--[[ debugging...
local TouchTrigger = require 'entity.touchtrigger'
Entrance.draw = TouchTrigger.draw
--]]

-- how about .touch instead?
Entrance.touch = |:,who|do
	-- only operate on human players
	local army = who.army
	if not army then return end
	local client = who.client
	if not client then return end
	local Client = require 'client'
	if not Client:isa(client) then return end

--	if who.standPos == who.lastStandPos then return end

	local destPos = self!.destPos
	if self.offsetDest then destPos += who.standPos - self.standPos end

	local view = client.view

	-- TODO don't do client in loadStage, since thats a server-only function
	local loadStage = require 'stages'.loadStage
	local newStage = loadStage(self.destStageIndex)

	-- move the army to the new stage
	-- this will check if army is the client's main .army
	-- and if so call client:refreshStage
	army:moveToStage(newStage, destPos)

	if self.turnDirIndex then
		army:turnView(self.turnDirIndex)
	elseif self.viewAngle then
		view.angle = self.viewAngle
		view.destAngle = self.viewAngle
	end
end

return Entrance
