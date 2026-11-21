-- not sure how to do save load so here this is
return |Client|do

local vec3 = require 'vec.vec3'
local getItem = require 'dbgen'.getItem
local range = require 'ext.range'
local items = require 'items'
local jobs = require 'jobs'
local skills = require 'skills'
local anims = require 'anims'
local BattleEnt = require 'entity.battle'
local Army = require 'army'
local defs = require 'defs'

-- gameState variables, maybe put them in gameState?
local battleFlagSize = 37
local treasureFlagSize = 64
local eventFlagSize = 224

-- TODO make this 576>>3 and add 8 more bytes into the save files maybe
-- but the vanilla game only ever saves the first 512 of them so :shrug:
local formationFlagSize = 512>>3	-- gau only saves 256 but meh let's save them all

-- here's another one that maybe I could grow
local gauLeapFlagSize = 256>>3

local eventVarsSize = 8
local numTimers = 4
-- TODO battleFormationFlagSize = 64

-- save the number here separately so i have to manually update this,
-- so that adding new jobs doesn't automatically corrupt save files
local numJobsSaved = 29
if numJobsSaved < #jobs then
	print('!!! WARNING !!! only saving '..numJobsSaved..' out of '..#jobs..' jobs')
end

-- same as jobs, hardcode the # here so i don't accidentally bump it and corrupt the files
local numSkillsSaved = 580
local numSkillUnlockBytes = math.ceil(numSkillsSaved/8)
if numSkillsSaved < #skills then
	print('!!! WARNING !!! only saving '..numSkillsSaved..' out of '..#skills..' skills')
end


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

	assert.ge(persistBlobSize, 2, "Where's the save file version info? Save files disabled.")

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
    {name="name", ofs=0, size=16, type="string"},
    {name="posx", ofs=16, size=4, type="float"},
    {name="posy", ofs=20, size=4, type="float"},
    {name="posz", ofs=24, size=4, type="float"},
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
  },
  size=16,
},
{name="leadArmy", ofs=3362, size=1},
{name="gold", ofs=3363, size=4},
{
  name="backpack",
  ofs=3367,
  count=256,
  fields={
    {name="item", ofs=0, size=2},
    {name="count", ofs=2, size=2},
  },
  size=4,
},
{
  name="gameState",
  ofs=4391,
  count=1,
  fields={
    {name="stage", ofs=0, size=2},
    {name="parentMapIndex", ofs=2, size=2},
    {name="parentMapPosX", ofs=4, size=1},
    {name="parentMapPosY", ofs=5, size=1},
    {
      name="battleFlagBytes",
      ofs=6,
      count=37,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
    {
      name="treasureFlagBytes",
      ofs=43,
      count=64,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
    {
      name="eventFlagBytes",
      ofs=107,
      count=224,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
    {
      name="formationFlagBytes",
      ofs=331,
      count=64,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
    {
      name="eventVars",
      ofs=395,
      count=8,
      fields={
        {name="i", ofs=0, size=2},
      },
      size=2,
    },
    {
      name="timer",
      ofs=411,
      count=4,
      fields={
        {name="duration", ofs=0, size=2},
        {name="cblo", ofs=2, size=2},
        {name="cbHiAndFlags", ofs=4, size=1},
      },
      size=5,
    },
    {
      name="gauLeapFlagBytes",
      ofs=431,
      count=32,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
  },
  size=463,
},
{
  name="entJobInfo",
  ofs=4854,
  count=32,
  fields={
    {
      name="jobInfo",
      ofs=0,
      count=29,
      fields={
        {name="jp", ofs=0, size=2},
        {name="jpTotal", ofs=2, size=2},
      },
      size=4,
    },
  },
  size=116,
},
{
  name="skillsUnlocked",
  ofs=8566,
  count=32,
  fields={
    {
      name="bytes",
      ofs=0,
      count=73,
      fields={
        {name="i", ofs=0, size=1},
      },
      size=1,
    },
  },
  size=73,
},
{name="done", ofs=10902, size=0},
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
				elseif field.type == 'string' then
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
					print('!!! WARNING idk how to handle', field.name)
				end
--print('reading', addr + field.ofs - persistBlobAddr, fieldstack:concat'.'..'.'..field.name, o[field.name])
			end
			return o
		end

		-- TODO offset for save file #
		local addr = persistBlobAddr
		local saveVer = peekw(addr)
		local fields = assert.index(
			fieldsForVersion,
			saveVer & 0x7fff,
			"can't load that version"
		)
--print(tstamp(), 'readfields() begin')
		local o = readfields(fields, addr)
--print(tstamp(), 'readfields() end')

		defs.mixingIn3DStages = 0 ~= 0x8000 & o.version
		require 'stages'.buildStageArgs()

		-- truncate before debug-serialization
		-- don't remove so we dont screw up indexing for armies
		for i,srcent in ipairs(o.ents) do
			if srcent.hpMax == 0 then o.ents[i] = false end
		end
		for _,army in ipairs(o.armies) do
			for i,e in ipairs(army.ents) do
				if e.ent == 0xff then army.ents[i] = false end
			end
		end

--print(getfenv(0).require'ext.tolua'(o))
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
		-- also set later, immediately in scene.startClient, but I'm getting a eventEnv.run() error that it's not set ... hmm ...
		gameState.client = self
		local eventEnv = require 'ff6.event-env'

		-- these are zero-based. in fact, they are empty by default.
		for i=0,battleFlagSize-1 do
			local x = o.gameState[1].battleFlagBytes[i+1].i
			if x ~= 0 then gameState.battleFlagBytes[i] = x end
		end
		for i=0,treasureFlagSize-1 do
			local x = o.gameState[1].treasureFlagBytes[i+1].i
			if x ~= 0 then gameState.treasureFlagBytes[i] = x end
		end
		for i=0,eventFlagSize-1 do
			local x = o.gameState[1].eventFlagBytes[i+1].i
			if x ~= 0 then gameState.eventFlagBytes[i] = x end
		end
		for i=0,formationFlagSize-1 do
			local x = o.gameState[1].formationFlagBytes[i+1].i
			if x ~= 0 then gameState.formationFlagBytes[i] = x end
		end
		for i=0,eventVarsSize-1 do
			eventEnv.eventVars[i] = o.gameState[1].eventVars[i+1].i
		end
		for i=0,gauLeapFlagSize-1 do
			local x = o.gameState[1].gauLeapFlagBytes[i+1].i
			if x ~= 0 then gameState.gauLeapFlagBytes[i] = x end
		end
		-- TODO load timers

		self.ents = table()

		local entForIndex = {}
		for entIndex,srcent in ipairs(o.ents) do
--print('building ent'..(entIndex-1)..' from '..getfenv(0).require'ext.tolua'(srcent))
			-- whats an indicator of the ent field existence?
			if srcent and srcent.hpMax and srcent.hpMax > 0 then
				srcent.client = self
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

				-- convert from o.entJobInfo[entIndex].jobInfo[jobIndex].i
				-- ... to o.ents[entIndex].jobInfo[job.name].jp
				srcent.jobInfo = table.mapi(jobs, |job,jobIndex|do
					local src = o.entJobInfo[entIndex].jobInfo?[jobIndex] or {}
					local avail = 0 ~= (src.jpTotal or 0) & 0x8000
					if not avail then return end
					local dst = {}
					dst.unlocked = 0 ~= (src.jp or 0) & 0x8000
					dst.jp = (src.jp or 0) & 0x7fff
					dst.jpTotal = (src.jpTotal or src.jp or 0) & 0x7fff
					return dst, job.name
				end):setmetatable(nil)

				-- convert from o.skillsUnlocked[entIndex].bytes[byte].i
				-- ... to o.ents[entIndex].skillsUnlocked[skill.name]
				srcent.skillsUnlocked = {}
				for by=0,numSkillUnlockBytes-1 do
					for bi=0,7 do
						local skillIndex = 1 + (bi | (by << 3))
						local skill = skills[skillIndex]
						if skill then
							if 0 ~= (1 << bi) & (o.skillsUnlocked[entIndex]?.bytes?[1+by]?.i or 0) then
								srcent.skillsUnlocked[skillIndex] = true
							end
						end
					end
				end

				srcent.standPos = vec3(srcent.posx, srcent.posy, srcent.posz)
				srcent.onAct = BattleEnt.recruitableOnAct

				local dstent = BattleEnt(srcent)
				entForIndex[entIndex-1] = dstent

				-- set after BattleEnt is constructed:
				eventEnv.setEntEffectFlagsInt(dstent, srcent.effects)
				dstent.anim = anims[1+spriteIndex] or dstent.anim

				dstent.palette = srcent.palette
				dstent.paletteOffset = srcent.paletteOffset
				dstent.walkSpeed = srcent.walkSpeed
			end
		end

		local armiesForIndex = {}
		for i,srcarmy in ipairs(o.armies) do
			local entsForThisArmy = table()
			local leader
			for j,srcent in ipairs(srcarmy.ents) do
				if srcent and srcent.ent then
					local e = entForIndex[srcent.ent]
--print('setting army '..i..' ent '..j..' to entForIndex '..srcent.ent, e)
					entsForThisArmy:insert(e or false)
					leader = leader or e
				else
					entsForThisArmy:insert(false)
				end
			end
			-- make army
			local army = Army{
				client = self,
				affiliation = 'good',
				ents = leader and entsForThisArmy or {},	-- if none were found then just use empty, ditch padding (for sake of non vanilla game)
			}
assert.eq(self.armies[i], army)
			armiesForIndex[i-1] = army
		end
		self.army = armiesForIndex[o.leadArmy]
		if not self.army then
			print("!!! DANGER !!! couldn't find the lead army in the army list")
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

		-- this is saved from client.stage
		self.stage = o.gameState[1].stage > 0 and loadStage(o.gameState[1].stage, self) or nil

		gameState.parentMapIndex =
			o.gameState[1].parentMapIndex
			and o.gameState[1].parentMapIndex > 0
			and o.gameState[1].parentMapIndex
			or 0	-- default from ff6/event/start.lua's setParentMap
		gameState.parentMapPos:set(
			o.gameState[1].parentMapPosX or 84,	-- default from ff6/event/start.lua's setParentMap
			o.gameState[1].parentMapPosY or 33	-- default from ff6/event/start.lua's setParentMap
		)

		for i=0,numTimers-1 do
			local srcTimer = o.gameState[1].timer[i+1]
			if srcTimer then
				local cb = srcTimer.cblo | ((0xf & srcTimer.cbHiAndFlags) << 16)
				if cb and cb ~= 0 then
					local startTime = time()
					eventEnv.timers[i+1] = {
						cb = cb,
						showInMenu = 0 ~= srcTimer.cbHiAndFlags & 0x10,
						endsBattle = 0 ~= srcTimer.cbHiAndFlags & 0x20,
						showInMap = 0 ~= srcTimer.cbHiAndFlags & 0x40,
						pauseInMenu = 0 ~= srcTimer.cbHiAndFlags & 0x80,
						startTime = startTime,
						endTime = startTime + srcTimer.duration / 60,
					}
				end
			end
		end

		self:refreshStage(self.stage)
		--]]
	end

	Client.save = |:|do
		if self.battle then
			-- or how about dialog popup? or assertion, this shouldnt happen
			print("!!! WARNING !!! tried to save mid-battle")
		end
		-- make sure there's no threads, as we aren't going to bother saving them
		if #require'util'.threads.threads > 0 then
			print("!!! WARNING !!! tried to save with #util.threads ==", #require'util'.threads.threads)
		end

		-- don't hard limit drawThreads, cuz they shouldnt modify game state
		-- and the save flash is a drawThread
		if #self.drawThreads.threads > 0 then
			print("!!! WARNING !!! #client.drawThreads ==", #self.drawThreads.threads)
		end

		-- if the map had a start script then we also probably don't want to save it ...
		local clientStageIndex = self.stage.index
		local clientStageArgs = require 'stages'.stageArgs[clientStageIndex]
		if clientStageArgs.useStartEvent then
			print('!!! WARNING !!! map had a start-script.')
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
			print(tabs..'{')
			tabs ..= tab
			print(tabs..'name="'..name..'",')
			print(tabs..'ofs='..structofs..',')
			print(tabs..'count='..count..',')
			print(tabs..'fields={')
		end
		local reportstructend = |name| do
			local uniquename = structs:mapi(|struct| struct.name):concat'.'
			local laststruct = structs:remove()
			assert.eq(laststruct.name, name)
			if havereportedstructs[uniquename] then return end
			havereportedstructs[uniquename] = true

			local tabs = gettab()
			print(tabs..tab..'},')
			print(tabs..tab..'size='..(addr - laststruct.addr)..',')
			print(tabs..'},')
		end
		local reportfield = |name, size, fieldType| do
			if not name then return end
			local uniquename = structs:mapi(|struct| struct.name):append{name}:concat'.'
			if havereportedstructs[uniquename] then return end
			havereportedstructs[uniquename] = true
			local tabs = gettab()
			print(tabs..'{'..table{
				'name="'..tostring(name)..'"',
				'ofs='..getofs(),
				'size='..size,
				fieldType and 'type="'..fieldType..'"'
				or nil
			}:concat', '
			..'},')
		end
--]===]


		local pushbyte = |x, name| do
-- extra debugging, to validate what is being written
--print('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 1)
			poke(addr, tonumber(x) or 0)
--print('verifying', ('0x%02x'):format(peek(addr)))
			addr += 1
		end
		local pushword = |x, name| do
-- extra debugging, to validate what is being written
--print('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 2)
			pokew(addr, tonumber(x) or 0)
--print('verifying', ('0x%04x'):format(peekw(addr)))
			addr += 2
		end
		local pushlong = |x, name| do
-- extra debugging, to validate what is being written
--print('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 4)
			pokel(addr, tonumber(x) or 0)
--print('verifying', ('0x%08x'):format(peekl(addr)))
			addr += 4
		end
		local pushfloat = |x, name| do
-- extra debugging, to validate what is being written
--print('writing', addr-persistBlobAddr, name, x)
			reportfield(name, 4, 'float')
			pokef(addr, tonumber(x) or 0)
--print('verifying', ('0x%08x'):format(peekf(addr)))
			addr += 4
		end
		local pushstring = |s, len, name| do
-- extra debugging, to validate what is being written
--print('writing', addr-persistBlobAddr, name, s)
			reportfield(name, len, 'string')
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
--print('writing', addr-persistBlobAddr, name, i, item?.name)
			pushword(i, name)
		end
		local pushskill = |skill, name|do
			local i = (table.findi(skills, skill) or 0) - 1
			-- max skills 64k
			pushword(i, name)
		end

		local gameState = require 'ff6.gamestate'	-- hmm ... this and multiplayer?
		local eventEnv = require 'ff6.event-env'

		pushword(
			currentSaveVer | (defs.mixingIn3DStages and 0x8000 or 0),
			'version'
		)

		-- then save units
		local allEnts = self.ents
		if #allEnts > Client.maxTeamSize then
print('!!! how did you get so many units in your team? !!! only saving '..Client.maxTeamSize..' of your '..#allEnts..' ents')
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
				pushskill(ent[field], field)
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

		reportstructbegin('gameState', 1)

		-- this is saved from client.stage, but loaded into both client.stage
		local stage = self.stage
		pushword(stage and stage!.index or 0, 'stage')

		pushword(gameState.parentMapIndex and gameState.parentMapIndex or -1, 'parentMapIndex')
		pushbyte(gameState.parentMapPos.x, 'parentMapPosX')
		pushbyte(gameState.parentMapPos.y, 'parentMapPosY')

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
		for i=0,eventFlagSize-1 do
			reportstructbegin('eventFlagBytes', eventFlagSize)
			pushbyte(gameState.eventFlagBytes[i] or 0, 'i')
			reportstructend'eventFlagBytes'
		end
		for i=0,formationFlagSize-1 do
			reportstructbegin('formationFlagBytes', formationFlagSize)
			pushbyte(gameState.formationFlagBytes[i] or 0, 'i')
			reportstructend'formationFlagBytes'
		end
		for i=0,eventVarsSize-1 do
			reportstructbegin('eventVars', eventVarsSize)
			pushword(eventEnv.eventVars[i] or 0, 'i')
			reportstructend'eventVars'
		end

		-- timers
		for i=0,numTimers-1 do
			local timer = eventEnv.timers[i+1]
			local cb = timer.cb or 0
			reportstructbegin('timer', numTimers)
			local duration = timer.endTime and (timer.endTime - time()) * 60 or 0
			pushword(duration, 'duration')
			pushword(cb & 0xffff, 'cblo')
			pushbyte(
				((cb >> 16) & 0xf)
				| (timer.showInMenu and 0x10 or 0)
				| (timer.endsBattle and 0x20 or 0)
				| (timer.showInMap and 0x40 or 0)
				| (timer.pauseInMenu and 0x80 or 0),
				'cbHiAndFlags'
			)
			reportstructend'timer'
		end

		for i=0,gauLeapFlagSize-1 do
			reportstructbegin('gauLeapFlagBytes', gauLeapFlagSize)
			pushbyte(gameState.gauLeapFlagBytes[i] or 0, 'i')
			reportstructend'gauLeapFlagBytes'
		end

		reportstructend'gameState'

		-- now save everyone's unlocked jobs and jp
		for i=1,Client.maxTeamSize do
			reportstructbegin('entJobInfo', Client.maxTeamSize)
			local ent = self.ents[i]
			for j=1,numJobsSaved do
				reportstructbegin('jobInfo', numJobsSaved)
				local job = jobs[j]
				local jp = 0
				local jpTotal = 0
				if ent and job then
					local jobInfo = ent.jobInfo[job.name]
					if jobInfo then
						jp = math.floor(math.max(0, jobInfo.jp or 0))	-- no negative jp so far (i'm gonna use high bit for unlocked or not)
						if jobInfo.unlocked then
							-- what's our jp max? 8 bits? 16 bits? 24 bits? 32 bits?
							jp |= 0x8000
						end
						-- high bit of total means job is available to be unlocked (i.e. jobInfo[job.name] is not nil)
						jpTotal = jobInfo.jpTotal | 0x8000
					end
				end
				pushword(jp, 'jp')
				pushword(jpTotal, 'jpTotal')
				reportstructend'jobInfo'
			end
			reportstructend'entJobInfo'
		end

		-- and save everyone's unlocked skills
		for entIndex=1,Client.maxTeamSize do
			reportstructbegin('skillsUnlocked', Client.maxTeamSize)
			local ent = self.ents[entIndex]
			local skillsUnlockedBytes = range(numSkillUnlockBytes):mapi(|| 0)
			if ent then
				for skillIndex in pairs(ent.skillsUnlocked) do
					local by = (skillIndex - 1) >> 3
					local bi = (skillIndex - 1) & 7
					skillsUnlockedBytes[1+by] |= 1 << bi
				end
			end
			for by=0,numSkillUnlockBytes-1 do
				reportstructbegin('bytes', numSkillUnlockBytes)
				pushbyte(skillsUnlockedBytes![1+by], 'i')
				reportstructend'bytes'
			end
			reportstructend'skillsUnlocked'
		end
		reportfield('done', 0)
	end
end, |err| do
	print(err..'\n'..traceback())
end)

end
