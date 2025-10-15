-- below is old data in comments


-- maps from 1-based monsterstats.lua index to unique monster index below (first of the same image)
monsterSheetInfoIndex = {0, 1, 2, 3, 4, 5, 6, 4, 8, 9, 10, 11, 12, 13, 14, 15, 16, 1, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 87, 54, 93, 94, 95, 14, 97, 98, 99, 0, 1, 2, 3, 5, 8, 9, 10, 11, 12, 14, 15, 16, 26, 18, 19, 20, 21, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 57, 67, 56, 57, 59, 60, 61, 62, 63, 66, 65, 66, 68, 69, 70, 32, 72, 73, 75, 99, 77, 78, 79, 171, 81, 82, 83, 175, 24, 89, 54, 93, 94, 95, 90, 97, 98, 58, 0, 16, 74, 3, 9, 10, 14, 5, 2, 23, 8, 11, 21, 1, 88, 18, 25, 26, 40, 41, 27, 70, 47, 19, 49, 28, 20, 35, 29, 63, 34, 66, 70, 71, 72, 78, 79, 77, 32, 93, 39, 67, 31, 90, 42, 6, 46, 94, 234, 41, 43, 45, 50, 77, 82, 90, 83, 175, 19, 20, 68, 247, 25, 249, 250, 251, 67, 65, 69, 84, 256, 256, 66, 259, 260, 260, 262, 263, 264, 265, 266, 267, 267, 269, 269, 271, 271, 273, 273, 275, 276, 276, 278, 279, 250, 32, 0, 283, 249, 285, 286, 287, 288, 289, 13, 291, 4, 82, 294, 295, 296, 297, 298, 10, 300, 301, 301, 64, 8, 55, 90, 15, 308, 309, 83, 37, 84, 250, 314, 315, 283, 317, 317, 319, 320, 321, 322, 13, 276, 325, 326, 327, 328, 33, 330, 34, 39, 20, 2, 1, 38, 35, 37, 36, 340, 340, 14, 38, 38, 38, 38, 38, 38, 38, 38, 38, 294, 294, 294, 9, 247, 234, 266, 359, 301, 247, 22, 22, 22, 22, 0, 0, 0, 62, 0, 330, 0, 1, 2, 0, 0, 1, 265, 262, 0, 279, 0, 0, 384, 385, 264, 387, 388, 389, 390, 391, 392, 393, 394, 395, 396, 397, 398, 399, 0, 401, 402, 403, 404, 405, 406, 407, 408, 409, 410, 411, 412, 412, 414, 0}

