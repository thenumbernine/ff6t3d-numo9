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
    {name="effects", ofs=70, size=2},
    {name="solidHiddenFlags", ofs=72, size=1},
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
    {name="battleFlagByte0", ofs=0, size=1},
    {name="battleFlagByte1", ofs=1, size=1},
    {name="battleFlagByte2", ofs=2, size=1},
    {name="battleFlagByte3", ofs=3, size=1},
    {name="battleFlagByte4", ofs=4, size=1},
    {name="battleFlagByte5", ofs=5, size=1},
    {name="battleFlagByte6", ofs=6, size=1},
    {name="battleFlagByte7", ofs=7, size=1},
    {name="battleFlagByte8", ofs=8, size=1},
    {name="battleFlagByte9", ofs=9, size=1},
    {name="battleFlagByte10", ofs=10, size=1},
    {name="battleFlagByte11", ofs=11, size=1},
    {name="battleFlagByte12", ofs=12, size=1},
    {name="battleFlagByte13", ofs=13, size=1},
    {name="battleFlagByte14", ofs=14, size=1},
    {name="battleFlagByte15", ofs=15, size=1},
    {name="battleFlagByte16", ofs=16, size=1},
    {name="battleFlagByte17", ofs=17, size=1},
    {name="battleFlagByte18", ofs=18, size=1},
    {name="battleFlagByte19", ofs=19, size=1},
    {name="battleFlagByte20", ofs=20, size=1},
    {name="battleFlagByte21", ofs=21, size=1},
    {name="battleFlagByte22", ofs=22, size=1},
    {name="battleFlagByte23", ofs=23, size=1},
    {name="battleFlagByte24", ofs=24, size=1},
    {name="battleFlagByte25", ofs=25, size=1},
    {name="battleFlagByte26", ofs=26, size=1},
    {name="battleFlagByte27", ofs=27, size=1},
    {name="battleFlagByte28", ofs=28, size=1},
    {name="battleFlagByte29", ofs=29, size=1},
    {name="battleFlagByte30", ofs=30, size=1},
    {name="battleFlagByte31", ofs=31, size=1},
    {name="battleFlagByte32", ofs=32, size=1},
    {name="battleFlagByte33", ofs=33, size=1},
    {name="battleFlagByte34", ofs=34, size=1},
    {name="battleFlagByte35", ofs=35, size=1},
    {name="battleFlagByte36", ofs=36, size=1},
    {name="treasureFlagByte0", ofs=37, size=1},
    {name="treasureFlagByte1", ofs=38, size=1},
    {name="treasureFlagByte2", ofs=39, size=1},
    {name="treasureFlagByte3", ofs=40, size=1},
    {name="treasureFlagByte4", ofs=41, size=1},
    {name="treasureFlagByte5", ofs=42, size=1},
    {name="treasureFlagByte6", ofs=43, size=1},
    {name="treasureFlagByte7", ofs=44, size=1},
    {name="treasureFlagByte8", ofs=45, size=1},
    {name="treasureFlagByte9", ofs=46, size=1},
    {name="treasureFlagByte10", ofs=47, size=1},
    {name="treasureFlagByte11", ofs=48, size=1},
    {name="treasureFlagByte12", ofs=49, size=1},
    {name="treasureFlagByte13", ofs=50, size=1},
    {name="treasureFlagByte14", ofs=51, size=1},
    {name="treasureFlagByte15", ofs=52, size=1},
    {name="treasureFlagByte16", ofs=53, size=1},
    {name="treasureFlagByte17", ofs=54, size=1},
    {name="treasureFlagByte18", ofs=55, size=1},
    {name="treasureFlagByte19", ofs=56, size=1},
    {name="treasureFlagByte20", ofs=57, size=1},
    {name="treasureFlagByte21", ofs=58, size=1},
    {name="treasureFlagByte22", ofs=59, size=1},
    {name="treasureFlagByte23", ofs=60, size=1},
    {name="treasureFlagByte24", ofs=61, size=1},
    {name="treasureFlagByte25", ofs=62, size=1},
    {name="treasureFlagByte26", ofs=63, size=1},
    {name="treasureFlagByte27", ofs=64, size=1},
    {name="treasureFlagByte28", ofs=65, size=1},
    {name="treasureFlagByte29", ofs=66, size=1},
    {name="treasureFlagByte30", ofs=67, size=1},
    {name="treasureFlagByte31", ofs=68, size=1},
    {name="treasureFlagByte32", ofs=69, size=1},
    {name="treasureFlagByte33", ofs=70, size=1},
    {name="treasureFlagByte34", ofs=71, size=1},
    {name="treasureFlagByte35", ofs=72, size=1},
    {name="treasureFlagByte36", ofs=73, size=1},
    {name="treasureFlagByte37", ofs=74, size=1},
    {name="treasureFlagByte38", ofs=75, size=1},
    {name="treasureFlagByte39", ofs=76, size=1},
    {name="treasureFlagByte40", ofs=77, size=1},
    {name="treasureFlagByte41", ofs=78, size=1},
    {name="treasureFlagByte42", ofs=79, size=1},
    {name="treasureFlagByte43", ofs=80, size=1},
    {name="treasureFlagByte44", ofs=81, size=1},
    {name="treasureFlagByte45", ofs=82, size=1},
    {name="treasureFlagByte46", ofs=83, size=1},
    {name="treasureFlagByte47", ofs=84, size=1},
    {name="treasureFlagByte48", ofs=85, size=1},
    {name="treasureFlagByte49", ofs=86, size=1},
    {name="treasureFlagByte50", ofs=87, size=1},
    {name="treasureFlagByte51", ofs=88, size=1},
    {name="treasureFlagByte52", ofs=89, size=1},
    {name="treasureFlagByte53", ofs=90, size=1},
    {name="treasureFlagByte54", ofs=91, size=1},
    {name="treasureFlagByte55", ofs=92, size=1},
    {name="treasureFlagByte56", ofs=93, size=1},
    {name="treasureFlagByte57", ofs=94, size=1},
    {name="treasureFlagByte58", ofs=95, size=1},
    {name="treasureFlagByte59", ofs=96, size=1},
    {name="treasureFlagByte60", ofs=97, size=1},
    {name="treasureFlagByte61", ofs=98, size=1},
    {name="treasureFlagByte62", ofs=99, size=1},
    {name="treasureFlagByte63", ofs=100, size=1},
    {name="mapFlagByte0", ofs=101, size=1},
    {name="mapFlagByte1", ofs=102, size=1},
    {name="mapFlagByte2", ofs=103, size=1},
    {name="mapFlagByte3", ofs=104, size=1},
    {name="mapFlagByte4", ofs=105, size=1},
    {name="mapFlagByte5", ofs=106, size=1},
    {name="mapFlagByte6", ofs=107, size=1},
    {name="mapFlagByte7", ofs=108, size=1},
    {name="mapFlagByte8", ofs=109, size=1},
    {name="mapFlagByte9", ofs=110, size=1},
    {name="mapFlagByte10", ofs=111, size=1},
    {name="mapFlagByte11", ofs=112, size=1},
    {name="mapFlagByte12", ofs=113, size=1},
    {name="mapFlagByte13", ofs=114, size=1},
    {name="mapFlagByte14", ofs=115, size=1},
    {name="mapFlagByte15", ofs=116, size=1},
    {name="mapFlagByte16", ofs=117, size=1},
    {name="mapFlagByte17", ofs=118, size=1},
    {name="mapFlagByte18", ofs=119, size=1},
    {name="mapFlagByte19", ofs=120, size=1},
    {name="mapFlagByte20", ofs=121, size=1},
    {name="mapFlagByte21", ofs=122, size=1},
    {name="mapFlagByte22", ofs=123, size=1},
    {name="mapFlagByte23", ofs=124, size=1},
    {name="mapFlagByte24", ofs=125, size=1},
    {name="mapFlagByte25", ofs=126, size=1},
    {name="mapFlagByte26", ofs=127, size=1},
    {name="mapFlagByte27", ofs=128, size=1},
    {name="mapFlagByte28", ofs=129, size=1},
    {name="mapFlagByte29", ofs=130, size=1},
    {name="mapFlagByte30", ofs=131, size=1},
    {name="mapFlagByte31", ofs=132, size=1},
    {name="mapFlagByte32", ofs=133, size=1},
    {name="mapFlagByte33", ofs=134, size=1},
    {name="mapFlagByte34", ofs=135, size=1},
    {name="mapFlagByte35", ofs=136, size=1},
    {name="mapFlagByte36", ofs=137, size=1},
    {name="mapFlagByte37", ofs=138, size=1},
    {name="mapFlagByte38", ofs=139, size=1},
    {name="mapFlagByte39", ofs=140, size=1},
    {name="mapFlagByte40", ofs=141, size=1},
    {name="mapFlagByte41", ofs=142, size=1},
    {name="mapFlagByte42", ofs=143, size=1},
    {name="mapFlagByte43", ofs=144, size=1},
    {name="mapFlagByte44", ofs=145, size=1},
    {name="mapFlagByte45", ofs=146, size=1},
    {name="mapFlagByte46", ofs=147, size=1},
    {name="mapFlagByte47", ofs=148, size=1},
    {name="mapFlagByte48", ofs=149, size=1},
    {name="mapFlagByte49", ofs=150, size=1},
    {name="mapFlagByte50", ofs=151, size=1},
    {name="mapFlagByte51", ofs=152, size=1},
    {name="mapFlagByte52", ofs=153, size=1},
    {name="mapFlagByte53", ofs=154, size=1},
    {name="mapFlagByte54", ofs=155, size=1},
    {name="mapFlagByte55", ofs=156, size=1},
    {name="mapFlagByte56", ofs=157, size=1},
    {name="mapFlagByte57", ofs=158, size=1},
    {name="mapFlagByte58", ofs=159, size=1},
    {name="mapFlagByte59", ofs=160, size=1},
    {name="mapFlagByte60", ofs=161, size=1},
    {name="mapFlagByte61", ofs=162, size=1},
    {name="mapFlagByte62", ofs=163, size=1},
    {name="mapFlagByte63", ofs=164, size=1},
    {name="mapFlagByte64", ofs=165, size=1},
    {name="mapFlagByte65", ofs=166, size=1},
    {name="mapFlagByte66", ofs=167, size=1},
    {name="mapFlagByte67", ofs=168, size=1},
    {name="mapFlagByte68", ofs=169, size=1},
    {name="mapFlagByte69", ofs=170, size=1},
    {name="mapFlagByte70", ofs=171, size=1},
    {name="mapFlagByte71", ofs=172, size=1},
    {name="mapFlagByte72", ofs=173, size=1},
    {name="mapFlagByte73", ofs=174, size=1},
    {name="mapFlagByte74", ofs=175, size=1},
    {name="mapFlagByte75", ofs=176, size=1},
    {name="mapFlagByte76", ofs=177, size=1},
    {name="mapFlagByte77", ofs=178, size=1},
    {name="mapFlagByte78", ofs=179, size=1},
    {name="mapFlagByte79", ofs=180, size=1},
    {name="mapFlagByte80", ofs=181, size=1},
    {name="mapFlagByte81", ofs=182, size=1},
    {name="mapFlagByte82", ofs=183, size=1},
    {name="mapFlagByte83", ofs=184, size=1},
    {name="mapFlagByte84", ofs=185, size=1},
    {name="mapFlagByte85", ofs=186, size=1},
    {name="mapFlagByte86", ofs=187, size=1},
    {name="mapFlagByte87", ofs=188, size=1},
    {name="mapFlagByte88", ofs=189, size=1},
    {name="mapFlagByte89", ofs=190, size=1},
    {name="mapFlagByte90", ofs=191, size=1},
    {name="mapFlagByte91", ofs=192, size=1},
    {name="mapFlagByte92", ofs=193, size=1},
    {name="mapFlagByte93", ofs=194, size=1},
    {name="mapFlagByte94", ofs=195, size=1},
    {name="mapFlagByte95", ofs=196, size=1},
    {name="mapFlagByte96", ofs=197, size=1},
    {name="mapFlagByte97", ofs=198, size=1},
    {name="mapFlagByte98", ofs=199, size=1},
    {name="mapFlagByte99", ofs=200, size=1},
    {name="mapFlagByte100", ofs=201, size=1},
    {name="mapFlagByte101", ofs=202, size=1},
    {name="mapFlagByte102", ofs=203, size=1},
    {name="mapFlagByte103", ofs=204, size=1},
    {name="mapFlagByte104", ofs=205, size=1},
    {name="mapFlagByte105", ofs=206, size=1},
    {name="mapFlagByte106", ofs=207, size=1},
    {name="mapFlagByte107", ofs=208, size=1},
    {name="mapFlagByte108", ofs=209, size=1},
    {name="mapFlagByte109", ofs=210, size=1},
    {name="mapFlagByte110", ofs=211, size=1},
    {name="mapFlagByte111", ofs=212, size=1},
    {name="mapFlagByte112", ofs=213, size=1},
    {name="mapFlagByte113", ofs=214, size=1},
    {name="mapFlagByte114", ofs=215, size=1},
    {name="mapFlagByte115", ofs=216, size=1},
    {name="mapFlagByte116", ofs=217, size=1},
    {name="mapFlagByte117", ofs=218, size=1},
    {name="mapFlagByte118", ofs=219, size=1},
    {name="mapFlagByte119", ofs=220, size=1},
    {name="mapFlagByte120", ofs=221, size=1},
    {name="mapFlagByte121", ofs=222, size=1},
    {name="mapFlagByte122", ofs=223, size=1},
    {name="mapFlagByte123", ofs=224, size=1},
    {name="mapFlagByte124", ofs=225, size=1},
    {name="mapFlagByte125", ofs=226, size=1},
    {name="mapFlagByte126", ofs=227, size=1},
    {name="mapFlagByte127", ofs=228, size=1},
    {name="mapFlagByte128", ofs=229, size=1},
    {name="mapFlagByte129", ofs=230, size=1},
    {name="mapFlagByte130", ofs=231, size=1},
    {name="mapFlagByte131", ofs=232, size=1},
    {name="mapFlagByte132", ofs=233, size=1},
    {name="mapFlagByte133", ofs=234, size=1},
    {name="mapFlagByte134", ofs=235, size=1},
    {name="mapFlagByte135", ofs=236, size=1},
    {name="mapFlagByte136", ofs=237, size=1},
    {name="mapFlagByte137", ofs=238, size=1},
    {name="mapFlagByte138", ofs=239, size=1},
    {name="mapFlagByte139", ofs=240, size=1},
    {name="mapFlagByte140", ofs=241, size=1},
    {name="mapFlagByte141", ofs=242, size=1},
    {name="mapFlagByte142", ofs=243, size=1},
    {name="mapFlagByte143", ofs=244, size=1},
    {name="mapFlagByte144", ofs=245, size=1},
    {name="mapFlagByte145", ofs=246, size=1},
    {name="mapFlagByte146", ofs=247, size=1},
    {name="mapFlagByte147", ofs=248, size=1},
    {name="mapFlagByte148", ofs=249, size=1},
    {name="mapFlagByte149", ofs=250, size=1},
    {name="mapFlagByte150", ofs=251, size=1},
    {name="mapFlagByte151", ofs=252, size=1},
    {name="mapFlagByte152", ofs=253, size=1},
    {name="mapFlagByte153", ofs=254, size=1},
    {name="mapFlagByte154", ofs=255, size=1},
    {name="mapFlagByte155", ofs=256, size=1},
    {name="mapFlagByte156", ofs=257, size=1},
    {name="mapFlagByte157", ofs=258, size=1},
    {name="mapFlagByte158", ofs=259, size=1},
    {name="mapFlagByte159", ofs=260, size=1},
    {name="mapFlagByte160", ofs=261, size=1},
    {name="mapFlagByte161", ofs=262, size=1},
    {name="mapFlagByte162", ofs=263, size=1},
    {name="mapFlagByte163", ofs=264, size=1},
    {name="mapFlagByte164", ofs=265, size=1},
    {name="mapFlagByte165", ofs=266, size=1},
    {name="mapFlagByte166", ofs=267, size=1},
    {name="mapFlagByte167", ofs=268, size=1},
    {name="mapFlagByte168", ofs=269, size=1},
    {name="mapFlagByte169", ofs=270, size=1},
    {name="mapFlagByte170", ofs=271, size=1},
    {name="mapFlagByte171", ofs=272, size=1},
    {name="mapFlagByte172", ofs=273, size=1},
    {name="mapFlagByte173", ofs=274, size=1},
    {name="mapFlagByte174", ofs=275, size=1},
    {name="mapFlagByte175", ofs=276, size=1},
    {name="mapFlagByte176", ofs=277, size=1},
    {name="mapFlagByte177", ofs=278, size=1},
    {name="mapFlagByte178", ofs=279, size=1},
    {name="mapFlagByte179", ofs=280, size=1},
    {name="mapFlagByte180", ofs=281, size=1},
    {name="mapFlagByte181", ofs=282, size=1},
    {name="mapFlagByte182", ofs=283, size=1},
    {name="mapFlagByte183", ofs=284, size=1},
    {name="mapFlagByte184", ofs=285, size=1},
    {name="mapFlagByte185", ofs=286, size=1},
    {name="mapFlagByte186", ofs=287, size=1},
    {name="mapFlagByte187", ofs=288, size=1},
    {name="mapFlagByte188", ofs=289, size=1},
    {name="mapFlagByte189", ofs=290, size=1},
    {name="mapFlagByte190", ofs=291, size=1},
    {name="mapFlagByte191", ofs=292, size=1},
    {name="mapFlagByte192", ofs=293, size=1},
    {name="mapFlagByte193", ofs=294, size=1},
    {name="mapFlagByte194", ofs=295, size=1},
    {name="mapFlagByte195", ofs=296, size=1},
    {name="mapFlagByte196", ofs=297, size=1},
    {name="mapFlagByte197", ofs=298, size=1},
    {name="mapFlagByte198", ofs=299, size=1},
    {name="mapFlagByte199", ofs=300, size=1},
    {name="mapFlagByte200", ofs=301, size=1},
    {name="mapFlagByte201", ofs=302, size=1},
    {name="mapFlagByte202", ofs=303, size=1},
    {name="mapFlagByte203", ofs=304, size=1},
    {name="mapFlagByte204", ofs=305, size=1},
    {name="mapFlagByte205", ofs=306, size=1},
    {name="mapFlagByte206", ofs=307, size=1},
    {name="mapFlagByte207", ofs=308, size=1},
    {name="mapFlagByte208", ofs=309, size=1},
    {name="mapFlagByte209", ofs=310, size=1},
    {name="mapFlagByte210", ofs=311, size=1},
    {name="mapFlagByte211", ofs=312, size=1},
    {name="mapFlagByte212", ofs=313, size=1},
    {name="mapFlagByte213", ofs=314, size=1},
    {name="mapFlagByte214", ofs=315, size=1},
    {name="mapFlagByte215", ofs=316, size=1},
    {name="mapFlagByte216", ofs=317, size=1},
    {name="mapFlagByte217", ofs=318, size=1},
    {name="mapFlagByte218", ofs=319, size=1},
    {name="mapFlagByte219", ofs=320, size=1},
    {name="mapFlagByte220", ofs=321, size=1},
    {name="mapFlagByte221", ofs=322, size=1},
    {name="mapFlagByte222", ofs=323, size=1},
    {name="mapFlagByte223", ofs=324, size=1},
    {name="currentPartyIndex", ofs=325, size=1},
    {name="partyCharIndexes_1_1", ofs=326, size=1},
    {name="partyCharIndexes_1_2", ofs=327, size=1},
    {name="partyCharIndexes_1_3", ofs=328, size=1},
    {name="partyCharIndexes_1_4", ofs=329, size=1},
    {name="partyCharIndexes_2_1", ofs=330, size=1},
    {name="partyCharIndexes_2_2", ofs=331, size=1},
    {name="partyCharIndexes_2_3", ofs=332, size=1},
    {name="partyCharIndexes_2_4", ofs=333, size=1},
    {name="partyCharIndexes_3_1", ofs=334, size=1},
    {name="partyCharIndexes_3_2", ofs=335, size=1},
    {name="partyCharIndexes_3_3", ofs=336, size=1},
    {name="partyCharIndexes_3_4", ofs=337, size=1},
    {name="partyCharIndexes_4_1", ofs=338, size=1},
    {name="partyCharIndexes_4_2", ofs=339, size=1},
    {name="partyCharIndexes_4_3", ofs=340, size=1},
    {name="partyCharIndexes_4_4", ofs=341, size=1},
    {name="partyCharIndexes_4_5", ofs=342, size=1},
    {name="partyCharIndexes_4_6", ofs=343, size=1},
    {name="partyCharIndexes_4_7", ofs=344, size=1},
    {name="partyCharIndexes_4_8", ofs=345, size=1},
    {name="partyCharIndexes_4_9", ofs=346, size=1},
    {name="partyCharIndexes_4_10", ofs=347, size=1},
    {name="partyCharIndexes_4_11", ofs=348, size=1},
    {name="partyCharIndexes_4_12", ofs=349, size=1},
    {name="partyCharIndexes_4_13", ofs=350, size=1},
    {name="partyCharIndexes_4_14", ofs=351, size=1},
    {name="partyCharIndexes_4_15", ofs=352, size=1},
    {name="partyCharIndexes_4_16", ofs=353, size=1},
    {name="stage", ofs=354, size=2},
    {name="parentMapIndex", ofs=356, size=2},
    {name="parentMapPosX", ofs=358, size=1},
    {name="parentMapPosY", ofs=359, size=1},
  },
  size=360,
},
{name="done", ofs=4783, size=0},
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

		-- TODO array of non-struct support
		for i=0,battleFlagSize-1 do
			gameState.battleFlagBytes[i] = o.gameState[1]['battleFlagByte'..i]
		end
		for i=0,treasureFlagSize-1 do
			gameState.treasureFlagBytes[i] = o.gameState[1]['treasureFlagByte'..i]
		end
		for i=0,mapFlagSize-1 do
			gameState.mapFlagBytes[i] = o.gameState[1]['mapFlagByte'..i]
		end

