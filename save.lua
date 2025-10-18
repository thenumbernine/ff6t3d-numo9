-- not sure how to do save load so here this is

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

	local persistBlobAddr = blobaddr'persist'
	local persistBlobSize = blobsize'persist'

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
  ofs=2159,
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
{name="leadArmy", ofs=2319, size=1},
{name="gold", ofs=2320, size=4},
{
  name="backpack",
  ofs=2324,
  count=256,
  fields={
    {name="item", ofs=0, size=2},
    {name="count", ofs=2, size=2},
  },
  size=4,
},
{name="done", ofs=3348, size=0},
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
					o[field.name] = strcpy(addr + field.ofs, field.size)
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
trace('reading', fieldstack:concat'.'..'.'..field.name, o[field.name])
			end
			return o
		end

		-- TODO offset for save file #
		local addr = persistBlobAddr

		local saveVer = peekw(addr)
		local fields = assert.index(fieldsForVersion, saveVer, "can't load that version")
		local o = readfields(fields, addr)
		
		print('results =', getfenv(0).require'ext.tolua'(o))
		self.player.gold = o.gold

		self.armies = table()
		self.army = nil
		--[[
		self.army = Army{
			client = client,
			affiliation = 'good',
		}
		-- does this do in Army ctor?
		self.armies:insertUnique(self.army)
		--]]

		local entForIndex = {}
		for i,srcent in ipairs(o.ents) do
			-- whats an indicator of the ent field existence?
			if srcent.hpMax > 0 then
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
				local e = entForIndex[srcent.ent]
				entsForThisArmy[j-1] = e 
			end
			if next(entsForThisArmy) then
				local leader = entsForThisArmy[srcarmy.leader]
				
				-- make army
				local army = Army{
					client = self,
					ents = table.values(entsForThisArmy),
					leader = leader,
				}
				armiesForIndex[i-1] = army
				self.armies:insert(army)
			end
		end
		self.army = armiesForIndex[o.leadArmy]

		-- TODO at this point if any created ents dont have an army thenn  they gotta be destroyed or the game crashes
		for k,ent in pairs(entForIndex) do
			if not ent.army then
				trace('!!! DANGER !!! Loaded ent '..k..' was not attached to any army -- throwing it away')
				-- we just inserted it so removing it should be no problem right...?
				-- TODO rename table.removeObject to table.removeValue
				ents:removeObject(ent)
			end
		end
	
		self.backpack = table()
		for _,entry in ipairs(o.backpack) do
			if entry.count > 0 then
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
			poke(addr, x)
			addr += 1
		end
		local pushword = |x, name| do
-- extra debugging, to validate what is being written
trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 2)
			pokew(addr, x)
			addr += 2
		end
		local pushlong = |x, name| do
-- extra debugging, to validate what is being written
trace('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 4)
			pokel(addr, x)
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
trace('writing', addr-persistBlobAddr, name, item?.name)
			local i = (table.findi(items, item) or 0) - 1
			-- how many max items? 64k?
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
			local ent = allEnts[i]
			if not ent then
				pushstring('', 67)
			else
				-- name
				pushstring(ent.name, BattleEnt.maxNameLen, 'name')
				pushlong(ent.standPos.x, 'posx')
				pushlong(ent.standPos.y, 'posy')
				pushlong(ent.standPos.z, 'posz')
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
			end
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
		reportfield('done', 0)
		-- then save items ...
		-- TODO move items from army to ... new Player class
		-- make Player have client or be AI flagged
	end
end, |err| do
	trace(err..'\n'..traceback())
end)