-- monsterSheetInfo[monsterIndex] = 
-- .sheet = sheet #
-- .pos = xy in 8x8 tiles
-- .size = wh in 8x8 tiles
-- TODO reindex by offset
monsterSheetInfo = {
	[0]={
		pos={0, 0},
		sheet=11,
		size={4, 6}
	},
	[10]={
		pos={26, 8},
		sheet=11,
		size={5, 6}
	},
	[11]={
		pos={0, 14},
		sheet=11,
		size={6, 6}
	},
	[12]={
		pos={16, 15},
		sheet=11,
		size={8, 8}
	},
	[13]={
		pos={24, 15},
		sheet=11,
		size={7, 8}
	},
	[14]={
		pos={6, 16},
		sheet=11,
		size={6, 6}
	},
	[15]={
		pos={0, 22},
		sheet=11,
		size={8, 8}
	},
	[16]={
		pos={0, 0},
		sheet=12,
		size={10, 10}
	},
	[171]={
		pos={20, 11},
		sheet=15,
		size={8, 7}
	},
	[175]={
		pos={28, 11},
		sheet=15,
		size={4, 4}
	},
	[18]={
		pos={12, 16},
		sheet=11,
		size={4, 4}
	},
	[19]={
		pos={12, 20},
		sheet=11,
		size={4, 4}
	},
	[1]={
		pos={4, 0},
		sheet=11,
		size={4, 6}
	},
	[20]={
		pos={16, 23},
		sheet=11,
		size={6, 7}
	},
	[21]={
		pos={22, 23},
		sheet=11,
		size={6, 6}
	},
	[22]={
		pos={10, 0},
		sheet=12,
		size={10, 10}
	},
	[234]={
		pos={0, 13},
		sheet=15,
		size={8, 8}
	},
	[23]={
		pos={8, 22},
		sheet=11,
		size={4, 4}
	},
	[247]={
		pos={8, 15},
		sheet=15,
		size={5, 6}
	},
	[249]={
		pos={13, 18},
		sheet=15,
		size={12, 8}
	},
	[24]={
		pos={16, 12},
		sheet=11,
		size={4, 3}
	},
	[250]={
		pos={25, 18},
		sheet=15,
		size={5, 8}
	},
	[251]={
		pos={0, 21},
		sheet=15,
		size={7, 6}
	},
	[256]={
		pos={0, 0},
		sheet=16,
		size={8, 8}
	},
	[259]={
		pos={8, 0},
		sheet=16,
		size={7, 10}
	},
	[25]={
		pos={8, 26},
		sheet=11,
		size={6, 6}
	},
	[260]={
		pos={15, 0},
		sheet=16,
		size={12, 8}
	},
	[262]={
		pos={30, 7},
		sheet=11,
		size={1, 1}
	},
	[263]={
		pos={15, 8},
		sheet=16,
		size={11, 7}
	},
	[264]={
		pos={7, 21},
		sheet=15,
		size={5, 6}
	},
	[265]={
		pos={12, 26},
		sheet=15,
		size={6, 6}
	},
	[266]={
		pos={0, 10},
		sheet=16,
		size={9, 10}
	},
	[267]={
		pos={9, 15},
		sheet=16,
		size={8, 12}
	},
	[269]={
		pos={17, 15},
		sheet=16,
		size={8, 12}
	},
	[26]={
		pos={20, 0},
		sheet=12,
		size={6, 5}
	},
	[271]={
		pos={25, 15},
		sheet=16,
		size={7, 8}
	},
	[273]={
		pos={0, 0},
		sheet=17,
		size={12, 8}
	},
	[275]={
		pos={12, 0},
		sheet=17,
		size={12, 12}
	},
	[276]={
		pos={0, 20},
		sheet=16,
		size={8, 9}
	},
	[278]={
		pos={18, 26},
		sheet=15,
		size={6, 6}
	},
	[279]={
		pos={0, 12},
		sheet=17,
		size={16, 16}
	},
	[27]={
		pos={20, 5},
		sheet=12,
		size={8, 6}
	},
	[283]={
		pos={27, 0},
		sheet=16,
		size={4, 8}
	},
	[285]={
		pos={16, 12},
		sheet=17,
		size={12, 8}
	},
	[286]={
		pos={24, 0},
		sheet=17,
		size={8, 12}
	},
	[287]={
		pos={24, 26},
		sheet=15,
		size={6, 6}
	},
	[288]={
		pos={26, 8},
		sheet=16,
		size={4, 6}
	},
	[289]={
		pos={25, 23},
		sheet=16,
		size={5, 6}
	},
	[28]={
		pos={0, 10},
		sheet=12,
		size={7, 5}
	},
	[291]={
		pos={16, 20},
		sheet=17,
		size={10, 11}
	},
	[294]={
		pos={0, 27},
		sheet=15,
		size={4, 4}
	},
	[295]={
		pos={0, 0},
		sheet=18,
		size={15, 16}
	},
	[296]={
		pos={15, 0},
		sheet=18,
		size={15, 16}
	},
	[297]={
		pos={0, 16},
		sheet=18,
		size={16, 16}
	},
	[298]={
		pos={16, 16},
		sheet=18,
		size={16, 16}
	},
	[29]={
		pos={7, 10},
		sheet=12,
		size={8, 7}
	},
	[2]={
		pos={8, 0},
		sheet=11,
		size={7, 8}
	},
	[300]={
		pos={4, 27},
		sheet=15,
		size={7, 4}
	},
	[301]={
		pos={0, 0},
		sheet=19,
		size={8, 6}
	},
	[308]={
		pos={9, 10},
		sheet=16,
		size={5, 5}
	},
	[309]={
		pos={8, 27},
		sheet=16,
		size={5, 5}
	},
	[30]={
		pos={15, 11},
		sheet=12,
		size={7, 6}
	},
	[314]={
		pos={28, 12},
		sheet=17,
		size={4, 6}
	},
	[315]={
		pos={14, 27},
		sheet=11,
		size={2, 5}
	},
	[317]={
		pos={19, 17},
		sheet=12,
		size={3, 6}
	},
	[319]={
		pos={22, 29},
		sheet=11,
		size={2, 3}
	},
	[31]={
		pos={0, 17},
		sheet=12,
		size={11, 8}
	},
	[320]={
		pos={28, 18},
		sheet=17,
		size={4, 7}
	},
	[321]={
		pos={13, 27},
		sheet=16,
		size={4, 4}
	},
	[322]={
		pos={26, 25},
		sheet=17,
		size={4, 7}
	},
	[325]={
		pos={24, 29},
		sheet=11,
		size={4, 3}
	},
	[326]={
		pos={31, 7},
		sheet=11,
		size={1, 1}
	},
	[327]={
		pos={17, 27},
		sheet=16,
		size={4, 4}
	},
	[328]={
		pos={8, 0},
		sheet=19,
		size={8, 12}
	},
	[32]={
		pos={22, 11},
		sheet=12,
		size={8, 12}
	},
	[330]={
		pos={16, 0},
		sheet=19,
		size={8, 8}
	},
	[33]={
		pos={28, 23},
		sheet=11,
		size={4, 4}
	},
	[340]={
		pos={21, 27},
		sheet=16,
		size={4, 4}
	},
	[34]={
		pos={11, 17},
		sheet=12,
		size={8, 6}
	},
	[359]={
		pos={0, 8},
		sheet=17,
		size={4, 4}
	},
	[35]={
		pos={11, 23},
		sheet=12,
		size={8, 8}
	},
	[36]={
		pos={0, 0},
		sheet=13,
		size={12, 12}
	},
	[37]={
		pos={12, 0},
		sheet=13,
		size={8, 12}
	},
	[384]={
		pos={24, 0},
		sheet=19,
		size={6, 8}
	},
	[385]={
		pos={16, 8},
		sheet=19,
		size={16, 10}
	},
	[387]={
		pos={0, 6},
		sheet=19,
		size={4, 7}
	},
	[388]={
		pos={4, 12},
		sheet=19,
		size={11, 7}
	},
	[389]={
		pos={15, 18},
		sheet=19,
		size={6, 5}
	},
	[38]={
		pos={19, 23},
		sheet=12,
		size={11, 8}
	},
	[390]={
		pos={21, 18},
		sheet=19,
		size={6, 8}
	},
	[391]={
		pos={0, 19},
		sheet=19,
		size={12, 5}
	},
	[392]={
		pos={27, 18},
		sheet=19,
		size={5, 5}
	},
	[393]={
		pos={0, 24},
		sheet=19,
		size={12, 7}
	},
	[394]={
		pos={0, 0},
		sheet=20,
		size={15, 10}
	},
	[395]={
		pos={15, 0},
		sheet=20,
		size={8, 10}
	},
	[396]={
		pos={23, 0},
		sheet=20,
		size={8, 10}
	},
	[397]={
		pos={0, 10},
		sheet=20,
		size={16, 12}
	},
	[398]={
		pos={16, 10},
		sheet=20,
		size={16, 12}
	},
	[399]={
		pos={0, 28},
		sheet=17,
		size={14, 4}
	},
	[39]={
		pos={20, 0},
		sheet=13,
		size={7, 8}
	},
	[3]={
		pos={15, 0},
		sheet=11,
		size={6, 8}
	},
	[401]={
		pos={12, 23},
		sheet=19,
		size={8, 7}
	},
	[402]={
		pos={20, 26},
		sheet=19,
		size={8, 5}
	},
	[403]={
		pos={4, 6},
		sheet=19,
		size={4, 5}
	},
	[404]={
		pos={28, 23},
		sheet=19,
		size={4, 8}
	},
	[405]={
		pos={0, 22},
		sheet=20,
		size={6, 8}
	},
	[406]={
		pos={6, 22},
		sheet=20,
		size={7, 6}
	},
	[407]={
		pos={13, 22},
		sheet=20,
		size={8, 8}
	},
	[408]={
		pos={21, 22},
		sheet=20,
		size={5, 10}
	},
	[409]={
		pos={0, 0},
		sheet=21,
		size={14, 10}
	},
	[40]={
		pos={28, 27},
		sheet=11,
		size={4, 4}
	},
	[410]={
		pos={14, 0},
		sheet=21,
		size={8, 9}
	},
	[411]={
		pos={6, 29},
		sheet=12,
		size={3, 3}
	},
	[412]={
		pos={14, 9},
		sheet=21,
		size={16, 10}
	},
	[414]={
		pos={30, 0},
		sheet=12,
		size={2, 3}
	},
	[41]={
		pos={0, 25},
		sheet=12,
		size={6, 6}
	},
	[42]={
		pos={20, 8},
		sheet=13,
		size={8, 8}
	},
	[43]={
		pos={0, 12},
		sheet=13,
		size={12, 8}
	},
	[44]={
		pos={26, 0},
		sheet=12,
		size={4, 5}
	},
	[45]={
		pos={27, 0},
		sheet=13,
		size={4, 8}
	},
	[46]={
		pos={28, 5},
		sheet=12,
		size={4, 4}
	},
	[47]={
		pos={12, 12},
		sheet=13,
		size={6, 6}
	},
	[48]={
		pos={6, 25},
		sheet=12,
		size={4, 4}
	},
	[49]={
		pos={18, 16},
		sheet=13,
		size={7, 7}
	},
	[4]={
		pos={21, 0},
		sheet=11,
		size={8, 8}
	},
	[50]={
		pos={25, 16},
		sheet=13,
		size={7, 7}
	},
	[51]={
		pos={12, 18},
		sheet=13,
		size={6, 5}
	},
	[52]={
		pos={28, 8},
		sheet=13,
		size={4, 4}
	},
	[53]={
		pos={0, 20},
		sheet=13,
		size={5, 5}
	},
	[54]={
		pos={5, 20},
		sheet=13,
		size={6, 4}
	},
	[55]={
		pos={11, 23},
		sheet=13,
		size={7, 8}
	},
	[56]={
		pos={18, 23},
		sheet=13,
		size={6, 5}
	},
	[57]={
		pos={24, 23},
		sheet=13,
		size={5, 4}
	},
	[58]={
		pos={0, 25},
		sheet=13,
		size={8, 7}
	},
	[59]={
		pos={28, 12},
		sheet=13,
		size={4, 4}
	},
	[5]={
		pos={0, 6},
		sheet=11,
		size={8, 8}
	},
	[60]={
		pos={24, 27},
		sheet=13,
		size={6, 4}
	},
	[61]={
		pos={18, 28},
		sheet=13,
		size={4, 4}
	},
	[62]={
		pos={0, 0},
		sheet=14,
		size={12, 9}
	},
	[63]={
		pos={12, 0},
		sheet=14,
		size={12, 10}
	},
	[64]={
		pos={24, 0},
		sheet=14,
		size={8, 10}
	},
	[65]={
		pos={0, 9},
		sheet=14,
		size={4, 4}
	},
	[66]={
		pos={4, 9},
		sheet=14,
		size={8, 8}
	},
	[67]={
		pos={12, 10},
		sheet=14,
		size={7, 8}
	},
	[68]={
		pos={19, 10},
		sheet=14,
		size={8, 8}
	},
	[69]={
		pos={0, 17},
		sheet=14,
		size={10, 8}
	},
	[6]={
		pos={8, 8},
		sheet=11,
		size={8, 8}
	},
	[70]={
		pos={27, 10},
		sheet=14,
		size={4, 4}
	},
	[71]={
		pos={0, 13},
		sheet=14,
		size={4, 4}
	},
	[72]={
		pos={10, 18},
		sheet=14,
		size={6, 6}
	},
	[73]={
		pos={27, 14},
		sheet=14,
		size={4, 4}
	},
	[74]={
		pos={16, 18},
		sheet=14,
		size={6, 5}
	},
	[75]={
		pos={22, 18},
		sheet=14,
		size={6, 6}
	},
	[76]={
		pos={29, 0},
		sheet=11,
		size={3, 3}
	},
	[77]={
		pos={29, 3},
		sheet=11,
		size={3, 4}
	},
	[78]={
		pos={16, 23},
		sheet=14,
		size={6, 7}
	},
	[79]={
		pos={28, 18},
		sheet=14,
		size={4, 4}
	},
	[80]={
		pos={22, 24},
		sheet=14,
		size={7, 8}
	},
	[81]={
		pos={10, 24},
		sheet=14,
		size={4, 4}
	},
	[82]={
		pos={0, 0},
		sheet=15,
		size={4, 8}
	},
	[83]={
		pos={4, 0},
		sheet=15,
		size={8, 13}
	},
	[84]={
		pos={0, 25},
		sheet=14,
		size={4, 4}
	},
	[85]={
		pos={4, 25},
		sheet=14,
		size={4, 5}
	},
	[86]={
		pos={29, 7},
		sheet=11,
		size={1, 1}
	},
	[87]={
		pos={8, 28},
		sheet=14,
		size={4, 4}
	},
	[88]={
		pos={12, 0},
		sheet=15,
		size={9, 7}
	},
	[89]={
		pos={14, 24},
		sheet=11,
		size={2, 3}
	},
	[8]={
		pos={16, 8},
		sheet=11,
		size={4, 4}
	},
	[90]={
		pos={21, 0},
		sheet=15,
		size={4, 5}
	},
	[93]={
		pos={12, 28},
		sheet=14,
		size={4, 4}
	},
	[94]={
		pos={25, 0},
		sheet=15,
		size={4, 4}
	},
	[95]={
		pos={25, 4},
		sheet=15,
		size={7, 7}
	},
	[97]={
		pos={12, 7},
		sheet=15,
		size={8, 8}
	},
	[98]={
		pos={21, 5},
		sheet=15,
		size={4, 4}
	},
	[99]={
		pos={0, 8},
		sheet=15,
		size={4, 4}
	},
	[9]={
		pos={20, 8},
		sheet=11,
		size={6, 7}
	}
}