for i=0,(treasureFlagSize<<3)-1 do
	if gameState.treasureFlagGet(i) then
		print('...treasureFlag '..i..' set')
	end
end



		local eventEnv = require 'ff6.event-env'
		local entForIndex = {}
		for i,srcent in ipairs(o.ents) do
--trace('building ent'..(i-1)..' from '..getfenv(0).require'ext.tolua'(srcent))
			-- whats an indicator of the ent field existence?
			if srcent.hpMax and srcent.hpMax > 0 then
				srcent.gender = BattleEnt.genders[1+srcent.gender]

				srcent.solid = 0 ~= 1 & srcent.solidHiddenFlags
				srcent.hidden = 0 ~= 2 & srcent.solidHiddenFlags
				srcent.solidHiddenFlags = nil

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
			army.hidden = partyIndex ~= gameState.currentPartyIndex
			if partyIndex <= 4 then
				local maxEntIndex = partyIndex == 4 and 16 or 4
				-- enumerate all valid partyCharIndexes <-> those should map to armies[].ents[]
				local armyEntIndex = 1
				for entIndex=1,maxEntIndex do
					local charIndex = o.gameState[1]['partyCharIndexes_'..partyIndex..'_'..entIndex]
					gameState.partyCharIndexes[partyIndex][entIndex] = charIndex
					if charIndex < 16 then
						gameState.characters[1+charIndex] = army.ents[armyEntIndex]
