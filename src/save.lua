-- not sure how to do save load so here this is
return |Client|do

local vec3 = require 'vec.vec3'
local getItem = require 'dbgen'.getItem
local Army = require 'army'
local BattleEnt = require 'battleent'
local items = require 'items'
local jobs = require 'jobs'
local skills = require 'skills'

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

- player:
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
    {name="posx", ofs=16, size=4},
    {name="posy", ofs=20, size=4},
    {name="posz", ofs=24, size=4},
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
    {name="job", ofs=70, size=2},
    {name="skillCommand", ofs=72, size=2},
    {name="skillPassive1", ofs=74, size=2},
    {name="skillPassive2", ofs=76, size=2},
    {name="skillPassive3", ofs=78, size=2},
  },
  size=80,
},
{
  name="armies",
  ofs=2562,
  count=32,
  fields={
    {
      name="ents",
      ofs=0,
      count=4,
      fields={
        {name="ent", ofs=0, size=1},
      },
      size=1,
    },
    {name="leader", ofs=4, size=1},
  },
  size=5,
},
{name="leadArmy", ofs=2722, size=1},
{name="gold", ofs=2723, size=4},
{
  name="backpack",
  ofs=2727,
  count=256,
  fields={
    {name="item", ofs=0, size=2},
    {name="count", ofs=2, size=2},
  },
  size=4,
},
{name="stage", ofs=3751, size=1},
{name="done", ofs=3753, size=0},
-- END AUTOGEN --

		}
	}

	Client.load = |:|do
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
		self.player.gold = o.gold

		self.armies = table()
		self.army = nil
		--[[
		self.army = Army{
			client = client,
			affiliation = 'good',
		}
		--]]

		local loadStage = require 'stages'.loadStage
		local stage = loadStage(o.stage, self)

		local entForIndex = {}
		for i,srcent in ipairs(o.ents) do
			-- whats an indicator of the ent field existence?
			if srcent.hpMax and srcent.hpMax > 0 then
trace('building ent'..(i-1)..' with hpMax '..tostring(srcent.hpMax))
				srcent.gender = BattleEnt.genders[1+srcent.gender]
				srcent.job = jobs[1+srcent.job]
				for _,field in ipairs(BattleEnt.equipFields) do
					srcent[field] = items[1+srcent[field]]
				end
				for _,field in ipairs(BattleEnt.skillFields) do
					srcent[field] = skills[1+srcent[field]]
				end

				srcent.standPos = vec3(srcent.posx, srcent.posy, srcent.posz)
				srcent.onAct = BattleEnt.recruitableOnAct
				srcent.stage = stage
				entForIndex[i-1] = BattleEnt(srcent)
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
					entsForThisArmy[j-1] = e
				end
			end
			if next(entsForThisArmy) then
				local leader
				if not srcarmy.leader then
					trace("!!! DANGER !!! leader didn't appear in the army")
				else
					leader = entsForThisArmy[srcarmy.leader]
					if not leader then
						trace("!!! DANGER !!! invalid leader")
					end
				end
				if not leader then
					leader = select(2, next(entsForThisArmy))
				end

				-- make army
				local army = Army{
					client = self,
					affiliation = 'good',	-- TODO move affiliation to player
					ents = table.values(entsForThisArmy),
					leader = leader,
				}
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

		self.player.backpack = table()
		for _,entry in ipairs(o.backpack) do
			if entry.item ~= 0xffff
			and entry.count > 0
			and entry.count ~= 0xffff
			then
				local item = getItem(entry.item)
				if item then
					-- TODO if not item then complain?
					self.player.backpack:insert{
						item = item,
						count = entry.count,
					}
				end
			end
		end
	end

	Client.save = |:|do
		if self.battle then
			-- or how about dialog popup? or assertion, this shouldnt happen
			trace("you can't save mid-battle")
			return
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
		local reportfield = |name, size, isstring| do
			if not name then return end
			local uniquename = structs:mapi(|struct| struct.name):append{name}:concat'.'
			if havereportedstructs[uniquename] then return end
			havereportedstructs[uniquename] = true
			local tabs = gettab()
			trace(tabs..'{'..table{
				'name="'..tostring(name)..'"',
				'ofs='..getofs(),
				'size='..size,
				isstring and 'string=true' or nil
			}:concat', '
			..'},')
		end
--]===]


		local pushbyte = |x, name| do
-- extra debugging, to validate what is being written
trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 1)
			poke(addr, tonumber(x) or 0)
trace('verifying', ('0x%02x'):format(peek(addr)))
			addr += 1
		end
		local pushword = |x, name| do
-- extra debugging, to validate what is being written
trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 2)
			pokew(addr, tonumber(x) or 0)
trace('verifying', ('0x%04x'):format(peekw(addr)))
			addr += 2
		end
		local pushlong = |x, name| do
-- extra debugging, to validate what is being written
trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 4)
			pokel(addr, tonumber(x) or 0)
trace('verifying', ('0x%08x'):format(peekl(addr)))
			addr += 4
		end
		local pushstring = |s, len, name| do
-- extra debugging, to validate what is being written
trace('writing', addr-persistBlobAddr, name, s)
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
trace('writing', addr-persistBlobAddr, name, i, item?.name)
			pushword(i, name)
		end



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
			pushlong(ent.standPos and ent.standPos.x or 0, 'posx')
			pushlong(ent.standPos and ent.standPos.y or 0, 'posy')
			pushlong(ent.standPos and ent.standPos.z or 0, 'posz')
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
				-- army unit indexes in player ent list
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

		local player = self.player
		pushlong(player.gold, 'gold')

		-- ok no hate but ... max # unique items ....
		local maxBackpack = 256
		for i=1,maxBackpack do
			reportstructbegin('backpack', maxBackpack)
			local entry = player.backpack[i]
			if entry then
				pushitem(entry.item, 'item')
				pushword(entry.count, 'count')
			else
				pushword(0, 'item')	-- push a 0 of the type of item
				pushword(0, 'count')	-- and 0 for count
			end
			reportstructend'backpack'
		end

		local stage = self.army.leader.stage
		pushword(stage!.index, 'stage')

		-- [[
		local gameState = require 'ff6.gamestate'	-- hmm ... this and multiplayer?
		reportstructbegin('gameState', 1)

		local battleFlagSize = 37
		for i=0,battleFlagSize-1 do
			pushbyte(gameState.battleFlagBytes[i] or 0, 'battleFlagByte'..i)
		end

		local treasureFlagSize = 64
		for i=0,36 do
			pushbyte(gameState.treasureFlagBytes[i] or 0, 'treasureFlagByte'..i)
		end

		local mapFlagSize = 224
		for i=0,36 do
			pushbyte(gameState.mapFlagBytes[i] or 0, 'mapFlagByte'..i)
		end

		pushbyte(gameState.currentPartyIndex, 'currentPartyIndex')

		-- no-party characters:
		for i=1,16 do
			pushbyte(gameState.partyCharIndexes[0][i], 'partyCharIndexes_0_'..i)
		end
		for j=1,3 do
			for i=1,4 do
				pushbyte(gameState.partyCharIndexes[j][i], 'partyCharIndexes_'..j..'_'..i)
			end
		end

		-- TODO character and npcState as well? [16+32] .solid and .hidden's <-> 8 bytes
		-- TODO eventually, parent-map too
		-- TODO viewPos
		reportstructend'gameState'
		--]]

		reportfield('done', 0)
	end
end, |err| do
	trace(err..'\n'..traceback())
end)

end
