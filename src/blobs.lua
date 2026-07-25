-- TODO this is data-blobs, maybe I should put all the other blobs in here as well?

local tilemapBlobNameForIndex = {
	[0] = 'World of Balance',
	'World of Ruin',		-- 1
}
local tilemapBlobIndexForName = table.map(tilemapBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- used by the game and by scripts/getblobs.rua
local dataBlobNameForIndex = {
	[0] = 'monsters',			-- NO LONGER USED
	'monsterItems',				-- NO LONGER USED
	'monsterSpells',			-- NO LONGER USED
	'monsterSketches',			-- NO LONGER USED
	'monsterRages',				-- NO LONGER USED
	'monsterNames',				-- NO LONGER USED
	'monsterAttackNames',		-- NO LONGER USED
	'monsterMetamorphSets',		-- NO LONGER USED

	'items',					-- NO LONGER USED
	'colosseumInfo',			-- NO LONGER USED
	'itemNames',				-- NO LONGER USED
	'spellEsperDanceNames',		-- NO LONGER USED
	'spells',					-- NO LONGER USED

	'characterNames',	-- 13
	'characterStats',
	'skillMenuNames',
	'swdtechNames',			-- NO LONGER USED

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
local dataBlobIndexForName = table.map(dataBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

local mesh3DNameForIndex = table{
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
local mesh3DIndexForName = table.map(mesh3DNameForIndex, |name, i| (i, name)):setmetatable(nil)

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
	'Vehicles',				-- 31 .. chocobo, magitek, raft
	'Narshe Cliff Background',	-- 32
	'Narshe Mines',			-- 33
	'Narshe Animations',	-- 34	steam, smoke, gears

	-- generated from scripts/build-all-prelim-voxelmaps.lua ...

	'generated maps #0',	-- 35
	'generated maps #1',	-- 36
	'generated maps #2',	-- 37
	'generated maps #3',	-- 38
	'generated maps #4',	-- 39
	'generated maps #5',	-- 40
	'generated maps #6',	-- 41
	'generated maps #7',	-- 42
	'generated maps #8',	-- 43
	'generated maps #9',	-- 44
	'generated maps #10',	-- 45
	'generated maps #11',	-- 46
	'generated maps #12',	-- 47
	'generated maps #13',	-- 48
	'generated maps #14',	-- 49
	'generated maps #15',	-- 50
	'generated maps #16',	-- 51
	'generated maps #17',	-- 52
	'generated maps #18',	-- 53
	'generated maps #19',	-- 54
	'generated maps #20',	-- 55
	'generated maps #21',	-- 56
	'generated maps #22',	-- 57
	'generated maps #23',	-- 58
	'generated maps #24',	-- 59
	'generated maps #25',	-- 60
	'generated maps #26',	-- 61
	'generated maps #27',	-- 62
	'generated maps #28',	-- 63
	'generated maps #29',	-- 64
	'generated maps #30',	-- 65
	'generated maps #31',	-- 66
	'generated maps #32',	-- 67
	'generated maps #33',	-- 68
	'generated maps #34',	-- 69
	'generated maps #35',	-- 70
	'generated maps #36',	-- 71
	'generated maps #37',	-- 72
	'generated maps #38',	-- 73
	'generated maps #39',	-- 74
	'generated maps #40',	-- 75
	'generated maps #41',	-- 76
	'generated maps #42',	-- 77
	'generated maps #43',	-- 78
	'generated maps #44',	-- 79
	'generated maps #45',	-- 80
	'generated maps #46',	-- 81
	'generated maps #47',	-- 82
	'generated maps #48',	-- 83
	'generated maps #49',	-- 84
	'generated maps #50',	-- 85
	'generated maps #51',	-- 86
	'generated maps #52',	-- 87
	'generated maps #53',	-- 88
	'generated maps #54',	-- 89
	'generated maps #55',	-- 90
	'generated maps #56',	-- 91
	'generated maps #57',	-- 92
	'generated maps #58',	-- 93
	'generated maps #59',	-- 94
	'generated maps #60',	-- 95
	'generated maps #61',	-- 96
	'generated maps #62',	-- 97
	'generated maps #63',	-- 98
	'generated maps #64',	-- 99
	'generated maps #65',	-- 100
	'generated maps #66',	-- 101
	'generated maps #67',	-- 102
	'generated maps #68',	-- 103
	'generated maps #69',	-- 104
	'generated maps #70',	-- 105
	'generated maps #71',	-- 106
	'generated maps #72',	-- 107
	'generated maps #73',	-- 108
	'generated maps #74',	-- 109
	'generated maps #75',	-- 110
	'generated maps #76',	-- 111
	'generated maps #77',	-- 112
	'generated maps #78',	-- 113
	'generated maps #79',	-- 114
	'generated maps #80',	-- 115
	'generated maps #81',	-- 116
	'generated maps #82',	-- 117
	'generated maps #83',	-- 118
	'generated maps #84',	-- 119
	'generated maps #85',	-- 120
	'generated maps #86',	-- 121
	'generated maps #87',	-- 122
	'generated maps #88',	-- 123
	'generated maps #89',	-- 124
	'generated maps #90',	-- 125
	'generated maps #91',	-- 126
	'generated maps #92',	-- 127
	'generated maps #93',	-- 128
	'generated maps #94',	-- 129
	'generated maps #95',	-- 130
	'generated maps #96',	-- 131
	'generated maps #97',	-- 132
	'generated maps #98',	-- 133
	'generated maps #99',	-- 134
	'generated maps #100',	-- 135
	'generated maps #101',	-- 136
	'generated maps #102',	-- 137
	'generated maps #103',	-- 138
	'generated maps #104',	-- 139
	'generated maps #105',	-- 140
	'generated maps #106',	-- 141
	'generated maps #107',	-- 142
	'generated maps #108',	-- 143
	'generated maps #109',	-- 144
	'generated maps #110',	-- 145
	'generated maps #111',	-- 146
	'generated maps #112',	-- 147
	'generated maps #113',	-- 148
	'generated maps #114',	-- 149
	'generated maps #115',	-- 150
	'generated maps #116',	-- 151
	'generated maps #117',	-- 152
	'generated maps #118',	-- 153
	'generated maps #119',	-- 154
	'generated maps #120',	-- 155
	'generated maps #121',	-- 156
	'generated maps #122',	-- 157
	'generated maps #123',	-- 158
	'generated maps #124',	-- 159
	'generated maps #125',	-- 160
	'generated maps #126',	-- 161
	'generated maps #127',	-- 162
	'generated maps #128',	-- 163
	'generated maps #129',	-- 164
	'generated maps #130',	-- 165
	'generated maps #131',	-- 166
	'generated maps #132',	-- 167
	'generated maps #133',	-- 168
	'generated maps #134',	-- 169
	'generated maps #135',	-- 170
	'generated maps #136',	-- 171
	'generated maps #137',	-- 172
	'generated maps #138',	-- 173
	'generated maps #139',	-- 174
	'generated maps #140',	-- 175
	'generated maps #141',	-- 176
	'generated maps #142',	-- 177
	'generated maps #143',	-- 178
	'generated maps #144',	-- 179
	'generated maps #145',	-- 180
	'generated maps #146',	-- 181
	'generated maps #147',	-- 182
	'generated maps #148',	-- 183
	'generated maps #149',	-- 184
	'generated maps #150',	-- 185
	'generated maps #151',	-- 186
	'generated maps #152',	-- 187
	'generated maps #153',	-- 188
	'generated maps #154',	-- 189
	'generated maps #155',	-- 190
	'generated maps #156',	-- 191
	'generated maps #157',	-- 192
	'generated maps #158',	-- 193
	'generated maps #159',	-- 194
	'generated maps #160',	-- 195
	'generated maps #161',	-- 196
	'generated maps #162',	-- 197
	'generated maps #163',	-- 198
	'generated maps #164',	-- 199
	'generated maps #165',	-- 200
	'generated maps #166',	-- 201
	'generated maps #167',	-- 202
	'generated maps #168',	-- 203
	'generated maps #169',	-- 204
	'generated maps #170',	-- 205
	'generated maps #171',	-- 206
	'generated maps #172',	-- 207
	'generated maps #173',	-- 208
	'generated maps #174',	-- 209
	'generated maps #175',	-- 210
	'generated maps #176',	-- 211
	'generated maps #177',	-- 212
	'generated maps #178',	-- 213
	'generated maps #179',	-- 214
	'generated maps #180',	-- 215
	'generated maps #181',	-- 216
	'generated maps #182',	-- 217
	'generated maps #183',	-- 218
	'generated maps #184',	-- 219
	'generated maps #185',	-- 220
	'generated maps #186',	-- 221
	'generated maps #187',	-- 222
	'generated maps #188',	-- 223
	'generated maps #189',	-- 224
	'generated maps #190',	-- 225
	'generated maps #191',	-- 226
	'generated maps #192',	-- 227
	'generated maps #193',	-- 228
	'generated maps #194',	-- 229
	'generated maps #195',	-- 230
	'generated maps #196',	-- 231
	'generated maps #197',	-- 232
	'generated maps #198',	-- 233
	'generated maps #199',	-- 234
	'generated maps #200',	-- 235
	'generated maps #201',	-- 236
	'generated maps #202',	-- 237
	'generated maps #203',	-- 238
	'generated maps #204',	-- 239
	'generated maps #205',	-- 240
	'generated maps #206',	-- 241
	'generated maps #207',	-- 242
	'generated maps #208',	-- 243
	'generated maps #209',	-- 244
	'generated maps #210',	-- 245
	'generated maps #211',	-- 246
	'generated maps #212',	-- 247
	'generated maps #213',	-- 248
	'generated maps #214',	-- 249
	'generated maps #215',	-- 250
	'generated maps #216',	-- 251
	'generated maps #217',	-- 252
	'generated maps #218',	-- 253
	'generated maps #219',	-- 254
	'generated maps #220',	-- 255
	'generated maps #221',	-- 256
	'generated maps #222',	-- 257
	'generated maps #223',	-- 258
	'generated maps #224',	-- 259
	'generated maps #225',	-- 260
	'generated maps #226',	-- 261
	'generated maps #227',	-- 262
	'generated maps #228',	-- 263
	'generated maps #229',	-- 264
	'generated maps #230',	-- 265
	'generated maps #231',	-- 266
	'generated maps #232',	-- 267
	'generated maps #233',	-- 268
	'generated maps #234',	-- 269
	'generated maps #235',	-- 270
	'generated maps #236',	-- 271
	'generated maps #237',	-- 272
	'generated maps #238',	-- 273
	'generated maps #239',	-- 274
	'generated maps #240',	-- 275
	'generated maps #241',	-- 276
	'generated maps #242',	-- 277
	'generated maps #243',	-- 278
	'generated maps #244',	-- 279
	'generated maps #245',	-- 280
	'generated maps #246',	-- 281
	'generated maps #247',	-- 282
	'generated maps #248',	-- 283
	'generated maps #249',	-- 284
	'generated maps #250',	-- 285
	'generated maps #251',	-- 286
	'generated maps #252',	-- 287
	'generated maps #253',	-- 288
	'generated maps #254',	-- 289
	'generated maps #255',	-- 290
	'generated maps #256',	-- 291
	'generated maps #257',	-- 292
	'generated maps #258',	-- 293
	'generated maps #259',	-- 294
	'generated maps #260',	-- 295
	'generated maps #261',	-- 296
	'generated maps #262',	-- 297
	'generated maps #263',	-- 298
	'generated maps #264',	-- 299
	'generated maps #265',	-- 300
	'generated maps #266',	-- 301
	'generated maps #267',	-- 302
	'generated maps #268',	-- 303
	'generated maps #269',	-- 304
	'generated maps #270',	-- 305
	'generated maps #271',	-- 306
	'generated maps #272',	-- 307
	'generated maps #273',	-- 308
	'generated maps #274',	-- 309
	'generated maps #275',	-- 310
	'generated maps #276',	-- 311
	'generated maps #277',	-- 312
	'generated maps #278',	-- 313
	'generated maps #279',	-- 314
	'generated maps #280',	-- 315
	'generated maps #281',	-- 316
	'generated maps #282',	-- 317
	'generated maps #283',	-- 318
	'generated maps #284',	-- 319
	'generated maps #285',	-- 320
	'generated maps #286',	-- 321
	'generated maps #287',	-- 322
	'generated maps #288',	-- 323
	'generated maps #289',	-- 324
	'generated maps #290',	-- 325
	'generated maps #291',	-- 326
	'generated maps #292',	-- 327
	'generated maps #293',	-- 328
	'generated maps #294',	-- 329
	'generated maps #295',	-- 330
	'generated maps #296',	-- 331
	'generated maps #297',	-- 332
	'generated maps #298',	-- 333
	'generated maps #299',	-- 334
	'generated maps #300',	-- 335
	'generated maps #301',	-- 336
	'generated maps #302',	-- 337
	'generated maps #303',	-- 338
	'generated maps #304',	-- 339
	'generated maps #305',	-- 340
	'generated maps #306',	-- 341
	'generated maps #307',	-- 342
	'generated maps #308',	-- 343
	'generated maps #309',	-- 344
	'generated maps #310',	-- 345
	'generated maps #311',	-- 346
	'generated maps #312',	-- 347
	'generated maps #313',	-- 348
	'generated maps #314',	-- 349
	'generated maps #315',	-- 350
	'generated maps #316',	-- 351
	'generated maps #317',	-- 352
	'generated maps #318',	-- 353
	'generated maps #319',	-- 354
	'generated maps #320',	-- 355
	'generated maps #321',	-- 356
	'generated maps #322',	-- 357
	'generated maps #323',	-- 358
	'generated maps #324',	-- 359
	'generated maps #325',	-- 360
	'generated maps #326',	-- 361
	'generated maps #327',	-- 362
	'generated maps #328',	-- 363
	'generated maps #329',	-- 364
	'generated maps #330',	-- 365
	'generated maps #331',	-- 366
	'generated maps #332',	-- 367
	'generated maps #333',	-- 368
	'generated maps #334',	-- 369
	'generated maps #335',	-- 370
	'generated maps #336',	-- 371
	'generated maps #337',	-- 372
	'generated maps #338',	-- 373
	'generated maps #339',	-- 374
	'generated maps #340',	-- 375
	'generated maps #341',	-- 376
	'generated maps #342',	-- 377
	'generated maps #343',	-- 378
	'generated maps #344',	-- 379
	'generated maps #345',	-- 380
	'generated maps #346',	-- 381
	'generated maps #347',	-- 382
	'generated maps #348',	-- 383
	'generated maps #349',	-- 384
	'generated maps #350',	-- 385
	'generated maps #351',	-- 386
	'generated maps #352',	-- 387
	'generated maps #353',	-- 388
	'generated maps #354',	-- 389
	'generated maps #355',	-- 390
	'generated maps #356',	-- 391
	'generated maps #357',	-- 392
	'generated maps #358',	-- 393
	'generated maps #359',	-- 394
	'generated maps #360',	-- 395
	'generated maps #361',	-- 396
	'generated maps #362',	-- 397
	'generated maps #363',	-- 398
	'generated maps #364',	-- 399
	'generated maps #365',	-- 400
	'generated maps #366',	-- 401
	'generated maps #367',	-- 402
	'generated maps #368',	-- 403
	'generated maps #369',	-- 404
	'generated maps #370',	-- 405
	'generated maps #371',	-- 406
	'generated maps #372',	-- 407
	'generated maps #373',	-- 408
	'generated maps #374',	-- 409
	'generated maps #375',	-- 410
	'generated maps #376',	-- 411
	'generated maps #377',	-- 412
	'generated maps #378',	-- 413
	'generated maps #379',	-- 414
	'generated maps #380',	-- 415
	'generated maps #381',	-- 416
	'generated maps #382',	-- 417
	'generated maps #383',	-- 418
	'generated maps #384',	-- 419
	'generated maps #385',	-- 420
	'generated maps #386',	-- 421
	'generated maps #387',	-- 422
	'generated maps #388',	-- 423
	'generated maps #389',	-- 424
	'generated maps #390',	-- 425
	'generated maps #391',	-- 426
	'generated maps #392',	-- 427
	'generated maps #393',	-- 428
	'generated maps #394',	-- 429
	'generated maps #395',	-- 430
	'generated maps #396',	-- 431
	'generated maps #397',	-- 432
	'generated maps #398',	-- 433
	'generated maps #399',	-- 434
	'generated maps #400',	-- 435
	'generated maps #401',	-- 436
	'generated maps #402',	-- 437
	'generated maps #403',	-- 438
	'generated maps #404',	-- 439
	'generated maps #405',	-- 440
	'generated maps #406',	-- 441
	'generated maps #407',	-- 442
	'generated maps #408',	-- 443
	'generated maps #409',	-- 444
	'generated maps #410',	-- 445
	'generated maps #411',	-- 446
	'generated maps #412',	-- 447
	'generated maps #413',	-- 448
	'generated maps #414',	-- 449
}
local sheetBlobIndexForName = table.map(sheetBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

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

	'Vehicles',					-- 13 .. chocobo, magitek, raft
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
	'generated maps #0',		-- 41
	'generated maps #1',		-- 42
	'generated maps #2',		-- 43
	'generated maps #3',		-- 44
	'generated maps #4',		-- 45
	'generated maps #5',		-- 46
	'generated maps #6',		-- 47
	'generated maps #7',		-- 48
	'generated maps #8',		-- 49
	'generated maps #9',		-- 50
	'generated maps #10',		-- 51
	'generated maps #11',		-- 52
	'generated maps #12',		-- 53
	'generated maps #13',		-- 54
	'generated maps #14',		-- 55
	'generated maps #15',		-- 56
	'generated maps #16',		-- 57
	'generated maps #17',		-- 58
	'generated maps #18',		-- 59
	'generated maps #19',		-- 60
	'generated maps #20',		-- 61
	'generated maps #21',		-- 62
	'generated maps #22',		-- 63
	'generated maps #23',		-- 64
	'generated world',			-- 65
	'generated airship',		-- 66
	'generated serpent trench',	-- 67
}
local paletteBlobIndexForName = table.map(paletteBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- voxelmap name for key
local voxelmapNameForIndex = {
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
	"Colosseum",					-- 27

	-- generated with scripts/build-all-prelim-voxelmaps.lua

	'generated maps #0',	-- 28
	'generated maps #1',	-- 29
	'generated maps #2',	-- 30
	'generated maps #3',	-- 31
	'generated maps #4',	-- 32
	'generated maps #5',	-- 33
	'generated maps #6',	-- 34
	'generated maps #7',	-- 35
	'generated maps #8',	-- 36
	'generated maps #9',	-- 37
	'generated maps #10',	-- 38
	'generated maps #11',	-- 39
	'generated maps #12',	-- 40
	'generated maps #13',	-- 41
	'generated maps #14',	-- 42
	'generated maps #15',	-- 43
	'generated maps #16',	-- 44
	'generated maps #17',	-- 45
	'generated maps #18',	-- 46
	'generated maps #19',	-- 47
	'generated maps #20',	-- 48
	'generated maps #21',	-- 49
	'generated maps #22',	-- 50
	'generated maps #23',	-- 51
	'generated maps #24',	-- 52
	'generated maps #25',	-- 53
	'generated maps #26',	-- 54
	'generated maps #27',	-- 55
	'generated maps #28',	-- 56
	'generated maps #29',	-- 57
	'generated maps #30',	-- 58
	'generated maps #31',	-- 59
	'generated maps #32',	-- 60
	'generated maps #33',	-- 61
	'generated maps #34',	-- 62
	'generated maps #35',	-- 63
	'generated maps #36',	-- 64
	'generated maps #37',	-- 65
	'generated maps #38',	-- 66
	'generated maps #39',	-- 67
	'generated maps #40',	-- 68
	'generated maps #41',	-- 69
	'generated maps #42',	-- 70
	'generated maps #43',	-- 71
	'generated maps #44',	-- 72
	'generated maps #45',	-- 73
	'generated maps #46',	-- 74
	'generated maps #47',	-- 75
	'generated maps #48',	-- 76
	'generated maps #49',	-- 77
	'generated maps #50',	-- 78
	'generated maps #51',	-- 79
	'generated maps #52',	-- 80
	'generated maps #53',	-- 81
	'generated maps #54',	-- 82
	'generated maps #55',	-- 83
	'generated maps #56',	-- 84
	'generated maps #57',	-- 85
	'generated maps #58',	-- 86
	'generated maps #59',	-- 87
	'generated maps #60',	-- 88
	'generated maps #61',	-- 89
	'generated maps #62',	-- 90
	'generated maps #63',	-- 91
	'generated maps #64',	-- 92
	'generated maps #65',	-- 93
	'generated maps #66',	-- 94
	'generated maps #67',	-- 95
	'generated maps #68',	-- 96
	'generated maps #69',	-- 97
	'generated maps #70',	-- 98
	'generated maps #71',	-- 99
	'generated maps #72',	-- 100
	'generated maps #73',	-- 101
	'generated maps #74',	-- 102
	'generated maps #75',	-- 103
	'generated maps #76',	-- 104
	'generated maps #77',	-- 105
	'generated maps #78',	-- 106
	'generated maps #79',	-- 107
	'generated maps #80',	-- 108
	'generated maps #81',	-- 109
	'generated maps #82',	-- 110
	'generated maps #83',	-- 111
	'generated maps #84',	-- 112
	'generated maps #85',	-- 113
	'generated maps #86',	-- 114
	'generated maps #87',	-- 115
	'generated maps #88',	-- 116
	'generated maps #89',	-- 117
	'generated maps #90',	-- 118
	'generated maps #91',	-- 119
	'generated maps #92',	-- 120
	'generated maps #93',	-- 121
	'generated maps #94',	-- 122
	'generated maps #95',	-- 123
	'generated maps #96',	-- 124
	'generated maps #97',	-- 125
	'generated maps #98',	-- 126
	'generated maps #99',	-- 127
	'generated maps #100',	-- 128
	'generated maps #101',	-- 129
	'generated maps #102',	-- 130
	'generated maps #103',	-- 131
	'generated maps #104',	-- 132
	'generated maps #105',	-- 133
	'generated maps #106',	-- 134
	'generated maps #107',	-- 135
	'generated maps #108',	-- 136
	'generated maps #109',	-- 137
	'generated maps #110',	-- 138
	'generated maps #111',	-- 139
	'generated maps #112',	-- 140
	'generated maps #113',	-- 141
	'generated maps #114',	-- 142
	'generated maps #115',	-- 143
	'generated maps #116',	-- 144
	'generated maps #117',	-- 145
	'generated maps #118',	-- 146
	'generated maps #119',	-- 147
	'generated maps #120',	-- 148
	'generated maps #121',	-- 149
	'generated maps #122',	-- 150
	'generated maps #123',	-- 151
	'generated maps #124',	-- 152
	'generated maps #125',	-- 153
	'generated maps #126',	-- 154
	'generated maps #127',	-- 155
	'generated maps #128',	-- 156
	'generated maps #129',	-- 157
	'generated maps #130',	-- 158
	'generated maps #131',	-- 159
	'generated maps #132',	-- 160
	'generated maps #133',	-- 161
	'generated maps #134',	-- 162
	'generated maps #135',	-- 163
	'generated maps #136',	-- 164
	'generated maps #137',	-- 165
	'generated maps #138',	-- 166
	'generated maps #139',	-- 167
	'generated maps #140',	-- 168
	'generated maps #141',	-- 169
	'generated maps #142',	-- 170
	'generated maps #143',	-- 171
	'generated maps #144',	-- 172
	'generated maps #145',	-- 173
	'generated maps #146',	-- 174
	'generated maps #147',	-- 175
	'generated maps #148',	-- 176
	'generated maps #149',	-- 177
	'generated maps #150',	-- 178
	'generated maps #151',	-- 179
	'generated maps #152',	-- 180
	'generated maps #153',	-- 181
	'generated maps #154',	-- 182
	'generated maps #155',	-- 183
	'generated maps #156',	-- 184
	'generated maps #157',	-- 185
	'generated maps #158',	-- 186
	'generated maps #159',	-- 187
	'generated maps #160',	-- 188
	'generated maps #161',	-- 189
	'generated maps #162',	-- 190
	'generated maps #163',	-- 191
	'generated maps #164',	-- 192
	'generated maps #165',	-- 193
	'generated maps #166',	-- 194
	'generated maps #167',	-- 195
	'generated maps #168',	-- 196
	'generated maps #169',	-- 197
	'generated maps #170',	-- 198
	'generated maps #171',	-- 199
	'generated maps #172',	-- 200
	'generated maps #173',	-- 201
	'generated maps #174',	-- 202
	'generated maps #175',	-- 203
	'generated maps #176',	-- 204
	'generated maps #177',	-- 205
	'generated maps #178',	-- 206
	'generated maps #179',	-- 207
	'generated maps #180',	-- 208
	'generated maps #181',	-- 209
	'generated maps #182',	-- 210
	'generated maps #183',	-- 211
	'generated maps #184',	-- 212
	'generated maps #185',	-- 213
	'generated maps #186',	-- 214
	'generated maps #187',	-- 215
	'generated maps #188',	-- 216
	'generated maps #189',	-- 217
	'generated maps #190',	-- 218
	'generated maps #191',	-- 219
	'generated maps #192',	-- 220
	'generated maps #193',	-- 221
	'generated maps #194',	-- 222
	'generated maps #195',	-- 223
	'generated maps #196',	-- 224
	'generated maps #197',	-- 225
	'generated maps #198',	-- 226
	'generated maps #199',	-- 227
	'generated maps #200',	-- 228
	'generated maps #201',	-- 229
	'generated maps #202',	-- 230
	'generated maps #203',	-- 231
	'generated maps #204',	-- 232
	'generated maps #205',	-- 233
	'generated maps #206',	-- 234
	'generated maps #207',	-- 235
	'generated maps #208',	-- 236
	'generated maps #209',	-- 237
	'generated maps #210',	-- 238
	'generated maps #211',	-- 239
	'generated maps #212',	-- 240
	'generated maps #213',	-- 241
	'generated maps #214',	-- 242
	'generated maps #215',	-- 243
	'generated maps #216',	-- 244
	'generated maps #217',	-- 245
	'generated maps #218',	-- 246
	'generated maps #219',	-- 247
	'generated maps #220',	-- 248
	'generated maps #221',	-- 249
	'generated maps #222',	-- 250
	'generated maps #223',	-- 251
	'generated maps #224',	-- 252
	'generated maps #225',	-- 253
	'generated maps #226',	-- 254
	'generated maps #227',	-- 255
	'generated maps #228',	-- 256
	'generated maps #229',	-- 257
	'generated maps #230',	-- 258
	'generated maps #231',	-- 259
	'generated maps #232',	-- 260
	'generated maps #233',	-- 261
	'generated maps #234',	-- 262
	'generated maps #235',	-- 263
	'generated maps #236',	-- 264
	'generated maps #237',	-- 265
	'generated maps #238',	-- 266
	'generated maps #239',	-- 267
	'generated maps #240',	-- 268
	'generated maps #241',	-- 269
	'generated maps #242',	-- 270
	'generated maps #243',	-- 271
	'generated maps #244',	-- 272
	'generated maps #245',	-- 273
	'generated maps #246',	-- 274
	'generated maps #247',	-- 275
	'generated maps #248',	-- 276
	'generated maps #249',	-- 277
	'generated maps #250',	-- 278
	'generated maps #251',	-- 279
	'generated maps #252',	-- 280
	'generated maps #253',	-- 281
	'generated maps #254',	-- 282
	'generated maps #255',	-- 283
	'generated maps #256',	-- 284
	'generated maps #257',	-- 285
	'generated maps #258',	-- 286
	'generated maps #259',	-- 287
	'generated maps #260',	-- 288
	'generated maps #261',	-- 289
	'generated maps #262',	-- 290
	'generated maps #263',	-- 291
	'generated maps #264',	-- 292
	'generated maps #265',	-- 293
	'generated maps #266',	-- 294
	'generated maps #267',	-- 295
	'generated maps #268',	-- 296
	'generated maps #269',	-- 297
	'generated maps #270',	-- 298
	'generated maps #271',	-- 299
	'generated maps #272',	-- 300
	'generated maps #273',	-- 301
	'generated maps #274',	-- 302
	'generated maps #275',	-- 303
	'generated maps #276',	-- 304
	'generated maps #277',	-- 305
	'generated maps #278',	-- 306
	'generated maps #279',	-- 307
	'generated maps #280',	-- 308
	'generated maps #281',	-- 309
	'generated maps #282',	-- 310
	'generated maps #283',	-- 311
	'generated maps #284',	-- 312
	'generated maps #285',	-- 313
	'generated maps #286',	-- 314
	'generated maps #287',	-- 315
	'generated maps #288',	-- 316
	'generated maps #289',	-- 317
	'generated maps #290',	-- 318
	'generated maps #291',	-- 319
	'generated maps #292',	-- 320
	'generated maps #293',	-- 321
	'generated maps #294',	-- 322
	'generated maps #295',	-- 323
	'generated maps #296',	-- 324
	'generated maps #297',	-- 325
	'generated maps #298',	-- 326
	'generated maps #299',	-- 327
	'generated maps #300',	-- 328
	'generated maps #301',	-- 329
	'generated maps #302',	-- 330
	'generated maps #303',	-- 331
	'generated maps #304',	-- 332
	'generated maps #305',	-- 333
	'generated maps #306',	-- 334
	'generated maps #307',	-- 335
	'generated maps #308',	-- 336
	'generated maps #309',	-- 337
	'generated maps #310',	-- 338
	'generated maps #311',	-- 339
	'generated maps #312',	-- 340
	'generated maps #313',	-- 341
	'generated maps #314',	-- 342
	'generated maps #315',	-- 343
	'generated maps #316',	-- 344
	'generated maps #317',	-- 345
	'generated maps #318',	-- 346
	'generated maps #319',	-- 347
	'generated maps #320',	-- 348
	'generated maps #321',	-- 349
	'generated maps #322',	-- 350
	'generated maps #323',	-- 351
	'generated maps #324',	-- 352
	'generated maps #325',	-- 353
	'generated maps #326',	-- 354
	'generated maps #327',	-- 355
	'generated maps #328',	-- 356
	'generated maps #329',	-- 357
	'generated maps #330',	-- 358
	'generated maps #331',	-- 359
	'generated maps #332',	-- 360
	'generated maps #333',	-- 361
	'generated maps #334',	-- 362
	'generated maps #335',	-- 363
	'generated maps #336',	-- 364
	'generated maps #337',	-- 365
	'generated maps #338',	-- 366
	'generated maps #339',	-- 367
	'generated maps #340',	-- 368
	'generated maps #341',	-- 369
	'generated maps #342',	-- 370
	'generated maps #343',	-- 371
	'generated maps #344',	-- 372
	'generated maps #345',	-- 373
	'generated maps #346',	-- 374
	'generated maps #347',	-- 375
	'generated maps #348',	-- 376
	'generated maps #349',	-- 377
	'generated maps #350',	-- 378
	'generated maps #351',	-- 379
	'generated maps #352',	-- 380
	'generated maps #353',	-- 381
	'generated maps #354',	-- 382
	'generated maps #355',	-- 383
	'generated maps #356',	-- 384
	'generated maps #357',	-- 385
	'generated maps #358',	-- 386
	'generated maps #359',	-- 387
	'generated maps #360',	-- 388
	'generated maps #361',	-- 389
	'generated maps #362',	-- 390
	'generated maps #363',	-- 391
	'generated maps #364',	-- 392
	'generated maps #365',	-- 393
	'generated maps #366',	-- 394
	'generated maps #367',	-- 395
	'generated maps #368',	-- 396
	'generated maps #369',	-- 397
	'generated maps #370',	-- 398
	'generated maps #371',	-- 399
	'generated maps #372',	-- 400
	'generated maps #373',	-- 401
	'generated maps #374',	-- 402
	'generated maps #375',	-- 403
	'generated maps #376',	-- 404
	'generated maps #377',	-- 405
	'generated maps #378',	-- 406
	'generated maps #379',	-- 407
	'generated maps #380',	-- 408
	'generated maps #381',	-- 409
	'generated maps #382',	-- 410
	'generated maps #383',	-- 411
	'generated maps #384',	-- 412
	'generated maps #385',	-- 413
	'generated maps #386',	-- 414
	'generated maps #387',	-- 415
	'generated maps #388',	-- 416
	'generated maps #389',	-- 417
	'generated maps #390',	-- 418
	'generated maps #391',	-- 419
	'generated maps #392',	-- 420
	'generated maps #393',	-- 421
	'generated maps #394',	-- 422
	'generated maps #395',	-- 423
	'generated maps #396',	-- 424
	'generated maps #397',	-- 425
	'generated maps #398',	-- 426
	'generated maps #399',	-- 427
	'generated maps #400',	-- 428
	'generated maps #401',	-- 429
	'generated maps #402',	-- 430
	'generated maps #403',	-- 431
	'generated maps #404',	-- 432
	'generated maps #405',	-- 433
	'generated maps #406',	-- 434
	'generated maps #407',	-- 435
	'generated maps #408',	-- 436
	'generated maps #409',	-- 437
	'generated maps #410',	-- 438
	'generated maps #411',	-- 439
	'generated maps #412',	-- 440
	'generated maps #413',	-- 441
	'generated maps #414',	-- 442
}
local voxelmapIndexForName = table.map(voxelmapNameForIndex, |name, i| (i, name)):setmetatable(nil)

return {
	tilemapBlobNameForIndex = tilemapBlobNameForIndex,
	tilemapBlobIndexForName = tilemapBlobIndexForName,
	dataBlobNameForIndex = dataBlobNameForIndex,
	dataBlobIndexForName = dataBlobIndexForName,
	mesh3DNameForIndex = mesh3DNameForIndex,
	mesh3DIndexForName = mesh3DIndexForName,
	sheetBlobNameForIndex = sheetBlobNameForIndex,
	sheetBlobIndexForName = sheetBlobIndexForName,
	paletteBlobIndexForName = paletteBlobIndexForName,
	voxelmapNameForIndex = voxelmapNameForIndex,
	voxelmapIndexForName = voxelmapIndexForName,
}