--[[ [sheetIndex (starting with 11)][index in sheet] .f = image path, .placePos = xy in 8x8 tiles .placeSize = wh in 8x8 tiles
local monsterSheetInfo = {
	-- starting with sheet #11 
	{
		{
			f="monster000 Guard.png",
			placePos={0, 0},
			sizeInTiles={4, 6}
		},
		{
			f="monster001 Soldier.png",
			placePos={4, 0},
			sizeInTiles={4, 6}
		},
		{
			f="monster002 Templar.png",
			placePos={8, 0},
			sizeInTiles={7, 8}
		},
		{
			f="monster003 Ninja.png",
			placePos={15, 0},
			sizeInTiles={6, 8}
		},
		{
			f="monster004 Samurai.png",
			placePos={21, 0},
			sizeInTiles={8, 8}
		},
		{
			f="monster005 Orog.png",
			placePos={0, 6},
			sizeInTiles={8, 8}
		},
		{
			f="monster006 Mag Roader.png",
			placePos={8, 8},
			sizeInTiles={8, 8}
		},
		{
			f="monster008 Hazer.png",
			placePos={16, 8},
			sizeInTiles={4, 4}
		},
		{
			f="monster009 Dahling.png",
			placePos={20, 8},
			sizeInTiles={6, 7}
		},
		{
			f="monster010 Rain Man.png",
			placePos={26, 8},
			sizeInTiles={5, 6}
		},
		{
			f="monster011 Brawler.png",
			placePos={0, 14},
			sizeInTiles={6, 6}
		},
		{
			f="monster012 Apokryphos.png",
			placePos={16, 15},
			sizeInTiles={8, 8}
		},
		{
			f="monster013 Dark Force.png",
			placePos={24, 15},
			sizeInTiles={7, 8}
		},
		{
			f="monster014 Whisper.png",
			placePos={6, 16},
			sizeInTiles={6, 6}
		},
		{
			f="monster015 Over-Mind.png",
			placePos={0, 22},
			sizeInTiles={8, 8}
		},
		{
			f="monster018 Rhodox.png",
			placePos={12, 16},
			sizeInTiles={4, 4}
		},
		{
			f="monster019 Were-Rat.png",
			placePos={12, 20},
			sizeInTiles={4, 4}
		},
		{
			f="monster020 Ursus.png",
			placePos={16, 23},
			sizeInTiles={6, 7}
		},
		{
			f="monster021 Rhinotaur.png",
			placePos={22, 23},
			sizeInTiles={6, 6}
		},
		{
			f="monster023 Leafer.png",
			placePos={8, 22},
			sizeInTiles={4, 4}
		},
		{
			f="monster024 Stray Cat.png",
			placePos={16, 12},
			sizeInTiles={4, 3}
		},
		{
			f="monster025 Lobo.png",
			placePos={8, 26},
			sizeInTiles={6, 6}
		},
		{
			f="monster033 Mesosaur.png",
			placePos={28, 23},
			sizeInTiles={4, 4}
		},
		{
			f="monster040 Dark Wind.png",
			placePos={28, 27},
			sizeInTiles={4, 4}
		},
		{
			f="monster076 Cactrot.png",
			placePos={29, 0},
			sizeInTiles={3, 3}
		},
		{
			f="monster077 Repo Man.png",
			placePos={29, 3},
			sizeInTiles={3, 4}
		},
		{
			f="monster086 Mover.png",
			placePos={29, 7},
			sizeInTiles={1, 1}
		},
		{
			f="monster089 Aspik.png",
			placePos={14, 24},
			sizeInTiles={2, 3}
		},
		{
			f="monster262 GhostTrain.png",
			placePos={30, 7},
			sizeInTiles={1, 1}
		},
		{
			f="monster315 B.Day Suit.png",
			placePos={14, 27},
			sizeInTiles={2, 5}
		},
		{
			f="monster319 RightBlade.png",
			placePos={22, 29},
			sizeInTiles={2, 3}
		},
		{
			f="monster325 Laser Gun.png",
			placePos={24, 29},
			sizeInTiles={4, 3}
		},
		{
			f="monster326 Speck.png",
			placePos={31, 7},
			sizeInTiles={1, 1}
		}
	},
	{
		{
			f="monster016 Osteosaur.png",
			placePos={0, 0},
			sizeInTiles={10, 10}
		},
		{
			f="monster022 Steroidite.png",
			placePos={10, 0},
			sizeInTiles={10, 10}
		},
		{
			f="monster026 Doberman.png",
			placePos={20, 0},
			sizeInTiles={6, 5}
		},
		{
			f="monster027 Vomammoth.png",
			placePos={20, 5},
			sizeInTiles={8, 6}
		},
		{
			f="monster028 Fidor.png",
			placePos={0, 10},
			sizeInTiles={7, 5}
		},
		{
			f="monster029 Baskervor.png",
			placePos={7, 10},
			sizeInTiles={8, 7}
		},
		{
			f="monster030 Suriander.png",
			placePos={15, 11},
			sizeInTiles={7, 6}
		},
		{
			f="monster031 Chimera.png",
			placePos={0, 17},
			sizeInTiles={11, 8}
		},
		{
			f="monster032 Behemoth.png",
			placePos={22, 11},
			sizeInTiles={8, 12}
		},
		{
			f="monster034 Pterodon.png",
			placePos={11, 17},
			sizeInTiles={8, 6}
		},
		{
			f="monster035 FossilFang.png",
			placePos={11, 23},
			sizeInTiles={8, 8}
		},
		{
			f="monster038 Brachosaur.png",
			placePos={19, 23},
			sizeInTiles={11, 8}
		},
		{
			f="monster041 Beakor.png",
			placePos={0, 25},
			sizeInTiles={6, 6}
		},
		{
			f="monster044 HermitCrab.png",
			placePos={26, 0},
			sizeInTiles={4, 5}
		},
		{
			f="monster046 Hornet.png",
			placePos={28, 5},
			sizeInTiles={4, 4}
		},
		{
			f="monster048 Delta Bug.png",
			placePos={6, 25},
			sizeInTiles={4, 4}
		},
		{
			f="monster317 Tentacle.png",
			placePos={19, 17},
			sizeInTiles={3, 6}
		},
		{
			f="monster411 .png",
			placePos={6, 29},
			sizeInTiles={3, 3}
		},
		{
			f="monster414 .png",
			placePos={30, 0},
			sizeInTiles={2, 3}
		}
	},
	{
		{
			f="monster036 White Drgn.png",
			placePos={0, 0},
			sizeInTiles={12, 12}
		},
		{
			f="monster037 Doom Drgn.png",
			placePos={12, 0},
			sizeInTiles={8, 12}
		},
		{
			f="monster039 Tyranosaur.png",
			placePos={20, 0},
			sizeInTiles={7, 8}
		},
		{
			f="monster042 Vulture.png",
			placePos={20, 8},
			sizeInTiles={8, 8}
		},
		{
			f="monster043 Harpy.png",
			placePos={0, 12},
			sizeInTiles={12, 8}
		},
		{
			f="monster045 Trapper.png",
			placePos={27, 0},
			sizeInTiles={4, 8}
		},
		{
			f="monster047 CrassHoppr.png",
			placePos={12, 12},
			sizeInTiles={6, 6}
		},
		{
			f="monster049 Gilomantis.png",
			placePos={18, 16},
			sizeInTiles={7, 7}
		},
		{
			f="monster050 Trilium.png",
			placePos={25, 16},
			sizeInTiles={7, 7}
		},
		{
			f="monster051 Nightshade.png",
			placePos={12, 18},
			sizeInTiles={6, 5}
		},
		{
			f="monster052 TumbleWeed.png",
			placePos={28, 8},
			sizeInTiles={4, 4}
		},
		{
			f="monster053 Bloompire.png",
			placePos={0, 20},
			sizeInTiles={5, 5}
		},
		{
			f="monster054 Trilobiter.png",
			placePos={5, 20},
			sizeInTiles={6, 4}
		},
		{
			f="monster055 Siegfried.png",
			placePos={11, 23},
			sizeInTiles={7, 8}
		},
		{
			f="monster056 Nautiloid.png",
			placePos={18, 23},
			sizeInTiles={6, 5}
		},
		{
			f="monster057 Exocite.png",
			placePos={24, 23},
			sizeInTiles={5, 4}
		},
		{
			f="monster058 Anguiform.png",
			placePos={0, 25},
			sizeInTiles={8, 7}
		},
		{
			f="monster059 Reach Frog.png",
			placePos={28, 12},
			sizeInTiles={4, 4}
		},
		{
			f="monster060 Lizard.png",
			placePos={24, 27},
			sizeInTiles={6, 4}
		},
		{
			f="monster061 ChickenLip.png",
			placePos={18, 28},
			sizeInTiles={4, 4}
		}
	},
	{
		{
			f="monster062 Hoover.png",
			placePos={0, 0},
			sizeInTiles={12, 9}
		},
		{
			f="monster063 Rider.png",
			placePos={12, 0},
			sizeInTiles={12, 10}
		},
		{
			f="monster064 Chupon.png",
			placePos={24, 0},
			sizeInTiles={8, 10}
		},
		{
			f="monster065 Pipsqueak.png",
			placePos={0, 9},
			sizeInTiles={4, 4}
		},
		{
			f="monster066 M-TekArmor.png",
			placePos={4, 9},
			sizeInTiles={8, 8}
		},
		{
			f="monster067 Sky Armor.png",
			placePos={12, 10},
			sizeInTiles={7, 8}
		},
		{
			f="monster068 Telstar.png",
			placePos={19, 10},
			sizeInTiles={8, 8}
		},
		{
			f="monster069 Lethal Wpn.png",
			placePos={0, 17},
			sizeInTiles={10, 8}
		},
		{
			f="monster070 Vaporite.png",
			placePos={27, 10},
			sizeInTiles={4, 4}
		},
		{
			f="monster071 Flan.png",
			placePos={0, 13},
			sizeInTiles={4, 4}
		},
		{
			f="monster072 Ing.png",
			placePos={10, 18},
			sizeInTiles={6, 6}
		},
		{
			f="monster073 Humpty.png",
			placePos={27, 14},
			sizeInTiles={4, 4}
		},
		{
			f="monster074 Brainpan.png",
			placePos={16, 18},
			sizeInTiles={6, 5}
		},
		{
			f="monster075 Cruller.png",
			placePos={22, 18},
			sizeInTiles={6, 6}
		},
		{
			f="monster078 Harvester.png",
			placePos={16, 23},
			sizeInTiles={6, 7}
		},
		{
			f="monster079 Bomb.png",
			placePos={28, 18},
			sizeInTiles={4, 4}
		},
		{
			f="monster080 Still Life.png",
			placePos={22, 24},
			sizeInTiles={7, 8}
		},
		{
			f="monster081 Boxed Set.png",
			placePos={10, 24},
			sizeInTiles={4, 4}
		},
		{
			f="monster084 Pug.png",
			placePos={0, 25},
			sizeInTiles={4, 4}
		},
		{
			f="monster085 Magic Urn.png",
			placePos={4, 25},
			sizeInTiles={4, 5}
		},
		{
			f="monster087 Figaliz.png",
			placePos={8, 28},
			sizeInTiles={4, 4}
		},
		{
			f="monster093 Areneid.png",
			placePos={12, 28},
			sizeInTiles={4, 4}
		}
	},
	{
		{
			f="monster082 SlamDancer.png",
			placePos={0, 0},
			sizeInTiles={4, 8}
		},
		{
			f="monster083 HadesGigas.png",
			placePos={4, 0},
			sizeInTiles={8, 13}
		},
		{
			f="monster088 Buffalax.png",
			placePos={12, 0},
			sizeInTiles={9, 7}
		},
		{
			f="monster090 Ghost.png",
			placePos={21, 0},
			sizeInTiles={4, 5}
		},
		{
			f="monster094 Actaneon.png",
			placePos={25, 0},
			sizeInTiles={4, 4}
		},
		{
			f="monster095 Sand Horse.png",
			placePos={25, 4},
			sizeInTiles={7, 7}
		},
		{
			f="monster097 Mad Oscar.png",
			placePos={12, 7},
			sizeInTiles={8, 8}
		},
		{
			f="monster098 Crawly.png",
			placePos={21, 5},
			sizeInTiles={4, 4}
		},
		{
			f="monster099 Bleary.png",
			placePos={0, 8},
			sizeInTiles={4, 4}
		},
		{
			f="monster171 Critic.png",
			placePos={20, 11},
			sizeInTiles={8, 7}
		},
		{
			f="monster175 Mag Roader.png",
			placePos={28, 11},
			sizeInTiles={4, 4}
		},
		{
			f="monster234 Fortis.png",
			placePos={0, 13},
			sizeInTiles={8, 8}
		},
		{
			f="monster247 Trixter.png",
			placePos={8, 15},
			sizeInTiles={5, 6}
		},
		{
			f="monster249 Didalos.png",
			placePos={13, 18},
			sizeInTiles={12, 8}
		},
		{
			f="monster250 Woolly.png",
			placePos={25, 18},
			sizeInTiles={5, 8}
		},
		{
			f="monster251 Veteran.png",
			placePos={0, 21},
			sizeInTiles={7, 6}
		},
		{
			f="monster264 Shiva.png",
			placePos={7, 21},
			sizeInTiles={5, 6}
		},
		{
			f="monster265 Ifrit.png",
			placePos={12, 26},
			sizeInTiles={6, 6}
		},
		{
			f="monster278 FlameEater.png",
			placePos={18, 26},
			sizeInTiles={6, 6}
		},
		{
			f="monster287 Curley.png",
			placePos={24, 26},
			sizeInTiles={6, 6}
		},
		{
			f="monster294 Hidonite.png",
			placePos={0, 27},
			sizeInTiles={4, 4}
		},
		{
			f="monster300 Ultros.png",
			placePos={4, 27},
			sizeInTiles={7, 4}
		}
	},
	{
		{
			f="monster256 Whelk.png",
			placePos={0, 0},
			sizeInTiles={8, 8}
		},
		{
			f="monster259 Vargas.png",
			placePos={8, 0},
			sizeInTiles={7, 10}
		},
		{
			f="monster260 TunnelArmr.png",
			placePos={15, 0},
			sizeInTiles={12, 8}
		},
		{
			f="monster263 Dadaluma.png",
			placePos={15, 8},
			sizeInTiles={11, 7}
		},
		{
			f="monster266 Number 024.png",
			placePos={0, 10},
			sizeInTiles={9, 10}
		},
		{
			f="monster267 Number 128.png",
			placePos={9, 15},
			sizeInTiles={8, 12}
		},
		{
			f="monster269 Crane.png",
			placePos={17, 15},
			sizeInTiles={8, 12}
		},
		{
			f="monster271 Umaro.png",
			placePos={25, 15},
			sizeInTiles={7, 8}
		},
		{
			f="monster276 Tritoch.png",
			placePos={0, 20},
			sizeInTiles={8, 9}
		},
		{
			f="monster283 Tentacle.png",
			placePos={27, 0},
			sizeInTiles={4, 8}
		},
		{
			f="monster288 Larry.png",
			placePos={26, 8},
			sizeInTiles={4, 6}
		},
		{
			f="monster289 Moe.png",
			placePos={25, 23},
			sizeInTiles={5, 6}
		},
		{
			f="monster308 Head.png",
			placePos={9, 10},
			sizeInTiles={5, 5}
		},
		{
			f="monster309 Whelk Head.png",
			placePos={8, 27},
			sizeInTiles={5, 5}
		},
		{
			f="monster321 Rough.png",
			placePos={13, 27},
			sizeInTiles={4, 4}
		},
		{
			f="monster327 MissileBay.png",
			placePos={17, 27},
			sizeInTiles={4, 4}
		},
		{
			f="monster340 Piranha.png",
			placePos={21, 27},
			sizeInTiles={4, 4}
		}
	},
	{
		{
			f="monster273 Guardian.png",
			placePos={0, 0},
			sizeInTiles={12, 8}
		},
		{
			f="monster275 Air Force.png",
			placePos={12, 0},
			sizeInTiles={12, 12}
		},
		{
			f="monster279 AtmaWeapon.png",
			placePos={0, 12},
			sizeInTiles={16, 16}
		},
		{
			f="monster285 Doom Gaze.png",
			placePos={16, 12},
			sizeInTiles={12, 8}
		},
		{
			f="monster286 Chadarnook.png",
			placePos={24, 0},
			sizeInTiles={8, 12}
		},
		{
			f="monster291 Hidon.png",
			placePos={16, 20},
			sizeInTiles={10, 11}
		},
		{
			f="monster314 Merchant.png",
			placePos={28, 12},
			sizeInTiles={4, 6}
		},
		{
			f="monster320 Left Blade.png",
			placePos={28, 18},
			sizeInTiles={4, 7}
		},
		{
			f="monster322 Striker.png",
			placePos={26, 25},
			sizeInTiles={4, 7}
		},
		{
			f="monster359 SoulSaver.png",
			placePos={0, 8},
			sizeInTiles={4, 4}
		},
		{
			f="monster399 .png",
			placePos={0, 28},
			sizeInTiles={14, 4}
		}
	},
	{
		{
			f="monster295 Doom.png",
			placePos={0, 0},
			sizeInTiles={15, 16}
		},
		{
			f="monster296 Goddess.png",
			placePos={15, 0},
			sizeInTiles={15, 16}
		},
		{
			f="monster297 Poltrgeist.png",
			placePos={0, 16},
			sizeInTiles={16, 16}
		},
		{
			f="monster298 Kefka.png",
			placePos={16, 16},
			sizeInTiles={16, 16}
		}
	},
	{
		{
			f="monster301 Ultros.png",
			placePos={0, 0},
			sizeInTiles={8, 6}
		},
		{
			f="monster328 Chadarnook.png",
			placePos={8, 0},
			sizeInTiles={8, 12}
		},
		{
			f="monster330 Kefka.png",
			placePos={16, 0},
			sizeInTiles={8, 8}
		},
		{
			f="monster384 .png",
			placePos={24, 0},
			sizeInTiles={6, 8}
		},
		{
			f="monster385 .png",
			placePos={16, 8},
			sizeInTiles={16, 10}
		},
		{
			f="monster387 .png",
			placePos={0, 6},
			sizeInTiles={4, 7}
		},
		{
			f="monster388 .png",
			placePos={4, 12},
			sizeInTiles={11, 7}
		},
		{
			f="monster389 .png",
			placePos={15, 18},
			sizeInTiles={6, 5}
		},
		{
			f="monster390 .png",
			placePos={21, 18},
			sizeInTiles={6, 8}
		},
		{
			f="monster391 .png",
			placePos={0, 19},
			sizeInTiles={12, 5}
		},
		{
			f="monster392 .png",
			placePos={27, 18},
			sizeInTiles={5, 5}
		},
		{
			f="monster393 .png",
			placePos={0, 24},
			sizeInTiles={12, 7}
		},
		{
			f="monster401 .png",
			placePos={12, 23},
			sizeInTiles={8, 7}
		},
		{
			f="monster402 .png",
			placePos={20, 26},
			sizeInTiles={8, 5}
		},
		{
			f="monster403 .png",
			placePos={4, 6},
			sizeInTiles={4, 5}
		},
		{
			f="monster404 .png",
			placePos={28, 23},
			sizeInTiles={4, 8}
		}
	},
	{
		{
			f="monster394 .png",
			placePos={0, 0},
			sizeInTiles={15, 10}
		},
		{
			f="monster395 .png",
			placePos={15, 0},
			sizeInTiles={8, 10}
		},
		{
			f="monster396 .png",
			placePos={23, 0},
			sizeInTiles={8, 10}
		},
		{
			f="monster397 .png",
			placePos={0, 10},
			sizeInTiles={16, 12}
		},
		{
			f="monster398 .png",
			placePos={16, 10},
			sizeInTiles={16, 12}
		},
		{
			f="monster405 .png",
			placePos={0, 22},
			sizeInTiles={6, 8}
		},
		{
			f="monster406 .png",
			placePos={6, 22},
			sizeInTiles={7, 6}
		},
		{
			f="monster407 .png",
			placePos={13, 22},
			sizeInTiles={8, 8}
		},
		{
			f="monster408 .png",
			placePos={21, 22},
			sizeInTiles={5, 10}
		}
	},
	{
		{
			f="monster409 .png",
			placePos={0, 0},
			sizeInTiles={14, 10}
		},
		{
			f="monster410 .png",
			placePos={14, 0},
			sizeInTiles={8, 9}
		},
		{
			f="monster412 .png",
			placePos={14, 9},
			sizeInTiles={16, 10}
		}
	}
}
--]]
