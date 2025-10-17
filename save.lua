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
			version = 0,
			-- ent struct, size 67, count 32 == maxTeamSize
			ent_name = 2,
			ent_gender = 18,
			ent_level = 19,
			ent_hp = 20,
			ent_hpMap = 22,
			ent_mp = 24,
			ent_mpMax = 26,
			ent_exp = 28,
			ent_speed = 32,
			ent_move = 33,
			ent_jump = 34,
			ent_hitChance = 35,
			ent_vigor = 36,
			ent_speed = 37,
			ent_stamina = 38,
			ent_physPower = 39,
			ent_magicPower = 40,
			ent_physDefense = 41,
			ent_magicDefense = 42,
			ent_physEvade = 43,
			ent_magicEvade = 44,
			ent_equipLHand = 45,
			ent_equipRHand = 47,
			ent_equipHead = 49,
			ent_equipBody = 51,
			ent_equipRelic1 = 53,
			ent_equipRelic2 = 55,
			ent_equipEsper = 57,
			ent_job = 59,
			ent_skillCommand = 61,
			ent_skillPassive1 = 63,
			ent_skillPassive2 = 65,
			ent_skillPassive3 = 67,
			-- army struct, size 5, count 32 == maxTeamSize
				-- army ent struct size 1 count 4 == maxArmySize
			army_ent = 2146,
			army_leader = 2150,
			gold = 2306,
			-- backpack struct size 4, count == 256 just because
			backpack_item = 2310,
			backpack_count = 2312,
			done = 3334,
		}
	}

	Client.load = |:|do
		local addr = persistBlobAddr
		local saveVer = peekw(addr)
		assert.eq(saveVer, 1, "incompatible save file version")
		-- TODO mapping per field from dif save file versions / version-ranges
		addr += 2

	end

	Client.save = |:|do
		if self.battle then
			-- or how about dialog popup? or assertion, this shouldnt happen
			trace("you can't save mid-battle")
			return
		end

		local addr = persistBlobAddr

		local reportfield = |name| do
			if name then
				trace('\t'..tostring(name)..' = '..(addr - persistBlobAddr)..',')
			end
		end

		local pushbyte = |x, name| do
			reportfield(name)
			poke(addr, x)
			addr += 1
		end
		local pushword = |x, name| do
			reportfield(name)
			pokew(addr, x)
			addr += 2
		end
		local pushlong = |x, name| do
			reportfield(name)
			pokel(addr, x)
			addr += 4
		end
		local pushstring = |s, len, name| do
			reportfield(name)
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
			local ent = allEnts[i]
			if not ent then
				pushstring('', 67)
			else
				-- name
				pushstring(ent.name, BattleEnt.maxNameLen, i==1 and 'ent_name' or nil)
				pushbyte((BattleEnt.genders:find(ent.gender) or 0) - 1, i==1 and 'ent_gender' or nil)
				pushbyte(ent.level, i==1 and 'ent_level' or nil)
				pushword(ent.hp, i==1 and 'ent_hp' or nil)
				pushword(ent.hpMax, i==1 and 'ent_hpMap' or nil)
				pushword(ent.mp, i==1 and 'ent_mp' or nil)
				pushword(ent.mpMax, i==1 and 'ent_mpMax' or nil)
				pushlong(ent.exp, i==1 and 'ent_exp' or nil)
				-- current attributes or nah?
				pushbyte(ent.speed, i==1 and 'ent_speed' or nil)
				pushbyte(ent.move, i==1 and 'ent_move' or nil)
				pushbyte(ent.jump, i==1 and 'ent_jump' or nil)
				pushbyte(ent.hitChance, i==1 and 'ent_hitChance' or nil)
				pushbyte(ent.vigor, i==1 and 'ent_vigor' or nil)
				pushbyte(ent.speed, i==1 and 'ent_speed' or nil)
				pushbyte(ent.stamina, i==1 and 'ent_stamina' or nil)
				pushbyte(ent.physPower, i==1 and 'ent_physPower' or nil)
				pushbyte(ent.magicPower, i==1 and 'ent_magicPower' or nil)
				pushbyte(ent.physDefense, i==1 and 'ent_physDefense' or nil)
				pushbyte(ent.magicDefense, i==1 and 'ent_magicDefense' or nil)
				pushbyte(ent.physEvade, i==1 and 'ent_physEvade' or nil)
				pushbyte(ent.magicEvade, i==1 and 'ent_magicEvade' or nil)
				-- equip
				for j,field in ipairs(BattleEnt.equipFields) do
					pushitem(ent[field], i==1 and 'ent_'..field)
				end
				-- job
				-- max jobs? 64k?
				-- does table.find work for non-integer keys?
				local jobIndex = table.find(jobs, self.job)
				pushword(jobIndex, i==1 and 'ent_job' or nil)
				-- skills
				for _,field in ipairs(BattleEnt.skillFields) do
					local j = (table.find(skills, ent[field]) or 0) - 1
					-- max skills 64k
					pushword(j, i==1 and 'ent_'..field or nil)
				end
				-- TODO job skills learn stuff, which ones youve learned so far
			end
		end

		-- then save armies - which units, in what order
		for i=1,Client.maxTeamSize do
			local army = self.armies[i]
			if not army then
				for j=1,Client.maxArmySize do
					pushbyte(-1, i==1 and 'army_ent' or nil)
				end
				pushbyte(-1, i==1 and 'army_leader' or nil)
			else
				-- army unit indexes in player ent list
				for j=1,Client.maxArmySize do
					local ent = army.ents[j]
					local index = (allEnts:find(ent) or 0) - 1
					pushbyte(index, i==1 and 'army_ent' or nil)
				end
				-- leader index in army
				local index = (army.ents:find(army.leader) or 0) - 1
				pushbyte(index, i==1 and 'army_leader' or nil)
			end
		end

		local player = self.player
		pushlong(player.gold, 'gold')
		-- ok no hate but ... max # unique items ....
		for i=1,256 do
			local entry = player.backpack[i]
			if entry then
				pushitem(entry.item, i == 1 and 'backpack_item' or nil)
				pushword(entry.count, i == 1 and 'backpack_count' or nil)
			else
				pushword(0, i == 1 and 'backpack_item' or nil)	-- push a 0 of the type of item
				pushword(0, i == 1 and 'backpack_count' or nil)	-- and 0 for count
			end
		end
		reportfield'done'	
		-- then save items ...
		-- TODO move items from army to ... new Player class
		-- make Player have client or be AI flagged
	end
end, |err| do
	trace(err..'\n'..traceback())
end)
