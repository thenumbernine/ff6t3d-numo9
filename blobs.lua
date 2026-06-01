-- TODO this is data-blobs, maybe I should put all the other blobs in here as well?

local tilemapBlobNameForIndex = {
	[0] = 'World of Balance',
	'World of Ruin',		-- 1
}
tilemapBlobIndexForName = table.map(tilemapBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- used by the game and by scripts/getblobs.rua
dataBlobNameForIndex = {
	[0] = 'monsters',
	'monsterItems',
	'monsterSpells',
	'monsterSketches',
	'monsterRages',
	'monsterNames',
	'monsterAttackNames',
	'monsterMetamorphSets',

	'items',			-- 8
	'colosseumInfo',
	'itemNames',
	'spellEsperDanceNames',

	'spells',			-- 12

	'characterNames',	-- 13
	'characterStats',
	'skillMenuNames',
	'swdtechNames',

	'battleAnimSets',	-- 17
	'battleAnimEffects',
	'battleAnimFrame16x16TileOffsets',
	'battleAnimGraphicsSets2bpp',
	'battleAnimGraphicsSets3bpp',
	'battleAnimFrame16x16Tiles',
	'battleAnimScriptOffsets',
	'battleAnimScripts',	-- 24

	'worldTilePropLayout',	-- 25

	'monsterBattleFormations',		-- 26 ... this is world-specific and map tile specific stuff, so meh it goes here?
	'monsterBattleFormation2s',
	'monsterBattleFormationMPGiven',
	'monsterRandomBattles',			-- 29

	'monsterSprites',				-- 30 (belongs up with monsterStats)
}
dataBlobIndexForName = table.map(dataBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

mesh3DNameForIndex = table{
	[0] = 'cube',
	'slope',	-- 1
	'quad',		-- 2
	'quad uv8',	-- 3
	'cube with top',	-- 4
	'slope with sides',	-- 5
	'cube half high with top',	-- 6
	'slope half high', -- 7
	'solid bottom half, slope top half',	-- 8
	'cube with top and xy edge clipped',	-- 9
	'quad on x+ side',	-- 10
	'barrel',			-- 11
	'half-high wedge for rooftops',	-- 12
	'well',	-- 13
	'half-tile high stairs',	-- 14
	'plus quad', 	-- 15
	'cube without bottom',	-- 16		-- TODO not needed anymore now that I have voxelmap cull faces
	'cube with top, mirrored',	-- 17 ... can't 3D orientations do this?
	'cube mirrored',		-- 18
	'quarter cube',			-- 19
	'Narshe sloped chimney',	-- 20
	'Thamasa square chimney',	-- 21
	'corner 0,0,0,1',	-- 22
	'corner 0,1,0,1',	-- 23
	'corner 0,0,0,1 edgeflip',	-- 24
	'corner 0,1,1,1',	-- 25
	'Thamasa tombstone', 	-- 26
	'offset plus quad',	-- 27, used for world single trees
	'double plus quad',	-- 28 used for world double trees
	'offset double plus quad',	-- 29 used for world forests
}
mesh3DIndexForName = table.map(mesh3DNameForIndex, |name, i| (i, name)):setmetatable(nil)

local sheetBlobNameForIndex = {
	[0] = 'Characters #1',	-- 0
	'Characters #2',
	'Characters #3',
	'Characters #4',
	'Characters #5',
	'Characters #6',		-- 5
	'Characters #7',
	'Characters #8',		-- 7

	'generic',				-- 8, goes with palette "generic"
	'old quantized world map',	-- 9
	'Narshe',				-- 10

	'Monsters #1',			-- 11
	'Monsters #2',			-- 12
	'Monsters #3',			-- 13
	'Monsters #4',			-- 14
	'Monsters #5',			-- 15
	'Monsters #6',			-- 16
	'Monsters #7',			-- 17
	'Monsters #8',			-- 18
	'Monsters #9',			-- 19
	'Monsters #10',			-- 20

	'Battle Animations #1',	-- 21
	'Battle Animations #2',	-- 22
	'Battle Animations #3',	-- 23
	'Battle Animations #4',	-- 24
	'Battle Animations #5',	-- 25
	'Battle Animations #6',	-- 26
	'Battle Animations #7',	-- 27

	'World of Balance',		-- 28
	'World of Ruin',		-- 29

	'Narshe Indoors',		-- 30
	'Vehicles',				-- 31 .. chocobo, magitech, raft
	'Narshe Cliff Background',	-- 32
	'Narshe Mines',			-- 33
	'Narshe Animations',	-- 34	steam, smoke, gears


	-- generated from scripts/build-all-prelim-voxelmaps.lua ...

	'generated maps #1',	-- 35
	'generated maps #2',	-- 36
	'generated maps #3',	-- 37
	'generated maps #4',	-- 38
	'generated maps #5',	-- 39
	'generated maps #6',	-- 40
	'generated maps #7',	-- 41
	'generated maps #8',	-- 42
	'generated maps #9',	-- 43
	'generated maps #10',	-- 44
	'generated maps #11',	-- 45
	'generated maps #12',	-- 46
	'generated maps #13',	-- 47
	'generated maps #14',	-- 48
	'generated maps #15',	-- 49
	'generated maps #16',	-- 50
	'generated maps #17',	-- 51
	'generated maps #18',	-- 52
	'generated maps #19',	-- 53
	'generated maps #20',	-- 54
	'generated maps #21',	-- 55
	'generated maps #22',	-- 56
	'generated maps #23',	-- 57
	'generated maps #24',	-- 58
	'generated maps #25',	-- 59
	'generated maps #26',	-- 60
	'generated maps #27',	-- 61
	'generated maps #28',	-- 62
	'generated maps #29',	-- 63
	'generated maps #30',	-- 64
	'generated maps #31',	-- 65
	'generated maps #32',	-- 66
	'generated maps #33',	-- 67
	'generated maps #34',	-- 68
	'generated maps #35',	-- 69
	'generated maps #36',	-- 70
	'generated maps #37',	-- 71
	'generated maps #38',	-- 72
	'generated maps #39',	-- 73
	'generated maps #40',	-- 74
	'generated maps #41',	-- 75
	'generated maps #42',	-- 76
	'generated maps #43',	-- 77
	'generated maps #44',	-- 78
	'generated maps #45',	-- 79
	'generated maps #46',	-- 80
	'generated maps #47',	-- 81
	'generated maps #48',	-- 82
	'generated maps #49',	-- 83
	'generated maps #50',	-- 84
	'generated maps #51',	-- 85
	'generated maps #52',	-- 86
	'generated maps #53',	-- 87
	'generated maps #54',	-- 88
	'generated maps #55',	-- 89
}
sheetBlobIndexForName = table.map(sheetBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

local paletteBlobNameForIndex = {
	[0] = 'generic',
	'old quantized world map',	-- 1
	'Narshe',	-- 2

	'Battle Animations #1',		-- 3
	'Battle Animations #2',		-- 4
	'Battle Animations #3',		-- 5
	'Battle Animations #4',		-- 6
	'Battle Animations #5',		-- 7
	'Battle Animations #6',		-- 8
	'Battle Animations #7',		-- 9
	'Battle Animations #8',		-- 10

	'World of Balance',			-- 11
	'World of Ruin',			-- 12

	'Vehicles',					-- 13 .. chocobo, magitech, raft
	'Narshe Indoors',			-- 14 .. goes with sheet "Narshe Indoors" used in voxelmaps 13-23
	'Narshe Cliff Background',	-- 15
	'Narshe Mines',				-- 16 .. sheet "Narshe Mines"
	'Narshe Animations',		-- 17 .. sheet "Narshe Animations": narshe town steam, gears, windmill

	'Characters #1',			-- 18 \_ sheets: "Characters #1"-8
	'Characters #2',			-- 19 /

	'Monsters #1',				-- 20
	'Monsters #2',				-- 21
	'Monsters #3',				-- 22
	'Monsters #4',				-- 23
	'Monsters #5',				-- 24
	'Monsters #6',				-- 25
	'Monsters #7',				-- 26
	'Monsters #8',				-- 27
	'Monsters #9',				-- 28
	'Monsters #10',				-- 29
	'Monsters #11',				-- 30
	'Monsters #12',				-- 31
	'Monsters #13',				-- 32
	'Monsters #14',				-- 33
	'Monsters #15',				-- 34
	'Monsters #16',				-- 35
	'Monsters #17',				-- 36
	'Monsters #18',				-- 37
	'Monsters #19',				-- 38
	'Monsters #20',				-- 39
	'Monsters #21',				-- 40

	-- generated from scripts/build-all-stageargs.lua

	'generated maps #1',		-- 41
	'generated maps #2',		-- 42
	'generated maps #3',		-- 43
	'generated maps #4',		-- 44
	'generated maps #5',		-- 45
	'generated maps #6',		-- 46
	'generated maps #7',		-- 47
	'generated maps #8',		-- 48
	'generated maps #9',		-- 49
	'generated maps #10',		-- 50
	'generated maps #11',		-- 51
	'generated maps #12',		-- 52
	'generated maps #13',		-- 53
	'generated maps #14',		-- 54
	'generated maps #15',		-- 55
	'generated maps #16',		-- 56
	'generated maps #17',		-- 57
	'generated maps #18',		-- 58
	'generated maps #19',		-- 59
	'generated maps #20',		-- 60
	'generated maps #21',		-- 61
	'generated maps #22',		-- 62
	'generated maps #23',		-- 63
	'generated maps #24',		-- 64
	'generated world',			-- 65
	'generated airship',		-- 66
	'generated serpent trench',	-- 67
}
paletteBlobIndexForName = table.map(paletteBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- voxelmap name for key
voxelmapNameForIndex = {
	[0] = "Sabin's House",
	"Thamasa",
	"Orbonne Monestary",
	"Temp Procedural World",
	"Figaro Castle Library",
	"World of Balance Cube",			-- 5
	"World of Balance Cube Side 1",
	"World of Balance Cube Side 2",
	"World of Balance Cube Side 3",
	"World of Balance Cube Side 4",
	"World of Balance Cube North Pole",	-- 10
	"World of Balance Cube South Pole",
	"Narshe",
	"Narshe 2",
	"Narshe Weapon Shop",
	"Narshe Armor Shop",				-- 15
	"Narshe Item Shop",
	"Narshe Relic Shop",
	"Narshe Inn",
	"Narshe Elder's House",
	"Narshe Treasure House",		-- 20
	"Narshe Arvis' House",
	"Narshe Old Man's House",
	"Narshe Tutorial House",		-- 23
	'Narshe Intro Cliff',
	"Narshe North Caves",			-- 25
	"Narshe West Caves",			-- 26

	-- generated with scripts/build-all-prelim-voxelmaps.lua

	'generated maps #1',	-- 27
	'generated maps #2',	-- 28
	'generated maps #3',	-- 29
	'generated maps #4',	-- 30
	'generated maps #5',	-- 31
	'generated maps #6',	-- 32
	'generated maps #7',	-- 33
	'generated maps #8',	-- 34
	'generated maps #9',	-- 35
	'generated maps #10',	-- 36
	'generated maps #11',	-- 37
	'generated maps #12',	-- 38
	'generated maps #13',	-- 39
	'generated maps #14',	-- 40
	'generated maps #15',	-- 41
	'generated maps #16',	-- 42
	'generated maps #17',	-- 43
	'generated maps #18',	-- 44
	'generated maps #19',	-- 45
	'generated maps #20',	-- 46
	'generated maps #21',	-- 47
	'generated maps #22',	-- 48
	'generated maps #23',	-- 49
	'generated maps #24',	-- 50
	'generated maps #25',	-- 51
	'generated maps #26',	-- 52
	'generated maps #27',	-- 53
	'generated maps #28',	-- 54
	'generated maps #29',	-- 55
	'generated maps #30',	-- 56
	'generated maps #31',	-- 57
	'generated maps #32',	-- 58
	'generated maps #33',	-- 59
	'generated maps #34',	-- 60
	'generated maps #35',	-- 61
	'generated maps #36',	-- 62
	'generated maps #37',	-- 63
	'generated maps #38',	-- 64
	'generated maps #39',	-- 65
	'generated maps #40',	-- 66
	'generated maps #41',	-- 67
	'generated maps #42',	-- 68
	'generated maps #43',	-- 69
	'generated maps #44',	-- 70
	'generated maps #45',	-- 71
	'generated maps #46',	-- 72
	'generated maps #47',	-- 73
	'generated maps #48',	-- 74
	'generated maps #49',	-- 75
	'generated maps #50',	-- 76
	'generated maps #51',	-- 77
	'generated maps #52',	-- 78
	'generated maps #53',	-- 79
	'generated maps #54',	-- 80
	'generated maps #55',	-- 81
	'generated maps #56',	-- 82
	'generated maps #57',	-- 83
	'generated maps #58',	-- 84
	'generated maps #59',	-- 85
	'generated maps #60',	-- 86
	'generated maps #61',	-- 87
	'generated maps #62',	-- 88
	'generated maps #63',	-- 89
	'generated maps #64',	-- 90
	'generated maps #65',	-- 91
	'generated maps #66',	-- 92
	'generated maps #67',	-- 93
	'generated maps #68',	-- 94
	'generated maps #69',	-- 95
	'generated maps #70',	-- 96
	'generated maps #71',	-- 97
	'generated maps #72',	-- 98
	'generated maps #73',	-- 99
	'generated maps #74',	-- 100
	'generated maps #75',	-- 101
	'generated maps #76',	-- 102
	'generated maps #77',	-- 103
	'generated maps #78',	-- 104
	'generated maps #79',	-- 105
	'generated maps #80',	-- 106
	'generated maps #81',	-- 107
	'generated maps #82',	-- 108
	'generated maps #83',	-- 109
	'generated maps #84',	-- 110
	'generated maps #85',	-- 111
	'generated maps #86',	-- 112
	'generated maps #87',	-- 113
	'generated maps #88',	-- 114
	'generated maps #89',	-- 115
	'generated maps #90',	-- 116
	'generated maps #91',	-- 117
	'generated maps #92',	-- 118
	'generated maps #93',	-- 119
	'generated maps #94',	-- 120
	'generated maps #95',	-- 121
	'generated maps #96',	-- 122
	'generated maps #97',	-- 123
	'generated maps #98',	-- 124
	'generated maps #99',	-- 125
	'generated maps #100',	-- 126
	'generated maps #101',	-- 127
	'generated maps #102',	-- 128
	'generated maps #103',	-- 129
	'generated maps #104',	-- 130
	'generated maps #105',	-- 131
	'generated maps #106',	-- 132
	'generated maps #107',	-- 133
	'generated maps #108',	-- 134
	'generated maps #109',	-- 135
	'generated maps #110',	-- 136
	'generated maps #111',	-- 137
	'generated maps #112',	-- 138
	'generated maps #113',	-- 139
	'generated maps #114',	-- 140
	'generated maps #115',	-- 141
	'generated maps #116',	-- 142
	'generated maps #117',	-- 143
	'generated maps #118',	-- 144
	'generated maps #119',	-- 145
	'generated maps #120',	-- 146
	'generated maps #121',	-- 147
	'generated maps #122',	-- 148
	'generated maps #123',	-- 149
	'generated maps #124',	-- 150
	'generated maps #125',	-- 151
	'generated maps #126',	-- 152
	'generated maps #127',	-- 153
	'generated maps #128',	-- 154
	'generated maps #129',	-- 155
	'generated maps #130',	-- 156
	'generated maps #131',	-- 157
	'generated maps #132',	-- 158
	'generated maps #133',	-- 159
	'generated maps #134',	-- 160
	'generated maps #135',	-- 161
	'generated maps #136',	-- 162
	'generated maps #137',	-- 163
	'generated maps #138',	-- 164
	'generated maps #139',	-- 165
	'generated maps #140',	-- 166
	'generated maps #141',	-- 167
	'generated maps #142',	-- 168
	'generated maps #143',	-- 169
	'generated maps #144',	-- 170
	'generated maps #145',	-- 171
	'generated maps #146',	-- 172
	'generated maps #147',	-- 173
	'generated maps #148',	-- 174
	'generated maps #149',	-- 175
	'generated maps #150',	-- 176
	'generated maps #151',	-- 177
	'generated maps #152',	-- 178
	'generated maps #153',	-- 179
	'generated maps #154',	-- 180
	'generated maps #155',	-- 181
	'generated maps #156',	-- 182
	'generated maps #157',	-- 183
	'generated maps #158',	-- 184
	'generated maps #159',	-- 185
	'generated maps #160',	-- 186
	'generated maps #161',	-- 187
	'generated maps #162',	-- 188
	'generated maps #163',	-- 189
	'generated maps #164',	-- 190
	'generated maps #165',	-- 191
	'generated maps #166',	-- 192
	'generated maps #167',	-- 193
	'generated maps #168',	-- 194
	'generated maps #169',	-- 195
	'generated maps #170',	-- 196
	'generated maps #171',	-- 197
	'generated maps #172',	-- 198
	'generated maps #173',	-- 199
	'generated maps #174',	-- 200
	'generated maps #175',	-- 201
	'generated maps #176',	-- 202
	'generated maps #177',	-- 203
	'generated maps #178',	-- 204
	'generated maps #179',	-- 205
	'generated maps #180',	-- 206
	'generated maps #181',	-- 207
	'generated maps #182',	-- 208
	'generated maps #183',	-- 209
	'generated maps #184',	-- 210
	'generated maps #185',	-- 211
	'generated maps #186',	-- 212
	'generated maps #187',	-- 213
	'generated maps #188',	-- 214
	'generated maps #189',	-- 215
	'generated maps #190',	-- 216
	'generated maps #191',	-- 217
	'generated maps #192',	-- 218
	'generated maps #193',	-- 219
	'generated maps #194',	-- 220
	'generated maps #195',	-- 221
	'generated maps #196',	-- 222
	'generated maps #197',	-- 223
	'generated maps #198',	-- 224
	'generated maps #199',	-- 225
	'generated maps #200',	-- 226
	'generated maps #201',	-- 227
	'generated maps #202',	-- 228
	'generated maps #203',	-- 229
	'generated maps #204',	-- 230
	'generated maps #205',	-- 231
	'generated maps #206',	-- 232
	'generated maps #207',	-- 233
	'generated maps #208',	-- 234
	'generated maps #209',	-- 235
	'generated maps #210',	-- 236
	'generated maps #211',	-- 237
	'generated maps #212',	-- 238
	'generated maps #213',	-- 239
	'generated maps #214',	-- 240
	'generated maps #215',	-- 241
	'generated maps #216',	-- 242
	'generated maps #217',	-- 243
	'generated maps #218',	-- 244
	'generated maps #219',	-- 245
	'generated maps #220',	-- 246
	'generated maps #221',	-- 247
	'generated maps #222',	-- 248
	'generated maps #223',	-- 249
	'generated maps #224',	-- 250
	'generated maps #225',	-- 251
	'generated maps #226',	-- 252
	'generated maps #227',	-- 253
	'generated maps #228',	-- 254
	'generated maps #229',	-- 255
	'generated maps #230',	-- 256
	'generated maps #231',	-- 257
	'generated maps #232',	-- 258
	'generated maps #233',	-- 259
	'generated maps #234',	-- 260
	'generated maps #235',	-- 261
	'generated maps #236',	-- 262
	'generated maps #237',	-- 263
	'generated maps #238',	-- 264
	'generated maps #239',	-- 265
	'generated maps #240',	-- 266
	'generated maps #241',	-- 267
	'generated maps #242',	-- 268
	'generated maps #243',	-- 269
	'generated maps #244',	-- 270
	'generated maps #245',	-- 271
	'generated maps #246',	-- 272
	'generated maps #247',	-- 273
	'generated maps #248',	-- 274
	'generated maps #249',	-- 275
	'generated maps #250',	-- 276
	'generated maps #251',	-- 277
	'generated maps #252',	-- 278
	'generated maps #253',	-- 279
	'generated maps #254',	-- 280
	'generated maps #255',	-- 281
	'generated maps #256',	-- 282
	'generated maps #257',	-- 283
	'generated maps #258',	-- 284
	'generated maps #259',	-- 285
	'generated maps #260',	-- 286
	'generated maps #261',	-- 287
	'generated maps #262',	-- 288
	'generated maps #263',	-- 289
	'generated maps #264',	-- 290
	'generated maps #265',	-- 291
	'generated maps #266',	-- 292
	'generated maps #267',	-- 293
	'generated maps #268',	-- 294
	'generated maps #269',	-- 295
	'generated maps #270',	-- 296
	'generated maps #271',	-- 297
	'generated maps #272',	-- 298
	'generated maps #273',	-- 299
	'generated maps #274',	-- 300
	'generated maps #275',	-- 301
	'generated maps #276',	-- 302
	'generated maps #277',	-- 303
	'generated maps #278',	-- 304
	'generated maps #279',	-- 305
	'generated maps #280',	-- 306
	'generated maps #281',	-- 307
	'generated maps #282',	-- 308
	'generated maps #283',	-- 309
	'generated maps #284',	-- 310
	'generated maps #285',	-- 311
	'generated maps #286',	-- 312
	'generated maps #287',	-- 313
	'generated maps #288',	-- 314
	'generated maps #289',	-- 315
	'generated maps #290',	-- 316
	'generated maps #291',	-- 317
	'generated maps #292',	-- 318
	'generated maps #293',	-- 319
	'generated maps #294',	-- 320
	'generated maps #295',	-- 321
	'generated maps #296',	-- 322
	'generated maps #297',	-- 323
	'generated maps #298',	-- 324
	'generated maps #299',	-- 325
	'generated maps #300',	-- 326
	'generated maps #301',	-- 327
	'generated maps #302',	-- 328
	'generated maps #303',	-- 329
	'generated maps #304',	-- 330
	'generated maps #305',	-- 331
	'generated maps #306',	-- 332
	'generated maps #307',	-- 333
	'generated maps #308',	-- 334
	'generated maps #309',	-- 335
	'generated maps #310',	-- 336
	'generated maps #311',	-- 337
	'generated maps #312',	-- 338
	'generated maps #313',	-- 339
	'generated maps #314',	-- 340
	'generated maps #315',	-- 341
	'generated maps #316',	-- 342
	'generated maps #317',	-- 343
	'generated maps #318',	-- 344
	'generated maps #319',	-- 345
	'generated maps #320',	-- 346
	'generated maps #321',	-- 347
	'generated maps #322',	-- 348
	'generated maps #323',	-- 349
	'generated maps #324',	-- 350
	'generated maps #325',	-- 351
	'generated maps #326',	-- 352
	'generated maps #327',	-- 353
	'generated maps #328',	-- 354
	'generated maps #329',	-- 355
	'generated maps #330',	-- 356
	'generated maps #331',	-- 357
	'generated maps #332',	-- 358
	'generated maps #333',	-- 359
	'generated maps #334',	-- 360
	'generated maps #335',	-- 361
	'generated maps #336',	-- 362
	'generated maps #337',	-- 363
	'generated maps #338',	-- 364
	'generated maps #339',	-- 365
	'generated maps #340',	-- 366
	'generated maps #341',	-- 367
	'generated maps #342',	-- 368
	'generated maps #343',	-- 369
	'generated maps #344',	-- 370
	'generated maps #345',	-- 371
	'generated maps #346',	-- 372
	'generated maps #347',	-- 373
	'generated maps #348',	-- 374
	'generated maps #349',	-- 375
	'generated maps #350',	-- 376
	'generated maps #351',	-- 377
	'generated maps #352',	-- 378
	'generated maps #353',	-- 379
	'generated maps #354',	-- 380
	'generated maps #355',	-- 381
	'generated maps #356',	-- 382
	'generated maps #357',	-- 383
	'generated maps #358',	-- 384
	'generated maps #359',	-- 385
	'generated maps #360',	-- 386
	'generated maps #361',	-- 387
	'generated maps #362',	-- 388
	'generated maps #363',	-- 389
	'generated maps #364',	-- 390
	'generated maps #365',	-- 391
	'generated maps #366',	-- 392
	'generated maps #367',	-- 393
	'generated maps #368',	-- 394
	'generated maps #369',	-- 395
	'generated maps #370',	-- 396
	'generated maps #371',	-- 397
	'generated maps #372',	-- 398
	'generated maps #373',	-- 399
	'generated maps #374',	-- 400
	'generated maps #375',	-- 401
	'generated maps #376',	-- 402
	'generated maps #377',	-- 403
	'generated maps #378',	-- 404
	'generated maps #379',	-- 405
	'generated maps #380',	-- 406
	'generated maps #381',	-- 407
	'generated maps #382',	-- 408
	'generated maps #383',	-- 409
	'generated maps #384',	-- 410
	'generated maps #385',	-- 411
	'generated maps #386',	-- 412
	'generated maps #387',	-- 413
	'generated maps #388',	-- 414
	'generated maps #389',	-- 415
	'generated maps #390',	-- 416
	'generated maps #391',	-- 417
	'generated maps #392',	-- 418
	'generated maps #393',	-- 419
	'generated maps #394',	-- 420
	'generated maps #395',	-- 421
	'generated maps #396',	-- 422
	'generated maps #397',	-- 423
	'generated maps #398',	-- 424
	'generated maps #399',	-- 425
	'generated maps #400',	-- 426
	'generated maps #401',	-- 427
	'generated maps #402',	-- 428
	'generated maps #403',	-- 429
	'generated maps #404',	-- 430
	'generated maps #405',	-- 431
	'generated maps #406',	-- 432
	'generated maps #407',	-- 433
	'generated maps #408',	-- 434
	'generated maps #409',	-- 435
	'generated maps #410',	-- 436
	'generated maps #411',	-- 437
	'generated maps #412',	-- 438
	'generated maps #413',	-- 439
	'generated maps #414',	-- 440
	'generated maps #415',	-- 441
}
voxelmapIndexForName = table.map(voxelmapNameForIndex, |name, i| (i, name)):setmetatable(nil)