print('assigning characters['..(1+charIndex)..'] =', army.ents[armyEntIndex].name, '(vs charstats', require'ff6.charstats'.charNames[1+charIndex], ')')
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
	end

	Client.save = |:|do
		if self.battle then
			-- or how about dialog popup? or assertion, this shouldnt happen
			trace("!!! tried to save mid-battle -- bailing out")
			return
		end
		-- make sure there's no threads, as we aren't going to bother saving them
		if #require'util'.threads.threads > 0 then
			trace("!!! tried to save with #util.threads == "..#require'util'.threads.threads..' -- bailing out')
			return
		end
		if #self.drawThreads.threads > 0 then
			trace("!!! tried to save with #client.drawThreads == "..#client.drawThreads.threads..' -- bailing out')
			return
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
			-- status-effects
			-- bit of a hack to be like the OG, but doesn't scale to my current system just yet ...
			-- honestly my system is variable with attributes, but the save file is currently all fixed arrays... might have to change that...
			local eventEnv = require 'ff6.event-env'
			pushword(eventEnv.getEntEffectFlagsInt(ent), 'effects')
			-- solid + hidden flags
			pushbyte(
				(ent.solid and 1 or 0)
				| (ent.hidden and 2 or 0),
				'solidHiddenFlags'
			)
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
		local gameState = require 'ff6.gamestate'	-- hmm ... this and multiplayer?
		reportstructbegin('gameState', 1)

		for i=0,battleFlagSize-1 do
			pushbyte(gameState.battleFlagBytes[i] or 0, 'battleFlagByte'..i)
		end
		for i=0,treasureFlagSize-1 do
			pushbyte(gameState.treasureFlagBytes[i] or 0, 'treasureFlagByte'..i)
		end
		for i=0,mapFlagSize-1 do
			pushbyte(gameState.mapFlagBytes[i] or 0, 'mapFlagByte'..i)
		end

		pushbyte(gameState.currentPartyIndex, 'currentPartyIndex')

		for partyIndex=1,4 do
			local maxEntIndex = partyIndex == 4 and 16 or 4
			for entIndex=1,maxEntIndex do
--print('saving partyChartIndexes['..partyIndex..']['..entIndex..'] = '..gameState.partyCharIndexes[partyIndex][entIndex])
				pushbyte(gameState.partyCharIndexes[partyIndex][entIndex], 'partyCharIndexes_'..partyIndex..'_'..entIndex)
			end
		end

		-- this is saved from client.stage, but loaded into both client.stage and gameState.currentStage
		local stage = self.stage
		pushword(stage and stage!.index or 0, 'stage')

		pushword(gameState.parentMapIndex and gameState.parentMapIndex or -1, 'parentMapIndex')
		pushbyte(gameState.parentMapPos.x, 'parentMapPosX')
		pushbyte(gameState.parentMapPos.y, 'parentMapPosY')

		-- TODO eventually, parent-map too
		-- TODO viewPos
		reportstructend'gameState'
		--]]

		reportfield('done', 0)


-- sometimes view gets lost, and if it saves view lost then the save file won't load ...
print('#client.armies', #self.armies)
for i,army in ipairs(self.armies) do
	print('#client.armies['..i..'].ents', #self.armies[i].ents)
end
if not self.armies[5] then
	print('!!! DANGER !!! lost armies[5], the view-army')
elseif #self.armies[5].ents == 0 then
	print('!!! DANGER !!! lost armies[5].ents[1], the view-entity')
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
