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

	assert.ge(persistBlobSize, 2, "Where's the save file version info? Save files disasbled.")

	-- generated from :save() when you turn on the 'reportfield' option
	-- maybe I'll use this between versions or something so I can pull from old versions correctly
	-- still thinking about how to encode arrays of structs with this ...
	local fieldsForVersion = table{
		[1] = {

			-- BEGIN AUTOGEN --
			{name="version", ofs=0, size=2},
			{
			  name="ent",
			  ofs=2,
			  count=32,
			  fields={
				{name="name", ofs=0, size=16},
				{name="gender", ofs=16, size=1},
				{name="level", ofs=17, size=1},
				{name="hp", ofs=18, size=2},
				{name="hpMap", ofs=20, size=2},
				{name="mp", ofs=22, size=2},
				{name="mpMax", ofs=24, size=2},
				{name="exp", ofs=26, size=4},
				{name="speed", ofs=30, size=1},
				{name="move", ofs=31, size=1},
				{name="jump", ofs=32, size=1},
				{name="hitChance", ofs=33, size=1},
				{name="vigor", ofs=34, size=1},
				{name="stamina", ofs=36, size=1},
				{name="physPower", ofs=37, size=1},
				{name="magicPower", ofs=38, size=1},
				{name="physDefense", ofs=39, size=1},
				{name="magicDefense", ofs=40, size=1},
				{name="physEvade", ofs=41, size=1},
				{name="magicEvade", ofs=42, size=1},
				{name="equipLHand", ofs=43, size=2},
				{name="equipRHand", ofs=45, size=2},
				{name="equipHead", ofs=47, size=2},
				{name="equipBody", ofs=49, size=2},
				{name="equipRelic1", ofs=51, size=2},
				{name="equipRelic2", ofs=53, size=2},
				{name="equipEsper", ofs=55, size=2},
				{name="job", ofs=57, size=2},
				{name="skillCommand", ofs=59, size=2},
				{name="skillPassive1", ofs=61, size=2},
				{name="skillPassive2", ofs=63, size=2},
				{name="skillPassive3", ofs=65, size=2},
			  },
			},
			{
			  name="army",
			  ofs=2146,
			  count=32,
			  fields={
				{
				  name="ents",
				  ofs=0,
				  count=4,
				  fields={
					{name="ent", ofs=0, size=1},
				  },
				},
				{name="leader", ofs=4, size=1},
			  },
			},
			{name="gold", ofs=2306, size=4},
			{
			  name="backpack",
			  ofs=2310,
			  count=256,
			  fields={
				{name="item", ofs=0, size=2},
				{name="count", ofs=2, size=2},
			  },
			},
			{name="done", ofs=3334, size=0},
			-- END AUTOGEN --

		}
	}

	Client.load = |:|do
		local addr = persistBlobAddr
		local saveVer = peekw(addr)

		local fields = assert.index(fieldsForVersion, saveVer, "can't load that version")
		for _,field in ipairs(fields) do
			trace(field.name)
		end
	end

	Client.save = |:|do
		if self.battle then
			-- or how about dialog popup? or assertion, this shouldnt happen
			trace("you can't save mid-battle")
			return
		end

		local addr = persistBlobAddr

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
			assert.eq(structs:remove().name, name)
			if havereportedstructs[uniquename] then return end
			havereportedstructs[uniquename] = true

			local tabs = gettab()
			trace(tabs..tab..'},')
			trace(tabs..'},')
		end
		local reportfield = |name, size| do
			if not name then return end
			local uniquename = structs:mapi(|struct| struct.name):append{name}:concat'.'
			if havereportedstructs[uniquename] then return end
			havereportedstructs[uniquename] = true
			local tabs = gettab()
			trace(tabs..'{'..table{
				'name="'..tostring(name)..'"',
				'ofs='..getofs(),
				'size='..size,
			}:concat', '
			..'},')
		end

		local pushbyte = |x, name| do
			reportfield(name, 1)
			poke(addr, x)
			addr += 1
		end
		local pushword = |x, name| do
			reportfield(name, 2)
			pokew(addr, x)
			addr += 2
		end
		local pushlong = |x, name| do
			reportfield(name, 4)
			pokel(addr, x)
			addr += 4
		end
		local pushstring = |s, len, name| do
			reportfield(name, len)
			-- TODO strcpy(addr, str) for copying from string to mem
			for j=0,len-1 do
				poke(addr, s:byte(j+1) or 0)
				addr += 1
			end
		end
		local pushitem = |item, name| do
			local i = (table.find(items, item) or 0) - 1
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
			reportstructbegin('ent', Client.maxTeamSize)
			local ent = allEnts[i]
			if not ent then
				pushstring('', 67)
			else
				-- name
				pushstring(ent.name, BattleEnt.maxNameLen, 'name')
				pushbyte((BattleEnt.genders:find(ent.gender) or 0) - 1, 'gender')
				pushbyte(ent.level, 'level')
				pushword(ent.hp, 'hp')
				pushword(ent.hpMax, 'hpMap')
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
				-- does table.find work for non-integer keys?
				local jobIndex = table.find(jobs, self.job)
				pushword(jobIndex, 'job')
				-- skills
				for _,field in ipairs(BattleEnt.skillFields) do
					local j = (table.find(skills, ent[field]) or 0) - 1
					-- max skills 64k
					pushword(j, field)
				end
				-- TODO job skills learn stuff, which ones youve learned so far
			end
			reportstructend'ent'
		end

		-- then save armies - which units, in what order
		for i=1,Client.maxTeamSize do
			reportstructbegin('army', Client.maxTeamSize)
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
					local index = (allEnts:find(ent) or 0) - 1
					pushbyte(index, 'ent')
					reportstructend('ents')
				end
				-- leader index in army
				local index = (army.ents:find(army.leader) or 0) - 1
				pushbyte(index, 'leader')
			end
			reportstructend'army'
		end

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
