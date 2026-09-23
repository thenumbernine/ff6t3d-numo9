-- not sure how to do save load so here this is
return |Client|do

local vec3 = require 'vec.vec3'
local getItem = require 'dbgen'.getItem
local Army = require 'army'
local BattleEnt = require 'battleent'
local items = require 'items'
local jobs = require 'jobs'
local skills = require 'skills'
local anims = require 'anims'

-- gameState variables, maybe put them in gameState?
local battleFlagSize = 37
local treasureFlagSize = 64
local mapFlagSize = 224
local formationFlagSize = 512>>3	-- gau only saves 256 but meh let's save them all
-- TODO battleFormationFlagSize = 64

--[[
what to save?

- save file version

- characters
	- stats
	- equipment
	- skills

	(in the original srm file:)
	00        1       ID image ptr
	01        1       ID image ptr
	02        6       character name (0x80 = 'A')
	08        1       level
	09        2       current HP
	0b        2       maximum HP
	0d        2       current MP
	0f        2       maximum MP
	11        3       experience
	14        2       attribute (see above)
	16        1       first menu \
	17        1        second     \
	18        1        third        (see *menu)
	19        1        fourth   __/
	1a        1       vigor
	1b        1       speed
	1c        1       stamina
	1d        1       magic power
	1e        1       equipped esper (see *esper)
	1f        1       weapon   \
	20        1       shield    \
	21        1       helmet        (see *item)
	22        1       armor
	23        1       relic 1   /
	24        1       relic 2  /

- armies:
	- which chars in each army

- client:
	- gold
	- items	- 256 bytes total
		- id # (0-255)
		- count (0-255)
--]]
xpcall(||do
	local currentSaveVer = 1

	local persistBlobAddr = assert(blobaddr'persist')
	local persistBlobSize = assert(blobsize'persist')

	Client.canLoad = |:|do
		return persistBlobAddr
		-- and persistBlobSize > current version size
		and peekw(persistBlobAddr) > 0	-- test first field = save version to be nonzero
	end

	assert.ge(persistBlobSize, 2, "Where's the save file version info? Save files disasbled.")

	-- generated from :save() when you turn on the 'reportfield' option
	-- maybe I'll use this between versions or something so I can pull from old versions correctly
	-- still thinking about how to encode arrays of structs with this ...
	local fieldsForVersion = table{
		[1] = {

-- BEGIN AUTOGEN --
{name="version", ofs=0, size=2},
{
  name="ents",
  ofs=2,
  count=32,
  fields={
    {name="name", ofs=0, size=16, string=true},
    {name="posx", ofs=16, size=4, type='float'},
    {name="posy", ofs=20, size=4, type='float'},
    {name="posz", ofs=24, size=4, type='float'},
    {name="dirIndex", ofs=28, size=1},
    {name="gender", ofs=29, size=1},
    {name="level", ofs=30, size=1},
    {name="hp", ofs=31, size=2},
    {name="hpMax", ofs=33, size=2},
    {name="mp", ofs=35, size=2},
    {name="mpMax", ofs=37, size=2},
    {name="exp", ofs=39, size=4},
    {name="speed", ofs=43, size=1},
    {name="move", ofs=44, size=1},
    {name="jump", ofs=45, size=1},
    {name="hitChance", ofs=46, size=1},
    {name="vigor", ofs=47, size=1},
    {name="stamina", ofs=49, size=1},
    {name="physPower", ofs=50, size=1},
    {name="magicPower", ofs=51, size=1},
    {name="physDefense", ofs=52, size=1},
    {name="magicDefense", ofs=53, size=1},
    {name="physEvade", ofs=54, size=1},
    {name="magicEvade", ofs=55, size=1},
    {name="equipLHand", ofs=56, size=2},
    {name="equipRHand", ofs=58, size=2},
    {name="equipHead", ofs=60, size=2},
    {name="equipBody", ofs=62, size=2},
    {name="equipRelic1", ofs=64, size=2},
    {name="equipRelic2", ofs=66, size=2},
    {name="equipEsper", ofs=68, size=2},
    {name="effects", ofs=70, size=2},
    {name="solidHiddenVehicleFlags", ofs=72, size=1},
    {name="spriteIndex", ofs=73, size=1},
    {name="palette", ofs=74, size=1},
    {name="paletteOffset", ofs=75, size=1},
    {name="walkSpeed", ofs=76, size=1},
    {name="job", ofs=77, size=2},
    {name="skillCommand", ofs=79, size=2},
    {name="skillPassive1", ofs=81, size=2},
    {name="skillPassive2", ofs=83, size=2},
    {name="skillPassive3", ofs=85, size=2},
    {name="stage", ofs=87, size=2},
  },
  size=89,
},
{
  name="armies",
  ofs=2850,
  count=32,
  fields={
    {
      name="ents",
      ofs=0,
      count=16,
      fields={
        {name="ent", ofs=0, size=1},
      },
      size=1,
    },
    {name="leader", ofs=16, size=1},
  },
  size=17,
},
{name="leadArmy", ofs=3394, size=1},
{name="gold", ofs=3395, size=4},
{
  name="backpack",
  ofs=3399,
  count=256,
  fields={
    {name="item", ofs=0, size=2},
    {name="count", ofs=2, size=2},
  },
  size=4,
},
{
  name="gameState",
  ofs=4423,
  count=1,
  fields={
    {name="stage", ofs=0, size=2},
    {name="parentMapIndex", ofs=2, size=2},
    {name="parentMapPosX", ofs=4, size=1},
    {name="parentMapPosY", ofs=5, size=1},
    {name="currentPartyIndex", ofs=6, size=1},
    {name="partyCharIndexes_1_1", ofs=7, size=1},
    {name="partyCharIndexes_1_2", ofs=8, size=1},
    {name="partyCharIndexes_1_3", ofs=9, size=1},
    {name="partyCharIndexes_1_4", ofs=10, size=1},
    {name="partyCharIndexes_2_1", ofs=11, size=1},
    {name="partyCharIndexes_2_2", ofs=12, size=1},
    {name="partyCharIndexes_2_3", ofs=13, size=1},
    {name="partyCharIndexes_2_4", ofs=14, size=1},
    {name="partyCharIndexes_3_1", ofs=15, size=1},
    {name="partyCharIndexes_3_2", ofs=16, size=1},
    {name="partyCharIndexes_3_3", ofs=17, size=1},
    {name="partyCharIndexes_3_4", ofs=18, size=1},
    {name="partyCharIndexes_4_1", ofs=19, size=1},
    {name="partyCharIndexes_4_2", ofs=20, size=1},
    {name="partyCharIndexes_4_3", ofs=21, size=1},
    {name="partyCharIndexes_4_4", ofs=22, size=1},
    {name="partyCharIndexes_4_5", ofs=23, size=1},
    {name="partyCharIndexes_4_6", ofs=24, size=1},
    {name="partyCharIndexes_4_7", ofs=25, size=1},
    {name="partyCharIndexes_4_8", ofs=26, size=1},
    {name="partyCharIndexes_4_9", ofs=27, size=1},
    {name="partyCharIndexes_4_10", ofs=28, size=1},
    {name="partyCharIndexes_4_11", ofs=29, size=1},
    {name="partyCharIndexes_4_12", ofs=30, size=1},
    {name="partyCharIndexes_4_13", ofs=31, size=1},
    {name="partyCharIndexes_4_14", ofs=32, size=1},
    {name="partyCharIndexes_4_15", ofs=33, size=1},
    {name="partyCharIndexes_4_16", ofs=34, size=1},
    {
      name="battleFlagBytes",
      ofs=35,
      count=37,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
    {
      name="treasureFlagBytes",
      ofs=72,
      count=64,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
    {
      name="mapFlagBytes",
      ofs=136,
      count=224,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
    {
      name="formationFlagBytes",
      ofs=360,
      count=64,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
  },
  size=424,
},
{name="done", ofs=4847, size=0},
-- END AUTOGEN --

		}
	}

	Client.load = |:|do
		local loadStage = require 'stages'.loadStage

		local readfields
local fieldstack = table()
		readfields = |fields, addr| do
			local o = {}
			for _,field in ipairs(fields) do
				if field.count then
fieldstack:insert(field.name)
					local ar = table()
					for i=0,field.count-1 do
						ar:insert(readfields(field.fields, addr + field.ofs + i * field.size))
					end
					o[field.name] = ar
fieldstack:remove()
				elseif field.string then
					o[field.name] = strcpy(addr + field.ofs, field.size):match'^%Z*'
				elseif field.type == 'float' then
					o[field.name] = peekf(addr + field.ofs)
				elseif field.size == 1 then
					o[field.name] = peek(addr + field.ofs)
				elseif field.size == 2 then
					o[field.name] = peekw(addr + field.ofs)
				elseif field.size == 4 then
					o[field.name] = peekl(addr + field.ofs)
				elseif field.size == 0 then
					assert.eq(field.name, 'done')
				-- else unknown fields, or warning
				else
					trace('!!! WARNING idk how to handle '..tostring(field.name))
				end
trace('reading', addr + field.ofs - persistBlobAddr, fieldstack:concat'.'..'.'..field.name, o[field.name])
			end
			return o
		end

		-- TODO offset for save file #
		local addr = persistBlobAddr

		local saveVer = peekw(addr)
		local fields = assert.index(fieldsForVersion, saveVer, "can't load that version")
trace(tstamp(), 'readfields() begin')
		local o = readfields(fields, addr)
trace(tstamp(), 'readfields() end')

		-- truncate before debug-serialization
		-- don't remove so we dont screw up indexing for armies
		for i,srcent in ipairs(o.ents) do
			if srcent.hpMax == 0 then o.ents[i] = {} end
		end
		for _,army in ipairs(o.armies) do
			for i,e in ipairs(army.ents) do
				if e.ent == 0xff then army.ents[i] = {} end
			end
			if army.leader == 0xff then army.leader = nil end
		end

--trace(getfenv(0).require'ext.tolua'(o))
		self.gold = o.gold

		-- reset client.armies before adding them
		self.armies = table()
		self.army = nil
		--[[
		self.army = Army{
			client = client,
			affiliation = 'good',
		}
		--]]


		-- now for gameState...
		-- make sure to load the gameState flags *before* loading the stage
		-- so that the stage ctor will know what things like treasures to make and what not to
		local gameState = require 'ff6.gamestate'	-- hmm ... this and multiplayer?
		-- also set later, immediately in scene.startClient, but I'm getting a runEvent() error that it's not set ... hmm ...
		gameState.client = self

		-- these are zero-based. in fact, they are empty by default.
		for i=0,battleFlagSize-1 do
			local x = o.gameState[1].battleFlagBytes[i+1].i
			if x ~= 0 then gameState.battleFlagBytes[i] = x end
		end
		for i=0,treasureFlagSize-1 do
			local x = o.gameState[1].treasureFlagBytes[i+1].i
			if x ~= 0 then gameState.treasureFlagBytes[i] = x end
		end
		for i=0,mapFlagSize-1 do
			local x = o.gameState[1].mapFlagBytes[i+1].i
			if x ~= 0 then gameState.mapFlagBytes[i] = x end
		end
		for i=0,formationFlagSize-1 do
			local x = o.gameState[1].formationFlagBytes[i+1].i
			if x ~= 0 then gameState.formationFlagBytes[i] = x end
		end

		local eventEnv = require 'ff6.event-env'
		local entForIndex = {}
		for i,srcent in ipairs(o.ents) do
--trace('building ent'..(i-1)..' from '..getfenv(0).require'ext.tolua'(srcent))
			-- whats an indicator of the ent field existence?
			if srcent.hpMax and srcent.hpMax > 0 then
				srcent.gender = BattleEnt.genders[1+srcent.gender]

				srcent.solid = 0 ~= 1 & srcent.solidHiddenVehicleFlags
				srcent.hidden = 0 ~= 2 & srcent.solidHiddenVehicleFlags
				srcent.scriptDeleted = 0 ~= 4 & srcent.solidHiddenVehicleFlags
				srcent.eventVehicle = gameState.allVehicleNames[srcent.solidHiddenVehicleFlags >> 3]
				srcent.solidHiddenVehicleFlags = nil

				srcent.job = jobs[1+srcent.job]
				for _,field in ipairs(BattleEnt.equipFields) do
					srcent[field] = items[1+srcent[field]]
				end
				for _,field in ipairs(BattleEnt.skillFields) do
					srcent[field] = skills[1+srcent[field]]
				end

				local spriteIndex = srcent.spriteIndex
				srcent.spriteIndex = nil

				srcent.stage = srcent.stage > 0 and loadStage(srcent.stage, self) or nil

				srcent.standPos = vec3(srcent.posx, srcent.posy, srcent.posz)
				srcent.onAct = BattleEnt.recruitableOnAct

				local dstent = BattleEnt(srcent)
				entForIndex[i-1] = dstent

				-- set after BattleEnt is constructed:
				eventEnv.setEntEffectFlagsInt(dstent, srcent.effects)
				dstent.anim = anims[1+spriteIndex] or dstent.anim

				dstent.palette = srcent.palette
				dstent.paletteOffset = srcent.paletteOffset
				dstent.walkSpeed = srcent.walkSpeed
			end
		end

		-- NOTICE theres no master list of entities-per-client
		-- its all in the armies
		-- so if no armies are saved to hold an ent then the ent gets lost

		local armiesForIndex = {}
		for i,srcarmy in ipairs(o.armies) do
			local entsForThisArmy = {}
			for j,srcent in ipairs(srcarmy.ents) do
				if srcent.ent then
					local e = entForIndex[srcent.ent]
--print('setting army '..i..' ent '..j..' to entForIndex '..srcent.ent, e)
					entsForThisArmy[j-1] = e
				end
			end
			do--if next(entsForThisArmy) then
				local leader
				if not srcarmy.leader then
					if next(entsForThisArmy) then
						trace("!!! DANGER !!! team "..i.." leader didn't appear in the army")
					end
				else
					leader = entsForThisArmy[srcarmy.leader]
					if not leader then
						trace("!!! DANGER !!! team "..i.." invalid leader")
					end
				end
				if not leader then
					leader = select(2, next(entsForThisArmy))
				end

				-- make army
				local army = Army{
					client = self,
					affiliation = 'good',	-- TODO move affiliation to client
					ents = table.values(entsForThisArmy),
					leader = leader,
				}
assert.eq(self.armies[i], army)
				armiesForIndex[i-1] = army
			end
		end
		self.army = armiesForIndex[o.leadArmy]
		if not self.army then
			trace("!!! DANGER !!! couldn't find the lead army in the army list")
		end

		-- TODO at this point if any created ents dont have an army thenn  they gotta be destroyed or the game crashes
		for k,ent in pairs(entForIndex) do
			if not ent.army then
				trace('!!! DANGER !!! Loaded ent '..k..' was not attached to any army -- throwing it away')
				-- we just inserted it so removing it should be no problem right...?
				-- TODO rename table.removeObject to table.removeValue
				ent.stage.ents:removeObject(ent)
			end
		end

		self.backpack = table()
		for _,entry in ipairs(o.backpack) do
			if entry.item ~= 0xffff
			and entry.count > 0
			and entry.count ~= 0xffff
			then
				local item = getItem(entry.item)
				if item then
					-- TODO if not item then complain?
					self.backpack:insert{
						item = item,
						count = entry.count,
					}
				end
			end
		end

		-- [[ setup party stuff now that ents are loaded
		gameState.currentPartyIndex = o.gameState[1].currentPartyIndex
		for partyIndex=1,#self.armies do
			local army = self.armies[partyIndex]
			if partyIndex <= 4 then
				local maxEntIndex = partyIndex == 4 and 16 or 4
				-- enumerate all valid partyCharIndexes <-> those should map to armies[].ents[]
				local armyEntIndex = 1
				for entIndex=1,maxEntIndex do
					local charIndex = o.gameState[1]['partyCharIndexes_'..partyIndex..'_'..entIndex]
					gameState.partyCharIndexes[partyIndex][entIndex] = charIndex
					if charIndex < 16 then
						gameState.characters[1+charIndex] = army.ents[armyEntIndex]
print('assigning characters['..charIndex..'] =', army.ents[armyEntIndex].name, '(vs charstats', require'ff6.charstats'.charNames[1+charIndex], ')')
						armyEntIndex += 1
					end
--print('loading partyChartIndexes['..partyIndex..']['..entIndex..'] = '..charIndex, gameState.characters[1+charIndex])
				end
			end
		end

		-- this is saved from client.stage ... can we assert client.stage == gameState.currentStage ?
		self.stage = o.gameState[1].stage > 0 and loadStage(o.gameState[1].stage, self) or nil
		gameState.currentStage = self.stage

		gameState.parentMapIndex =
			o.gameState[1].parentMapIndex
			and o.gameState[1].parentMapIndex > 0
			and o.gameState[1].parentMapIndex
			or 0	-- default from ff6/event/start.lua's setParentMap
		gameState.parentMapPos:set(
			o.gameState[1].parentMapPosX or 84,	-- default from ff6/event/start.lua's setParentMap
			o.gameState[1].parentMapPosY or 33	-- default from ff6/event/start.lua's setParentMap
		)

		self:refreshStage(self.stage)
		--]]

print('Client.load: #client.armies', #self.armies)
for i,army in ipairs(self.armies) do
	print('Client.load: #client.armies['..i..'].ents', #self.armies[i].ents)
end
if not self.armies[5] then
	print('Client.load: !!! DANGER !!! lost armies[5], the view-army')
elseif #self.armies[5].ents == 0 then
	print('Client.load: !!! DANGER !!! lost armies[5].ents[1], the view-entity')
end

	end

	Client.save = |:|do
		if self.battle then
			-- or how about dialog popup? or assertion, this shouldnt happen
			local msg = "!!! tried to save mid-battle -- bailing out"
			print(msg)
			local fork = require 'util'.fork
			fork(|| self:dialog(msg))
			return
		end
		-- make sure there's no threads, as we aren't going to bother saving them
		if #require'util'.threads.threads > 0 then
			local msg = "!!! tried to save with #util.threads == "..#require'util'.threads.threads..' -- bailing out'
			print(msg)
			local fork = require 'util'.fork
			fork(|| self:dialog(msg))
			return
		end

		-- don't hard limit drawThreads, cuz they shouldnt modify game state
		-- and the save flash is a drawThread
		if #self.drawThreads.threads > 0 then
			trace("!!! warning !!! #client.drawThreads == "..#self.drawThreads.threads)
		end

		-- if the map had a start script then we also probably don't want to save it ...
		local clientStageIndex = self.stage.index
		local clientStageArgs = require 'stages'.stageArgs[clientStageIndex]
		if clientStageArgs.useStartEvent then
			trace('!!! WARNING !!! map had a start-script.  Saving then reloading will skip its contents.  This might be a bad idea...')
		end

		-- TODO offset for save file #
		local addr = persistBlobAddr

-- [===[ this is all for code generation of the load struct above

		local structs = table()
		local getofs = ||do
			local last = structs:last()
			local lastbase = last and last.addr or persistBlobAddr
			return addr - lastbase
		end
		local tab = '  '
		local gettab = || (tab:rep(2*#structs))
		local havereportedstructs = {}
		local reportstructbegin = |name, count| do
			local tabs = gettab()

			local structofs = getofs()	-- get before pushing our struct entry

			-- always push so end can always pop, but only record the first
			structs:insert{
				name = name,
				addr = addr,
			}
			local uniquename = structs:mapi(|struct| struct.name):concat'.'

			if havereportedstructs[uniquename] then return end
			trace(tabs..'{')
			tabs ..= tab
			trace(tabs..'name="'..name..'",')
			trace(tabs..'ofs='..structofs..',')
			trace(tabs..'count='..count..',')
			trace(tabs..'fields={')

		end
		local reportstructend = |name| do
			local uniquename = structs:mapi(|struct| struct.name):concat'.'
			local laststruct = structs:remove()
			assert.eq(laststruct.name, name)
			if havereportedstructs[uniquename] then return end
			havereportedstructs[uniquename] = true

			local tabs = gettab()
			trace(tabs..tab..'},')
			trace(tabs..tab..'size='..(addr - laststruct.addr)..',')
			trace(tabs..'},')
		end
		local reportfield = |name, size, isstring, fieldType| do
			if not name then return end
			local uniquename = structs:mapi(|struct| struct.name):append{name}:concat'.'
			if havereportedstructs[uniquename] then return end
			havereportedstructs[uniquename] = true
			local tabs = gettab()
			trace(tabs..'{'..table{
				'name="'..tostring(name)..'"',
				'ofs='..getofs(),
				'size='..size,
				isstring and 'string=true'
				or fieldType and 'type='..fieldType
				or nil
			}:concat', '
			..'},')
		end
--]===]


		local pushbyte = |x, name| do
-- extra debugging, to validate what is being written
--trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 1)
			poke(addr, tonumber(x) or 0)
--trace('verifying', ('0x%02x'):format(peek(addr)))
			addr += 1
		end
		local pushword = |x, name| do
-- extra debugging, to validate what is being written
--trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 2)
			pokew(addr, tonumber(x) or 0)
--trace('verifying', ('0x%04x'):format(peekw(addr)))
			addr += 2
		end
		local pushlong = |x, name| do
-- extra debugging, to validate what is being written
--trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 4)
			pokel(addr, tonumber(x) or 0)
--trace('verifying', ('0x%08x'):format(peekl(addr)))
			addr += 4
		end
		local pushfloat = |x, name| do
-- extra debugging, to validate what is being written
--trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 4, nil, 'float')
			pokef(addr, tonumber(x) or 0)
--trace('verifying', ('0x%08x'):format(peekf(addr)))
			addr += 4
		end
		local pushstring = |s, len, name| do
-- extra debugging, to validate what is being written
--trace('writing', addr-persistBlobAddr, name, s)
			reportfield(name, len, true)
			-- TODO strcpy(addr, str) for copying from string to mem
			for j=0,len-1 do
				poke(addr, s:byte(j+1) or 0)
				addr += 1
			end
		end
		local pushitem = |item, name| do
-- extra debugging, to validate what is being written
			local i = (table.findi(items, item) or 0) - 1
			-- how many max items? 64k?
--trace('writing', addr-persistBlobAddr, name, i, item?.name)
			pushword(i, name)
		end


		local gameState = require 'ff6.gamestate'	-- hmm ... this and multiplayer?

		pushword(currentSaveVer, 'version')

		-- then save units
		local allEnts = table():append(self.armies:mapi(|army| army.ents):unpack())
		if #allEnts > Client.maxTeamSize then
trace'!!! how did you get so many units in your team? !!!'
			allEnts = allEnts:sub(1, Client.maxTeamSize)
		end
		for i=1,Client.maxTeamSize do
			reportstructbegin('ents', Client.maxTeamSize)
			local ent = allEnts[i] or {}
			-- name
			pushstring(ent.name or '', BattleEnt.maxNameLen, 'name')
			pushfloat(ent.standPos and ent.standPos.x or 0, 'posx')
			pushfloat(ent.standPos and ent.standPos.y or 0, 'posy')
			pushfloat(ent.standPos and ent.standPos.z or 0, 'posz')
			pushbyte(ent.dirIndex, 'dirIndex')
			pushbyte((BattleEnt.genders:findi(ent.gender) or 0) - 1, 'gender')
			pushbyte(ent.level, 'level')
			pushword(ent.hp, 'hp')
			pushword(ent.hpMax, 'hpMax')
			pushword(ent.mp, 'mp')
			pushword(ent.mpMax, 'mpMax')
			pushlong(ent.exp, 'exp')
			-- current attributes or nah?
			pushbyte(ent.speed, 'speed')
			pushbyte(ent.move, 'move')
			pushbyte(ent.jump, 'jump')
			pushbyte(ent.hitChance, 'hitChance')
			pushbyte(ent.vigor, 'vigor')
			pushbyte(ent.speed, 'speed')
			pushbyte(ent.stamina, 'stamina')
			pushbyte(ent.physPower, 'physPower')
			pushbyte(ent.magicPower, 'magicPower')
			pushbyte(ent.physDefense, 'physDefense')
			pushbyte(ent.magicDefense, 'magicDefense')
			pushbyte(ent.physEvade, 'physEvade')
			pushbyte(ent.magicEvade, 'magicEvade')
			-- equip
			for j,field in ipairs(BattleEnt.equipFields) do
				pushitem(ent[field], field)
			end
			-- status-effects
			-- bit of a hack to be like the OG, but doesn't scale to my current system just yet ...
			-- honestly my system is variable with attributes, but the save file is currently all fixed arrays... might have to change that...
			local eventEnv = require 'ff6.event-env'
			pushword(eventEnv.getEntEffectFlagsInt(ent), 'effects')
			-- solid + hidden flags
			pushbyte(
				(ent.solid and 1 or 0)
				| (ent.hidden and 2 or 0)
				| (ent.scriptDeleted and 4 or 0)
				| ((gameState.allVehicleNames:findi(ent.eventVehicle) or 0) << 3),
				'solidHiddenVehicleFlags'
			)

			-- TODO save .eventVehicle index in gameState.allVehicleNames

			-- spriteIndex <-> anims[] (if applicable)
			pushbyte(
				(table.findi(anims, ent.anim) or 0) - 1,
				'spriteIndex'
			)
			pushbyte(ent.palette, 'palette')
			pushbyte(ent.paletteOffset, 'paletteOffset')
			pushbyte(ent.walkSpeed, 'walkSpeed')
			-- job
			-- max jobs? 64k?
			local jobIndex = (table.findi(jobs, ent.job) or 0) - 1
			pushword(jobIndex, 'job')
			-- skills
			for _,field in ipairs(BattleEnt.skillFields) do
				local j = (table.findi(skills, ent[field]) or 0) - 1
				-- max skills 64k
				pushword(j, field)
			end

			local stage = ent.stage
			pushword(stage and stage!.index or 0, 'stage')

			-- TODO job skills learn stuff, which ones youve learned so far
			reportstructend'ents'
		end

		-- then save armies - which units, in what order
		for i=1,Client.maxTeamSize do
			reportstructbegin('armies', Client.maxTeamSize)
			local army = self.armies[i]
			if not army then
				for j=1,Client.maxArmySize do
					reportstructbegin('ents', Client.maxArmySize)
					pushbyte(-1, 'ent')
					reportstructend('ents')
				end
				pushbyte(-1, 'leader')
			else
				-- army unit indexes in client ent list
				for j=1,Client.maxArmySize do
					reportstructbegin('ents', Client.maxArmySize)
					local ent = army.ents[j]
					-- TODO why is it pushing 0 and not -1?
					local findloc = allEnts:findi(ent)
					local index = (findloc or 0) - 1
					pushbyte(index, 'ent')
					reportstructend('ents')
				end
				-- leader index in army
				local index = (army.ents:findi(army.leader) or 0) - 1
				pushbyte(index, 'leader')
			end
			reportstructend'armies'
		end

		local leadArmyIndex = (self.armies:findi(self.army) or 0) - 1
		pushbyte(leadArmyIndex, 'leadArmy')

		pushlong(self.gold, 'gold')

		-- ok no hate but ... max # unique items ....
		local maxBackpack = 256
		for i=1,maxBackpack do
			reportstructbegin('backpack', maxBackpack)
			local entry = self.backpack[i]
			if entry then
				pushitem(entry.item, 'item')
				pushword(entry.count, 'count')
			else
				pushword(0, 'item')	-- push a 0 of the type of item
				pushword(0, 'count')	-- and 0 for count
			end
			reportstructend'backpack'
		end

		-- [[
		reportstructbegin('gameState', 1)

		-- this is saved from client.stage, but loaded into both client.stage and gameState.currentStage
		local stage = self.stage
		pushword(stage and stage!.index or 0, 'stage')

		pushword(gameState.parentMapIndex and gameState.parentMapIndex or -1, 'parentMapIndex')
		pushbyte(gameState.parentMapPos.x, 'parentMapPosX')
		pushbyte(gameState.parentMapPos.y, 'parentMapPosY')

		pushbyte(gameState.currentPartyIndex, 'currentPartyIndex')

		for partyIndex=1,4 do
			local maxEntIndex = partyIndex == 4 and 16 or 4
			for entIndex=1,maxEntIndex do
--print('saving partyChartIndexes['..partyIndex..']['..entIndex..'] = '..gameState.partyCharIndexes[partyIndex][entIndex])
				pushbyte(gameState.partyCharIndexes[partyIndex][entIndex], 'partyCharIndexes_'..partyIndex..'_'..entIndex)
			end
		end

		for i=0,battleFlagSize-1 do
			reportstructbegin('battleFlagBytes', battleFlagSize)
			pushbyte(gameState.battleFlagBytes[i] or 0, 'i')
			reportstructend'battleFlagBytes'
		end
		for i=0,treasureFlagSize-1 do
			reportstructbegin('treasureFlagBytes', treasureFlagSize)
			pushbyte(gameState.treasureFlagBytes[i] or 0, 'i')
			reportstructend'treasureFlagBytes'
		end
		for i=0,mapFlagSize-1 do
			reportstructbegin('mapFlagBytes', mapFlagSize)
			pushbyte(gameState.mapFlagBytes[i] or 0, 'i')
			reportstructend'mapFlagBytes'
		end
		for i=0,formationFlagSize-1 do
			reportstructbegin('formationFlagBytes', formationFlagSize)
			pushbyte(gameState.formationFlagBytes[i] or 0, 'i')
			reportstructend'formationFlagBytes'
		end

		-- TODO eventually, parent-map too
		-- TODO viewPos
		reportstructend'gameState'
		--]]

		reportfield('done', 0)


-- sometimes view gets lost, and if it saves view lost then the save file won't load ...
print('Client.save: #client.armies', #self.armies)
for i,army in ipairs(self.armies) do
	print('Client.save: #client.armies['..i..'].ents', #self.armies[i].ents)
end
if not self.armies[5] then
	print('Client.save: !!! DANGER !!! lost armies[5], the view-army')
elseif #self.armies[5].ents == 0 then
	print('Client.save: !!! DANGER !!! lost armies[5].ents[1], the view-entity')
end
-- TODO TODO
-- when view is lost. view.army still points to armies[5]
-- but armies[5].ents is empty, and its leader is nil

-- TODO also warn if any characters sprites don't match their jobs (I think something in save() or load() is mixing these up...)

	end
end, |err| do
	trace(err..'\n'..traceback())
end)

end
