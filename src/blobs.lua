-- TODO this is data-blobs, maybe I should put all the other blobs in here as well?

local tilemapBlobNameForIndex = {
--	[0] = 'World of Balance',
--	'World of Ruin',		-- 1

	-- generated with scripts/build-prelim-tilemaps.rua

	'generated tilemap map=0 z=0 layer=1',	-- 0
	'generated tilemap map=1 z=0 layer=1',	-- 1
	'generated tilemap map=2 z=0 layer=1',	-- 2
	'generated tilemap map=6 z=0 layer=2',	-- 3
	'generated tilemap map=6 z=0 layer=1',	-- 4
	'generated tilemap map=6 z=1 layer=1',	-- 5
	'generated tilemap map=7 z=0 layer=2',	-- 6
	'generated tilemap map=7 z=0 layer=1',	-- 7
	'generated tilemap map=7 z=1 layer=2',	-- 8
	'generated tilemap map=7 z=1 layer=1',	-- 9
	'generated tilemap map=8 z=0 layer=2',	-- 10
	'generated tilemap map=8 z=0 layer=1',	-- 11
	'generated tilemap map=8 z=1 layer=2',	-- 12
	'generated tilemap map=8 z=1 layer=1',	-- 13
	'generated tilemap map=10 z=0 layer=2',	-- 14
	'generated tilemap map=10 z=0 layer=1',	-- 15
	'generated tilemap map=10 z=1 layer=1',	-- 16
	'generated tilemap map=11 z=0 layer=2',	-- 17
	'generated tilemap map=11 z=0 layer=1',	-- 18
	'generated tilemap map=11 z=1 layer=1',	-- 19
	'generated tilemap map=12 z=0 layer=2',	-- 20
	'generated tilemap map=12 z=0 layer=1',	-- 21
	'generated tilemap map=12 z=1 layer=2',	-- 22
	'generated tilemap map=12 z=1 layer=1',	-- 23
	'generated tilemap map=13 z=0 layer=1',	-- 24
	'generated tilemap map=13 z=1 layer=1',	-- 25
	'generated tilemap map=14 z=0 layer=2',	-- 26
	'generated tilemap map=14 z=0 layer=1',	-- 27
	'generated tilemap map=14 z=1 layer=2',	-- 28
	'generated tilemap map=14 z=1 layer=1',	-- 29
	'generated tilemap map=15 z=0 layer=2',	-- 30
	'generated tilemap map=15 z=0 layer=1',	-- 31
	'generated tilemap map=15 z=1 layer=2',	-- 32
	'generated tilemap map=15 z=1 layer=1',	-- 33
	'generated tilemap map=16 z=0 layer=2',	-- 34
	'generated tilemap map=16 z=0 layer=1',	-- 35
	'generated tilemap map=16 z=1 layer=2',	-- 36
	'generated tilemap map=16 z=1 layer=1',	-- 37
	'generated tilemap map=17 z=0 layer=2',	-- 38
	'generated tilemap map=17 z=0 layer=1',	-- 39
	'generated tilemap map=17 z=1 layer=1',	-- 40
	'generated tilemap map=18 z=0 layer=2',	-- 41
	'generated tilemap map=18 z=0 layer=1',	-- 42
	'generated tilemap map=18 z=1 layer=1',	-- 43
	'generated tilemap map=19 z=0 layer=2',	-- 44
	'generated tilemap map=19 z=0 layer=1',	-- 45
	'generated tilemap map=19 z=1 layer=2',	-- 46
	'generated tilemap map=19 z=1 layer=1',	-- 47
	'generated tilemap map=20 z=0 layer=2',	-- 48
	'generated tilemap map=20 z=0 layer=1',	-- 49
	'generated tilemap map=20 z=1 layer=2',	-- 50
	'generated tilemap map=20 z=1 layer=1',	-- 51
	'generated tilemap map=21 z=0 layer=2',	-- 52
	'generated tilemap map=21 z=0 layer=1',	-- 53
	'generated tilemap map=21 z=1 layer=2',	-- 54
	'generated tilemap map=21 z=1 layer=1',	-- 55
	'generated tilemap map=22 z=0 layer=2',	-- 56
	'generated tilemap map=22 z=0 layer=1',	-- 57
	'generated tilemap map=22 z=1 layer=2',	-- 58
	'generated tilemap map=22 z=1 layer=1',	-- 59
	'generated tilemap map=23 z=0 layer=2',	-- 60
	'generated tilemap map=23 z=0 layer=1',	-- 61
	'generated tilemap map=23 z=1 layer=1',	-- 62
	'generated tilemap map=24 z=0 layer=2',	-- 63
	'generated tilemap map=24 z=0 layer=1',	-- 64
	'generated tilemap map=24 z=1 layer=2',	-- 65
	'generated tilemap map=24 z=1 layer=1',	-- 66
	'generated tilemap map=25 z=0 layer=2',	-- 67
	'generated tilemap map=25 z=0 layer=1',	-- 68
	'generated tilemap map=25 z=1 layer=2',	-- 69
	'generated tilemap map=25 z=1 layer=1',	-- 70
	'generated tilemap map=26 z=0 layer=2',	-- 71
	'generated tilemap map=26 z=0 layer=1',	-- 72
	'generated tilemap map=26 z=1 layer=2',	-- 73
	'generated tilemap map=26 z=1 layer=1',	-- 74
	'generated tilemap map=27 z=0 layer=2',	-- 75
	'generated tilemap map=27 z=0 layer=1',	-- 76
	'generated tilemap map=27 z=1 layer=2',	-- 77
	'generated tilemap map=27 z=1 layer=1',	-- 78
	'generated tilemap map=28 z=0 layer=2',	-- 79
	'generated tilemap map=28 z=0 layer=1',	-- 80
	'generated tilemap map=28 z=1 layer=2',	-- 81
	'generated tilemap map=28 z=1 layer=1',	-- 82
	'generated tilemap map=29 z=0 layer=2',	-- 83
	'generated tilemap map=29 z=0 layer=1',	-- 84
	'generated tilemap map=29 z=1 layer=2',	-- 85
	'generated tilemap map=29 z=1 layer=1',	-- 86
	'generated tilemap map=30 z=0 layer=2',	-- 87
	'generated tilemap map=30 z=0 layer=1',	-- 88
	'generated tilemap map=30 z=1 layer=2',	-- 89
	'generated tilemap map=30 z=1 layer=1',	-- 90
	'generated tilemap map=31 z=0 layer=2',	-- 91
	'generated tilemap map=31 z=0 layer=1',	-- 92
	'generated tilemap map=31 z=1 layer=2',	-- 93
	'generated tilemap map=31 z=1 layer=1',	-- 94
	'generated tilemap map=32 z=0 layer=2',	-- 95
	'generated tilemap map=32 z=0 layer=1',	-- 96
	'generated tilemap map=32 z=1 layer=2',	-- 97
	'generated tilemap map=32 z=1 layer=1',	-- 98
	'generated tilemap map=33 z=0 layer=2',	-- 99
	'generated tilemap map=33 z=0 layer=1',	-- 100
	'generated tilemap map=33 z=1 layer=2',	-- 101
	'generated tilemap map=33 z=1 layer=1',	-- 102
	'generated tilemap map=34 z=0 layer=2',	-- 103
	'generated tilemap map=34 z=0 layer=1',	-- 104
	'generated tilemap map=34 z=1 layer=2',	-- 105
	'generated tilemap map=34 z=1 layer=1',	-- 106
	'generated tilemap map=35 z=0 layer=2',	-- 107
	'generated tilemap map=35 z=0 layer=1',	-- 108
	'generated tilemap map=35 z=1 layer=1',	-- 109
	'generated tilemap map=36 z=0 layer=2',	-- 110
	'generated tilemap map=36 z=0 layer=1',	-- 111
	'generated tilemap map=36 z=1 layer=2',	-- 112
	'generated tilemap map=36 z=1 layer=1',	-- 113
	'generated tilemap map=37 z=0 layer=2',	-- 114
	'generated tilemap map=37 z=0 layer=1',	-- 115
	'generated tilemap map=37 z=1 layer=2',	-- 116
	'generated tilemap map=37 z=1 layer=1',	-- 117
	'generated tilemap map=38 z=0 layer=2',	-- 118
	'generated tilemap map=38 z=0 layer=1',	-- 119
	'generated tilemap map=38 z=1 layer=2',	-- 120
	'generated tilemap map=38 z=1 layer=1',	-- 121
	'generated tilemap map=39 z=0 layer=2',	-- 122
	'generated tilemap map=39 z=0 layer=1',	-- 123
	'generated tilemap map=39 z=1 layer=2',	-- 124
	'generated tilemap map=39 z=1 layer=1',	-- 125
	'generated tilemap map=40 z=0 layer=2',	-- 126
	'generated tilemap map=40 z=0 layer=1',	-- 127
	'generated tilemap map=40 z=1 layer=2',	-- 128
	'generated tilemap map=40 z=1 layer=1',	-- 129
	'generated tilemap map=41 z=0 layer=2',	-- 130
	'generated tilemap map=41 z=0 layer=1',	-- 131
	'generated tilemap map=41 z=1 layer=2',	-- 132
	'generated tilemap map=41 z=1 layer=1',	-- 133
	'generated tilemap map=42 z=0 layer=2',	-- 134
	'generated tilemap map=42 z=0 layer=1',	-- 135
	'generated tilemap map=42 z=1 layer=2',	-- 136
	'generated tilemap map=42 z=1 layer=1',	-- 137
	'generated tilemap map=43 z=0 layer=2',	-- 138
	'generated tilemap map=43 z=0 layer=1',	-- 139
	'generated tilemap map=43 z=1 layer=2',	-- 140
	'generated tilemap map=43 z=1 layer=1',	-- 141
	'generated tilemap map=44 z=0 layer=2',	-- 142
	'generated tilemap map=44 z=0 layer=1',	-- 143
	'generated tilemap map=44 z=1 layer=2',	-- 144
	'generated tilemap map=44 z=1 layer=1',	-- 145
	'generated tilemap map=47 z=0 layer=2',	-- 146
	'generated tilemap map=47 z=0 layer=1',	-- 147
	'generated tilemap map=47 z=1 layer=2',	-- 148
	'generated tilemap map=47 z=1 layer=1',	-- 149
	'generated tilemap map=48 z=0 layer=2',	-- 150
	'generated tilemap map=48 z=0 layer=1',	-- 151
	'generated tilemap map=48 z=1 layer=2',	-- 152
	'generated tilemap map=48 z=1 layer=1',	-- 153
	'generated tilemap map=49 z=0 layer=2',	-- 154
	'generated tilemap map=49 z=0 layer=1',	-- 155
	'generated tilemap map=49 z=1 layer=2',	-- 156
	'generated tilemap map=49 z=1 layer=1',	-- 157
	'generated tilemap map=50 z=0 layer=2',	-- 158
	'generated tilemap map=50 z=0 layer=1',	-- 159
	'generated tilemap map=50 z=1 layer=2',	-- 160
	'generated tilemap map=50 z=1 layer=1',	-- 161
	'generated tilemap map=51 z=0 layer=2',	-- 162
	'generated tilemap map=51 z=0 layer=1',	-- 163
	'generated tilemap map=51 z=1 layer=2',	-- 164
	'generated tilemap map=51 z=1 layer=1',	-- 165
	'generated tilemap map=52 z=0 layer=2',	-- 166
	'generated tilemap map=52 z=0 layer=1',	-- 167
	'generated tilemap map=52 z=1 layer=2',	-- 168
	'generated tilemap map=52 z=1 layer=1',	-- 169
	'generated tilemap map=53 z=0 layer=2',	-- 170
	'generated tilemap map=53 z=0 layer=1',	-- 171
	'generated tilemap map=53 z=1 layer=2',	-- 172
	'generated tilemap map=53 z=1 layer=1',	-- 173
	'generated tilemap map=54 z=0 layer=2',	-- 174
	'generated tilemap map=54 z=0 layer=1',	-- 175
	'generated tilemap map=54 z=1 layer=2',	-- 176
	'generated tilemap map=54 z=1 layer=1',	-- 177
	'generated tilemap map=55 z=0 layer=2',	-- 178
	'generated tilemap map=55 z=0 layer=1',	-- 179
	'generated tilemap map=55 z=1 layer=2',	-- 180
	'generated tilemap map=55 z=1 layer=1',	-- 181
	'generated tilemap map=56 z=0 layer=1',	-- 182
	'generated tilemap map=57 z=0 layer=2',	-- 183
	'generated tilemap map=57 z=0 layer=1',	-- 184
	'generated tilemap map=57 z=1 layer=2',	-- 185
	'generated tilemap map=57 z=1 layer=1',	-- 186
	'generated tilemap map=58 z=0 layer=2',	-- 187
	'generated tilemap map=58 z=0 layer=1',	-- 188
	'generated tilemap map=58 z=1 layer=2',	-- 189
	'generated tilemap map=58 z=1 layer=1',	-- 190
	'generated tilemap map=59 z=0 layer=2',	-- 191
	'generated tilemap map=59 z=0 layer=1',	-- 192
	'generated tilemap map=59 z=1 layer=2',	-- 193
	'generated tilemap map=59 z=1 layer=1',	-- 194
	'generated tilemap map=60 z=0 layer=2',	-- 195
	'generated tilemap map=60 z=0 layer=1',	-- 196
	'generated tilemap map=60 z=1 layer=2',	-- 197
	'generated tilemap map=60 z=1 layer=1',	-- 198
	'generated tilemap map=61 z=0 layer=2',	-- 199
	'generated tilemap map=61 z=0 layer=1',	-- 200
	'generated tilemap map=61 z=1 layer=2',	-- 201
	'generated tilemap map=61 z=1 layer=1',	-- 202
	'generated tilemap map=62 z=0 layer=2',	-- 203
	'generated tilemap map=62 z=0 layer=1',	-- 204
	'generated tilemap map=62 z=1 layer=2',	-- 205
	'generated tilemap map=62 z=1 layer=1',	-- 206
	'generated tilemap map=63 z=0 layer=2',	-- 207
	'generated tilemap map=63 z=0 layer=1',	-- 208
	'generated tilemap map=63 z=1 layer=2',	-- 209
	'generated tilemap map=63 z=1 layer=1',	-- 210
	'generated tilemap map=64 z=0 layer=2',	-- 211
	'generated tilemap map=64 z=0 layer=1',	-- 212
	'generated tilemap map=64 z=1 layer=2',	-- 213
	'generated tilemap map=64 z=1 layer=1',	-- 214
	'generated tilemap map=65 z=0 layer=2',	-- 215
	'generated tilemap map=65 z=0 layer=1',	-- 216
	'generated tilemap map=65 z=1 layer=2',	-- 217
	'generated tilemap map=65 z=1 layer=1',	-- 218
	'generated tilemap map=66 z=0 layer=2',	-- 219
	'generated tilemap map=66 z=0 layer=1',	-- 220
	'generated tilemap map=66 z=1 layer=2',	-- 221
	'generated tilemap map=66 z=1 layer=1',	-- 222
	'generated tilemap map=67 z=0 layer=2',	-- 223
	'generated tilemap map=67 z=0 layer=1',	-- 224
	'generated tilemap map=67 z=1 layer=1',	-- 225
	'generated tilemap map=68 z=0 layer=2',	-- 226
	'generated tilemap map=68 z=0 layer=1',	-- 227
	'generated tilemap map=68 z=1 layer=2',	-- 228
	'generated tilemap map=68 z=1 layer=1',	-- 229
	'generated tilemap map=69 z=0 layer=2',	-- 230
	'generated tilemap map=69 z=0 layer=1',	-- 231
	'generated tilemap map=69 z=1 layer=2',	-- 232
	'generated tilemap map=69 z=1 layer=1',	-- 233
	'generated tilemap map=70 z=0 layer=2',	-- 234
	'generated tilemap map=70 z=0 layer=1',	-- 235
	'generated tilemap map=70 z=1 layer=2',	-- 236
	'generated tilemap map=70 z=1 layer=1',	-- 237
	'generated tilemap map=71 z=0 layer=2',	-- 238
	'generated tilemap map=71 z=0 layer=1',	-- 239
	'generated tilemap map=72 z=0 layer=2',	-- 240
	'generated tilemap map=72 z=0 layer=1',	-- 241
	'generated tilemap map=72 z=1 layer=2',	-- 242
	'generated tilemap map=72 z=1 layer=1',	-- 243
	'generated tilemap map=73 z=0 layer=2',	-- 244
	'generated tilemap map=73 z=0 layer=1',	-- 245
	'generated tilemap map=73 z=1 layer=2',	-- 246
	'generated tilemap map=73 z=1 layer=1',	-- 247
	'generated tilemap map=74 z=0 layer=2',	-- 248
	'generated tilemap map=74 z=0 layer=1',	-- 249
	'generated tilemap map=74 z=1 layer=2',	-- 250
	'generated tilemap map=74 z=1 layer=1',	-- 251
	'generated tilemap map=75 z=0 layer=2',	-- 252
	'generated tilemap map=75 z=0 layer=1',	-- 253
	'generated tilemap map=75 z=1 layer=2',	-- 254
	'generated tilemap map=75 z=1 layer=1',	-- 255
	'generated tilemap map=76 z=0 layer=2',	-- 256
	'generated tilemap map=76 z=0 layer=1',	-- 257
	'generated tilemap map=76 z=1 layer=2',	-- 258
	'generated tilemap map=76 z=1 layer=1',	-- 259
	'generated tilemap map=77 z=0 layer=2',	-- 260
	'generated tilemap map=77 z=0 layer=1',	-- 261
	'generated tilemap map=77 z=1 layer=2',	-- 262
	'generated tilemap map=77 z=1 layer=1',	-- 263
	'generated tilemap map=78 z=0 layer=2',	-- 264
	'generated tilemap map=78 z=0 layer=1',	-- 265
	'generated tilemap map=78 z=1 layer=2',	-- 266
	'generated tilemap map=78 z=1 layer=1',	-- 267
	'generated tilemap map=79 z=0 layer=2',	-- 268
	'generated tilemap map=79 z=0 layer=1',	-- 269
	'generated tilemap map=79 z=1 layer=2',	-- 270
	'generated tilemap map=79 z=1 layer=1',	-- 271
	'generated tilemap map=80 z=0 layer=2',	-- 272
	'generated tilemap map=80 z=0 layer=1',	-- 273
	'generated tilemap map=80 z=1 layer=2',	-- 274
	'generated tilemap map=80 z=1 layer=1',	-- 275
	'generated tilemap map=81 z=0 layer=2',	-- 276
	'generated tilemap map=81 z=0 layer=1',	-- 277
	'generated tilemap map=81 z=1 layer=2',	-- 278
	'generated tilemap map=81 z=1 layer=1',	-- 279
	'generated tilemap map=82 z=0 layer=2',	-- 280
	'generated tilemap map=82 z=0 layer=1',	-- 281
	'generated tilemap map=82 z=1 layer=2',	-- 282
	'generated tilemap map=82 z=1 layer=1',	-- 283
	'generated tilemap map=83 z=0 layer=2',	-- 284
	'generated tilemap map=83 z=0 layer=1',	-- 285
	'generated tilemap map=83 z=1 layer=2',	-- 286
	'generated tilemap map=83 z=1 layer=1',	-- 287
	'generated tilemap map=84 z=0 layer=2',	-- 288
	'generated tilemap map=84 z=0 layer=1',	-- 289
	'generated tilemap map=84 z=1 layer=2',	-- 290
	'generated tilemap map=84 z=1 layer=1',	-- 291
	'generated tilemap map=85 z=0 layer=2',	-- 292
	'generated tilemap map=85 z=0 layer=1',	-- 293
	'generated tilemap map=85 z=1 layer=2',	-- 294
	'generated tilemap map=85 z=1 layer=1',	-- 295
	'generated tilemap map=86 z=0 layer=2',	-- 296
	'generated tilemap map=86 z=0 layer=1',	-- 297
	'generated tilemap map=86 z=1 layer=2',	-- 298
	'generated tilemap map=86 z=1 layer=1',	-- 299
	'generated tilemap map=87 z=0 layer=2',	-- 300
	'generated tilemap map=87 z=0 layer=1',	-- 301
	'generated tilemap map=87 z=1 layer=2',	-- 302
	'generated tilemap map=87 z=1 layer=1',	-- 303
	'generated tilemap map=88 z=0 layer=2',	-- 304
	'generated tilemap map=88 z=0 layer=1',	-- 305
	'generated tilemap map=88 z=1 layer=2',	-- 306
	'generated tilemap map=88 z=1 layer=1',	-- 307
	'generated tilemap map=89 z=0 layer=2',	-- 308
	'generated tilemap map=89 z=0 layer=1',	-- 309
	'generated tilemap map=89 z=1 layer=2',	-- 310
	'generated tilemap map=89 z=1 layer=1',	-- 311
	'generated tilemap map=90 z=0 layer=2',	-- 312
	'generated tilemap map=90 z=0 layer=1',	-- 313
	'generated tilemap map=90 z=1 layer=2',	-- 314
	'generated tilemap map=90 z=1 layer=1',	-- 315
	'generated tilemap map=91 z=0 layer=2',	-- 316
	'generated tilemap map=91 z=0 layer=1',	-- 317
	'generated tilemap map=91 z=1 layer=2',	-- 318
	'generated tilemap map=91 z=1 layer=1',	-- 319
	'generated tilemap map=92 z=0 layer=2',	-- 320
	'generated tilemap map=92 z=0 layer=1',	-- 321
	'generated tilemap map=92 z=1 layer=2',	-- 322
	'generated tilemap map=92 z=1 layer=1',	-- 323
	'generated tilemap map=93 z=0 layer=2',	-- 324
	'generated tilemap map=93 z=0 layer=1',	-- 325
	'generated tilemap map=93 z=1 layer=2',	-- 326
	'generated tilemap map=93 z=1 layer=1',	-- 327
	'generated tilemap map=94 z=0 layer=2',	-- 328
	'generated tilemap map=94 z=0 layer=1',	-- 329
	'generated tilemap map=94 z=1 layer=2',	-- 330
	'generated tilemap map=94 z=1 layer=1',	-- 331
	'generated tilemap map=95 z=0 layer=2',	-- 332
	'generated tilemap map=95 z=0 layer=1',	-- 333
	'generated tilemap map=96 z=0 layer=2',	-- 334
	'generated tilemap map=96 z=0 layer=1',	-- 335
	'generated tilemap map=97 z=0 layer=2',	-- 336
	'generated tilemap map=97 z=0 layer=1',	-- 337
	'generated tilemap map=98 z=0 layer=2',	-- 338
	'generated tilemap map=98 z=0 layer=1',	-- 339
	'generated tilemap map=98 z=1 layer=2',	-- 340
	'generated tilemap map=99 z=0 layer=2',	-- 341
	'generated tilemap map=99 z=0 layer=1',	-- 342
	'generated tilemap map=100 z=0 layer=2',	-- 343
	'generated tilemap map=100 z=0 layer=1',	-- 344
	'generated tilemap map=100 z=1 layer=2',	-- 345
	'generated tilemap map=100 z=1 layer=1',	-- 346
	'generated tilemap map=101 z=0 layer=2',	-- 347
	'generated tilemap map=101 z=0 layer=1',	-- 348
	'generated tilemap map=102 z=0 layer=2',	-- 349
	'generated tilemap map=102 z=0 layer=1',	-- 350
	'generated tilemap map=103 z=0 layer=2',	-- 351
	'generated tilemap map=103 z=0 layer=1',	-- 352
	'generated tilemap map=103 z=1 layer=2',	-- 353
	'generated tilemap map=103 z=1 layer=1',	-- 354
	'generated tilemap map=104 z=0 layer=2',	-- 355
	'generated tilemap map=104 z=0 layer=1',	-- 356
	'generated tilemap map=104 z=1 layer=2',	-- 357
	'generated tilemap map=104 z=1 layer=1',	-- 358
	'generated tilemap map=105 z=0 layer=2',	-- 359
	'generated tilemap map=105 z=0 layer=1',	-- 360
	'generated tilemap map=105 z=1 layer=2',	-- 361
	'generated tilemap map=105 z=1 layer=1',	-- 362
	'generated tilemap map=106 z=0 layer=2',	-- 363
	'generated tilemap map=106 z=0 layer=1',	-- 364
	'generated tilemap map=106 z=1 layer=2',	-- 365
	'generated tilemap map=106 z=1 layer=1',	-- 366
	'generated tilemap map=107 z=0 layer=2',	-- 367
	'generated tilemap map=107 z=0 layer=1',	-- 368
	'generated tilemap map=107 z=1 layer=2',	-- 369
	'generated tilemap map=107 z=1 layer=1',	-- 370
	'generated tilemap map=108 z=0 layer=2',	-- 371
	'generated tilemap map=108 z=0 layer=1',	-- 372
	'generated tilemap map=109 z=0 layer=2',	-- 373
	'generated tilemap map=109 z=0 layer=1',	-- 374
	'generated tilemap map=109 z=1 layer=2',	-- 375
	'generated tilemap map=109 z=1 layer=1',	-- 376
	'generated tilemap map=110 z=0 layer=2',	-- 377
	'generated tilemap map=110 z=0 layer=1',	-- 378
	'generated tilemap map=110 z=1 layer=2',	-- 379
	'generated tilemap map=110 z=1 layer=1',	-- 380
	'generated tilemap map=111 z=0 layer=2',	-- 381
	'generated tilemap map=111 z=0 layer=1',	-- 382
	'generated tilemap map=111 z=1 layer=2',	-- 383
	'generated tilemap map=111 z=1 layer=1',	-- 384
	'generated tilemap map=112 z=0 layer=2',	-- 385
	'generated tilemap map=112 z=0 layer=1',	-- 386
	'generated tilemap map=112 z=1 layer=2',	-- 387
	'generated tilemap map=112 z=1 layer=1',	-- 388
	'generated tilemap map=113 z=0 layer=2',	-- 389
	'generated tilemap map=113 z=0 layer=1',	-- 390
	'generated tilemap map=113 z=1 layer=2',	-- 391
	'generated tilemap map=113 z=1 layer=1',	-- 392
	'generated tilemap map=114 z=0 layer=2',	-- 393
	'generated tilemap map=114 z=0 layer=1',	-- 394
	'generated tilemap map=114 z=1 layer=2',	-- 395
	'generated tilemap map=114 z=1 layer=1',	-- 396
	'generated tilemap map=115 z=0 layer=2',	-- 397
	'generated tilemap map=115 z=0 layer=1',	-- 398
	'generated tilemap map=115 z=1 layer=2',	-- 399
	'generated tilemap map=115 z=1 layer=1',	-- 400
	'generated tilemap map=116 z=0 layer=2',	-- 401
	'generated tilemap map=116 z=0 layer=1',	-- 402
	'generated tilemap map=116 z=1 layer=2',	-- 403
	'generated tilemap map=116 z=1 layer=1',	-- 404
	'generated tilemap map=117 z=0 layer=2',	-- 405
	'generated tilemap map=117 z=0 layer=1',	-- 406
	'generated tilemap map=117 z=1 layer=2',	-- 407
	'generated tilemap map=117 z=1 layer=1',	-- 408
	'generated tilemap map=118 z=0 layer=2',	-- 409
	'generated tilemap map=118 z=0 layer=1',	-- 410
	'generated tilemap map=118 z=1 layer=2',	-- 411
	'generated tilemap map=118 z=1 layer=1',	-- 412
	'generated tilemap map=119 z=0 layer=2',	-- 413
	'generated tilemap map=119 z=0 layer=1',	-- 414
	'generated tilemap map=119 z=1 layer=2',	-- 415
	'generated tilemap map=119 z=1 layer=1',	-- 416
	'generated tilemap map=120 z=0 layer=2',	-- 417
	'generated tilemap map=120 z=0 layer=1',	-- 418
	'generated tilemap map=120 z=1 layer=2',	-- 419
	'generated tilemap map=120 z=1 layer=1',	-- 420
	'generated tilemap map=121 z=0 layer=2',	-- 421
	'generated tilemap map=121 z=0 layer=1',	-- 422
	'generated tilemap map=121 z=1 layer=2',	-- 423
	'generated tilemap map=121 z=1 layer=1',	-- 424
	'generated tilemap map=122 z=0 layer=2',	-- 425
	'generated tilemap map=122 z=0 layer=1',	-- 426
	'generated tilemap map=122 z=1 layer=2',	-- 427
	'generated tilemap map=122 z=1 layer=1',	-- 428
	'generated tilemap map=123 z=0 layer=2',	-- 429
	'generated tilemap map=123 z=0 layer=1',	-- 430
	'generated tilemap map=123 z=1 layer=2',	-- 431
	'generated tilemap map=123 z=1 layer=1',	-- 432
	'generated tilemap map=124 z=0 layer=2',	-- 433
	'generated tilemap map=124 z=0 layer=1',	-- 434
	'generated tilemap map=124 z=1 layer=2',	-- 435
	'generated tilemap map=124 z=1 layer=1',	-- 436
	'generated tilemap map=125 z=0 layer=2',	-- 437
	'generated tilemap map=125 z=0 layer=1',	-- 438
	'generated tilemap map=125 z=1 layer=2',	-- 439
	'generated tilemap map=125 z=1 layer=1',	-- 440
	'generated tilemap map=126 z=0 layer=2',	-- 441
	'generated tilemap map=126 z=0 layer=1',	-- 442
	'generated tilemap map=126 z=1 layer=2',	-- 443
	'generated tilemap map=126 z=1 layer=1',	-- 444
	'generated tilemap map=127 z=0 layer=2',	-- 445
	'generated tilemap map=127 z=0 layer=1',	-- 446
	'generated tilemap map=127 z=1 layer=2',	-- 447
	'generated tilemap map=127 z=1 layer=1',	-- 448
	'generated tilemap map=128 z=0 layer=2',	-- 449
	'generated tilemap map=128 z=0 layer=1',	-- 450
	'generated tilemap map=128 z=1 layer=2',	-- 451
	'generated tilemap map=128 z=1 layer=1',	-- 452
	'generated tilemap map=129 z=0 layer=2',	-- 453
	'generated tilemap map=129 z=0 layer=1',	-- 454
	'generated tilemap map=130 z=0 layer=2',	-- 455
	'generated tilemap map=130 z=0 layer=1',	-- 456
	'generated tilemap map=130 z=1 layer=1',	-- 457
	'generated tilemap map=131 z=0 layer=2',	-- 458
	'generated tilemap map=131 z=0 layer=1',	-- 459
	'generated tilemap map=131 z=1 layer=2',	-- 460
	'generated tilemap map=131 z=1 layer=1',	-- 461
	'generated tilemap map=132 z=0 layer=2',	-- 462
	'generated tilemap map=132 z=0 layer=1',	-- 463
	'generated tilemap map=132 z=1 layer=1',	-- 464
	'generated tilemap map=133 z=0 layer=2',	-- 465
	'generated tilemap map=133 z=0 layer=1',	-- 466
	'generated tilemap map=133 z=1 layer=1',	-- 467
	'generated tilemap map=134 z=0 layer=2',	-- 468
	'generated tilemap map=134 z=0 layer=1',	-- 469
	'generated tilemap map=134 z=1 layer=1',	-- 470
	'generated tilemap map=135 z=0 layer=2',	-- 471
	'generated tilemap map=135 z=0 layer=1',	-- 472
	'generated tilemap map=135 z=1 layer=1',	-- 473
	'generated tilemap map=136 z=0 layer=2',	-- 474
	'generated tilemap map=136 z=0 layer=1',	-- 475
	'generated tilemap map=137 z=0 layer=2',	-- 476
	'generated tilemap map=137 z=1 layer=2',	-- 477
	'generated tilemap map=138 z=0 layer=2',	-- 478
	'generated tilemap map=138 z=0 layer=1',	-- 479
	'generated tilemap map=138 z=1 layer=2',	-- 480
	'generated tilemap map=138 z=1 layer=1',	-- 481
	'generated tilemap map=139 z=0 layer=2',	-- 482
	'generated tilemap map=139 z=0 layer=1',	-- 483
	'generated tilemap map=139 z=1 layer=2',	-- 484
	'generated tilemap map=139 z=1 layer=1',	-- 485
	'generated tilemap map=140 z=0 layer=2',	-- 486
	'generated tilemap map=140 z=0 layer=1',	-- 487
	'generated tilemap map=140 z=1 layer=2',	-- 488
	'generated tilemap map=140 z=1 layer=1',	-- 489
	'generated tilemap map=141 z=0 layer=2',	-- 490
	'generated tilemap map=141 z=0 layer=1',	-- 491
	'generated tilemap map=141 z=1 layer=1',	-- 492
	'generated tilemap map=142 z=0 layer=2',	-- 493
	'generated tilemap map=142 z=0 layer=1',	-- 494
	'generated tilemap map=142 z=1 layer=1',	-- 495
	'generated tilemap map=143 z=0 layer=2',	-- 496
	'generated tilemap map=143 z=0 layer=1',	-- 497
	'generated tilemap map=143 z=1 layer=1',	-- 498
	'generated tilemap map=144 z=0 layer=2',	-- 499
	'generated tilemap map=144 z=0 layer=1',	-- 500
	'generated tilemap map=144 z=1 layer=2',	-- 501
	'generated tilemap map=145 z=0 layer=2',	-- 502
	'generated tilemap map=145 z=0 layer=1',	-- 503
	'generated tilemap map=145 z=1 layer=2',	-- 504
	'generated tilemap map=145 z=1 layer=1',	-- 505
	'generated tilemap map=146 z=0 layer=2',	-- 506
	'generated tilemap map=146 z=0 layer=1',	-- 507
	'generated tilemap map=146 z=1 layer=2',	-- 508
	'generated tilemap map=146 z=1 layer=1',	-- 509
	'generated tilemap map=147 z=0 layer=2',	-- 510
	'generated tilemap map=147 z=0 layer=1',	-- 511
	'generated tilemap map=147 z=1 layer=2',	-- 512
	'generated tilemap map=147 z=1 layer=1',	-- 513
	'generated tilemap map=148 z=0 layer=2',	-- 514
	'generated tilemap map=148 z=0 layer=1',	-- 515
	'generated tilemap map=148 z=1 layer=2',	-- 516
	'generated tilemap map=148 z=1 layer=1',	-- 517
	'generated tilemap map=149 z=0 layer=2',	-- 518
	'generated tilemap map=149 z=0 layer=1',	-- 519
	'generated tilemap map=149 z=1 layer=2',	-- 520
	'generated tilemap map=150 z=0 layer=2',	-- 521
	'generated tilemap map=150 z=0 layer=1',	-- 522
	'generated tilemap map=150 z=1 layer=2',	-- 523
	'generated tilemap map=150 z=1 layer=1',	-- 524
	'generated tilemap map=151 z=0 layer=2',	-- 525
	'generated tilemap map=151 z=0 layer=1',	-- 526
	'generated tilemap map=151 z=1 layer=2',	-- 527
	'generated tilemap map=152 z=0 layer=2',	-- 528
	'generated tilemap map=152 z=0 layer=1',	-- 529
	'generated tilemap map=152 z=1 layer=2',	-- 530
	'generated tilemap map=153 z=0 layer=2',	-- 531
	'generated tilemap map=153 z=0 layer=1',	-- 532
	'generated tilemap map=153 z=1 layer=2',	-- 533
	'generated tilemap map=154 z=0 layer=2',	-- 534
	'generated tilemap map=154 z=0 layer=1',	-- 535
	'generated tilemap map=154 z=1 layer=2',	-- 536
	'generated tilemap map=154 z=1 layer=1',	-- 537
	'generated tilemap map=155 z=0 layer=2',	-- 538
	'generated tilemap map=155 z=0 layer=1',	-- 539
	'generated tilemap map=155 z=1 layer=2',	-- 540
	'generated tilemap map=155 z=1 layer=1',	-- 541
	'generated tilemap map=156 z=0 layer=2',	-- 542
	'generated tilemap map=156 z=0 layer=1',	-- 543
	'generated tilemap map=157 z=0 layer=2',	-- 544
	'generated tilemap map=157 z=0 layer=1',	-- 545
	'generated tilemap map=157 z=1 layer=2',	-- 546
	'generated tilemap map=157 z=1 layer=1',	-- 547
	'generated tilemap map=158 z=0 layer=2',	-- 548
	'generated tilemap map=158 z=0 layer=1',	-- 549
	'generated tilemap map=158 z=1 layer=2',	-- 550
	'generated tilemap map=158 z=1 layer=1',	-- 551
	'generated tilemap map=159 z=0 layer=2',	-- 552
	'generated tilemap map=159 z=0 layer=1',	-- 553
	'generated tilemap map=159 z=1 layer=2',	-- 554
	'generated tilemap map=160 z=0 layer=2',	-- 555
	'generated tilemap map=160 z=0 layer=1',	-- 556
	'generated tilemap map=160 z=1 layer=2',	-- 557
	'generated tilemap map=160 z=1 layer=1',	-- 558
	'generated tilemap map=161 z=0 layer=2',	-- 559
	'generated tilemap map=161 z=0 layer=1',	-- 560
	'generated tilemap map=161 z=1 layer=2',	-- 561
	'generated tilemap map=161 z=1 layer=1',	-- 562
	'generated tilemap map=162 z=0 layer=2',	-- 563
	'generated tilemap map=162 z=0 layer=1',	-- 564
	'generated tilemap map=162 z=1 layer=2',	-- 565
	'generated tilemap map=162 z=1 layer=1',	-- 566
	'generated tilemap map=163 z=0 layer=2',	-- 567
	'generated tilemap map=163 z=0 layer=1',	-- 568
	'generated tilemap map=163 z=1 layer=2',	-- 569
	'generated tilemap map=163 z=1 layer=1',	-- 570
	'generated tilemap map=164 z=0 layer=2',	-- 571
	'generated tilemap map=164 z=0 layer=1',	-- 572
	'generated tilemap map=164 z=1 layer=2',	-- 573
	'generated tilemap map=164 z=1 layer=1',	-- 574
	'generated tilemap map=165 z=0 layer=2',	-- 575
	'generated tilemap map=165 z=0 layer=1',	-- 576
	'generated tilemap map=165 z=1 layer=2',	-- 577
	'generated tilemap map=165 z=1 layer=1',	-- 578
	'generated tilemap map=166 z=0 layer=2',	-- 579
	'generated tilemap map=166 z=0 layer=1',	-- 580
	'generated tilemap map=166 z=1 layer=2',	-- 581
	'generated tilemap map=167 z=0 layer=2',	-- 582
	'generated tilemap map=167 z=0 layer=1',	-- 583
	'generated tilemap map=167 z=1 layer=2',	-- 584
	'generated tilemap map=167 z=1 layer=1',	-- 585
	'generated tilemap map=168 z=0 layer=2',	-- 586
	'generated tilemap map=168 z=0 layer=1',	-- 587
	'generated tilemap map=168 z=1 layer=2',	-- 588
	'generated tilemap map=168 z=1 layer=1',	-- 589
	'generated tilemap map=169 z=0 layer=2',	-- 590
	'generated tilemap map=169 z=0 layer=1',	-- 591
	'generated tilemap map=169 z=1 layer=2',	-- 592
	'generated tilemap map=169 z=1 layer=1',	-- 593
	'generated tilemap map=170 z=0 layer=2',	-- 594
	'generated tilemap map=170 z=0 layer=1',	-- 595
	'generated tilemap map=170 z=1 layer=2',	-- 596
	'generated tilemap map=171 z=0 layer=2',	-- 597
	'generated tilemap map=171 z=0 layer=1',	-- 598
	'generated tilemap map=171 z=1 layer=2',	-- 599
	'generated tilemap map=171 z=1 layer=1',	-- 600
	'generated tilemap map=172 z=0 layer=2',	-- 601
	'generated tilemap map=172 z=0 layer=1',	-- 602
	'generated tilemap map=172 z=1 layer=2',	-- 603
	'generated tilemap map=172 z=1 layer=1',	-- 604
	'generated tilemap map=173 z=0 layer=2',	-- 605
	'generated tilemap map=173 z=0 layer=1',	-- 606
	'generated tilemap map=173 z=1 layer=2',	-- 607
	'generated tilemap map=173 z=1 layer=1',	-- 608
	'generated tilemap map=174 z=0 layer=2',	-- 609
	'generated tilemap map=174 z=0 layer=1',	-- 610
	'generated tilemap map=174 z=1 layer=1',	-- 611
	'generated tilemap map=175 z=0 layer=2',	-- 612
	'generated tilemap map=175 z=0 layer=1',	-- 613
	'generated tilemap map=175 z=1 layer=2',	-- 614
	'generated tilemap map=175 z=1 layer=1',	-- 615
	'generated tilemap map=176 z=0 layer=2',	-- 616
	'generated tilemap map=176 z=0 layer=1',	-- 617
	'generated tilemap map=177 z=0 layer=2',	-- 618
	'generated tilemap map=177 z=0 layer=1',	-- 619
	'generated tilemap map=178 z=0 layer=2',	-- 620
	'generated tilemap map=178 z=0 layer=1',	-- 621
	'generated tilemap map=179 z=0 layer=2',	-- 622
	'generated tilemap map=179 z=0 layer=1',	-- 623
	'generated tilemap map=179 z=1 layer=2',	-- 624
	'generated tilemap map=179 z=1 layer=1',	-- 625
	'generated tilemap map=180 z=0 layer=2',	-- 626
	'generated tilemap map=180 z=0 layer=1',	-- 627
	'generated tilemap map=180 z=1 layer=2',	-- 628
	'generated tilemap map=180 z=1 layer=1',	-- 629
	'generated tilemap map=181 z=0 layer=2',	-- 630
	'generated tilemap map=181 z=0 layer=1',	-- 631
	'generated tilemap map=182 z=0 layer=2',	-- 632
	'generated tilemap map=182 z=0 layer=1',	-- 633
	'generated tilemap map=182 z=1 layer=2',	-- 634
	'generated tilemap map=182 z=1 layer=1',	-- 635
	'generated tilemap map=183 z=0 layer=2',	-- 636
	'generated tilemap map=183 z=0 layer=1',	-- 637
	'generated tilemap map=183 z=1 layer=2',	-- 638
	'generated tilemap map=183 z=1 layer=1',	-- 639
	'generated tilemap map=184 z=0 layer=2',	-- 640
	'generated tilemap map=184 z=0 layer=1',	-- 641
	'generated tilemap map=184 z=1 layer=2',	-- 642
	'generated tilemap map=184 z=1 layer=1',	-- 643
	'generated tilemap map=185 z=0 layer=2',	-- 644
	'generated tilemap map=185 z=0 layer=1',	-- 645
	'generated tilemap map=185 z=1 layer=2',	-- 646
	'generated tilemap map=185 z=1 layer=1',	-- 647
	'generated tilemap map=186 z=0 layer=2',	-- 648
	'generated tilemap map=186 z=0 layer=1',	-- 649
	'generated tilemap map=186 z=1 layer=2',	-- 650
	'generated tilemap map=186 z=1 layer=1',	-- 651
	'generated tilemap map=187 z=0 layer=2',	-- 652
	'generated tilemap map=187 z=0 layer=1',	-- 653
	'generated tilemap map=187 z=1 layer=2',	-- 654
	'generated tilemap map=187 z=1 layer=1',	-- 655
	'generated tilemap map=188 z=0 layer=2',	-- 656
	'generated tilemap map=188 z=0 layer=1',	-- 657
	'generated tilemap map=188 z=1 layer=2',	-- 658
	'generated tilemap map=188 z=1 layer=1',	-- 659
	'generated tilemap map=189 z=0 layer=2',	-- 660
	'generated tilemap map=189 z=0 layer=1',	-- 661
	'generated tilemap map=189 z=1 layer=2',	-- 662
	'generated tilemap map=189 z=1 layer=1',	-- 663
	'generated tilemap map=190 z=0 layer=2',	-- 664
	'generated tilemap map=190 z=0 layer=1',	-- 665
	'generated tilemap map=190 z=1 layer=2',	-- 666
	'generated tilemap map=190 z=1 layer=1',	-- 667
	'generated tilemap map=191 z=0 layer=2',	-- 668
	'generated tilemap map=191 z=0 layer=1',	-- 669
	'generated tilemap map=191 z=1 layer=2',	-- 670
	'generated tilemap map=191 z=1 layer=1',	-- 671
	'generated tilemap map=192 z=0 layer=2',	-- 672
	'generated tilemap map=192 z=0 layer=1',	-- 673
	'generated tilemap map=192 z=1 layer=2',	-- 674
	'generated tilemap map=192 z=1 layer=1',	-- 675
	'generated tilemap map=193 z=0 layer=2',	-- 676
	'generated tilemap map=193 z=0 layer=1',	-- 677
	'generated tilemap map=193 z=1 layer=2',	-- 678
	'generated tilemap map=193 z=1 layer=1',	-- 679
	'generated tilemap map=194 z=0 layer=2',	-- 680
	'generated tilemap map=194 z=0 layer=1',	-- 681
	'generated tilemap map=194 z=1 layer=2',	-- 682
	'generated tilemap map=194 z=1 layer=1',	-- 683
	'generated tilemap map=195 z=0 layer=2',	-- 684
	'generated tilemap map=195 z=0 layer=1',	-- 685
	'generated tilemap map=195 z=1 layer=2',	-- 686
	'generated tilemap map=195 z=1 layer=1',	-- 687
	'generated tilemap map=196 z=0 layer=2',	-- 688
	'generated tilemap map=196 z=0 layer=1',	-- 689
	'generated tilemap map=196 z=1 layer=2',	-- 690
	'generated tilemap map=196 z=1 layer=1',	-- 691
	'generated tilemap map=197 z=0 layer=2',	-- 692
	'generated tilemap map=197 z=0 layer=1',	-- 693
	'generated tilemap map=197 z=1 layer=2',	-- 694
	'generated tilemap map=197 z=1 layer=1',	-- 695
	'generated tilemap map=198 z=0 layer=2',	-- 696
	'generated tilemap map=198 z=0 layer=1',	-- 697
	'generated tilemap map=198 z=1 layer=2',	-- 698
	'generated tilemap map=198 z=1 layer=1',	-- 699
	'generated tilemap map=200 z=0 layer=2',	-- 700
	'generated tilemap map=200 z=0 layer=1',	-- 701
	'generated tilemap map=200 z=1 layer=2',	-- 702
	'generated tilemap map=200 z=1 layer=1',	-- 703
	'generated tilemap map=201 z=0 layer=2',	-- 704
	'generated tilemap map=201 z=0 layer=1',	-- 705
	'generated tilemap map=201 z=1 layer=2',	-- 706
	'generated tilemap map=201 z=1 layer=1',	-- 707
	'generated tilemap map=202 z=0 layer=2',	-- 708
	'generated tilemap map=202 z=0 layer=1',	-- 709
	'generated tilemap map=202 z=1 layer=2',	-- 710
	'generated tilemap map=202 z=1 layer=1',	-- 711
	'generated tilemap map=203 z=0 layer=2',	-- 712
	'generated tilemap map=203 z=0 layer=1',	-- 713
	'generated tilemap map=203 z=1 layer=2',	-- 714
	'generated tilemap map=203 z=1 layer=1',	-- 715
	'generated tilemap map=204 z=0 layer=2',	-- 716
	'generated tilemap map=204 z=0 layer=1',	-- 717
	'generated tilemap map=204 z=1 layer=2',	-- 718
	'generated tilemap map=204 z=1 layer=1',	-- 719
	'generated tilemap map=205 z=0 layer=2',	-- 720
	'generated tilemap map=205 z=0 layer=1',	-- 721
	'generated tilemap map=205 z=1 layer=2',	-- 722
	'generated tilemap map=205 z=1 layer=1',	-- 723
	'generated tilemap map=206 z=0 layer=2',	-- 724
	'generated tilemap map=206 z=0 layer=1',	-- 725
	'generated tilemap map=206 z=1 layer=2',	-- 726
	'generated tilemap map=206 z=1 layer=1',	-- 727
	'generated tilemap map=207 z=0 layer=2',	-- 728
	'generated tilemap map=207 z=0 layer=1',	-- 729
	'generated tilemap map=207 z=1 layer=2',	-- 730
	'generated tilemap map=207 z=1 layer=1',	-- 731
	'generated tilemap map=208 z=0 layer=2',	-- 732
	'generated tilemap map=208 z=0 layer=1',	-- 733
	'generated tilemap map=208 z=1 layer=2',	-- 734
	'generated tilemap map=208 z=1 layer=1',	-- 735
	'generated tilemap map=209 z=0 layer=2',	-- 736
	'generated tilemap map=209 z=0 layer=1',	-- 737
	'generated tilemap map=209 z=1 layer=2',	-- 738
	'generated tilemap map=209 z=1 layer=1',	-- 739
	'generated tilemap map=210 z=0 layer=2',	-- 740
	'generated tilemap map=210 z=0 layer=1',	-- 741
	'generated tilemap map=210 z=1 layer=2',	-- 742
	'generated tilemap map=210 z=1 layer=1',	-- 743
	'generated tilemap map=211 z=0 layer=2',	-- 744
	'generated tilemap map=211 z=0 layer=1',	-- 745
	'generated tilemap map=211 z=1 layer=1',	-- 746
	'generated tilemap map=212 z=0 layer=2',	-- 747
	'generated tilemap map=212 z=0 layer=1',	-- 748
	'generated tilemap map=212 z=1 layer=2',	-- 749
	'generated tilemap map=212 z=1 layer=1',	-- 750
	'generated tilemap map=213 z=0 layer=2',	-- 751
	'generated tilemap map=213 z=0 layer=1',	-- 752
	'generated tilemap map=213 z=1 layer=2',	-- 753
	'generated tilemap map=213 z=1 layer=1',	-- 754
	'generated tilemap map=214 z=0 layer=2',	-- 755
	'generated tilemap map=214 z=0 layer=1',	-- 756
	'generated tilemap map=215 z=0 layer=2',	-- 757
	'generated tilemap map=216 z=0 layer=2',	-- 758
	'generated tilemap map=216 z=1 layer=1',	-- 759
	'generated tilemap map=217 z=0 layer=2',	-- 760
	'generated tilemap map=217 z=0 layer=1',	-- 761
	'generated tilemap map=217 z=1 layer=2',	-- 762
	'generated tilemap map=217 z=1 layer=1',	-- 763
	'generated tilemap map=218 z=0 layer=2',	-- 764
	'generated tilemap map=218 z=0 layer=1',	-- 765
	'generated tilemap map=218 z=1 layer=2',	-- 766
	'generated tilemap map=218 z=1 layer=1',	-- 767
	'generated tilemap map=219 z=0 layer=2',	-- 768
	'generated tilemap map=219 z=0 layer=1',	-- 769
	'generated tilemap map=219 z=1 layer=2',	-- 770
	'generated tilemap map=219 z=1 layer=1',	-- 771
	'generated tilemap map=220 z=0 layer=2',	-- 772
	'generated tilemap map=220 z=0 layer=1',	-- 773
	'generated tilemap map=220 z=1 layer=2',	-- 774
	'generated tilemap map=220 z=1 layer=1',	-- 775
	'generated tilemap map=221 z=0 layer=2',	-- 776
	'generated tilemap map=221 z=0 layer=1',	-- 777
	'generated tilemap map=221 z=1 layer=2',	-- 778
	'generated tilemap map=221 z=1 layer=1',	-- 779
	'generated tilemap map=225 z=0 layer=2',	-- 780
	'generated tilemap map=225 z=0 layer=1',	-- 781
	'generated tilemap map=225 z=1 layer=2',	-- 782
	'generated tilemap map=225 z=1 layer=1',	-- 783
	'generated tilemap map=226 z=0 layer=2',	-- 784
	'generated tilemap map=226 z=0 layer=1',	-- 785
	'generated tilemap map=226 z=1 layer=2',	-- 786
	'generated tilemap map=226 z=1 layer=1',	-- 787
	'generated tilemap map=231 z=0 layer=2',	-- 788
	'generated tilemap map=231 z=0 layer=1',	-- 789
	'generated tilemap map=231 z=1 layer=1',	-- 790
	'generated tilemap map=232 z=0 layer=2',	-- 791
	'generated tilemap map=232 z=0 layer=1',	-- 792
	'generated tilemap map=232 z=1 layer=2',	-- 793
	'generated tilemap map=232 z=1 layer=1',	-- 794
	'generated tilemap map=233 z=0 layer=2',	-- 795
	'generated tilemap map=233 z=0 layer=1',	-- 796
	'generated tilemap map=233 z=1 layer=1',	-- 797
	'generated tilemap map=234 z=0 layer=2',	-- 798
	'generated tilemap map=234 z=0 layer=1',	-- 799
	'generated tilemap map=234 z=1 layer=1',	-- 800
	'generated tilemap map=235 z=0 layer=2',	-- 801
	'generated tilemap map=235 z=0 layer=1',	-- 802
	'generated tilemap map=235 z=1 layer=1',	-- 803
	'generated tilemap map=236 z=0 layer=2',	-- 804
	'generated tilemap map=236 z=0 layer=1',	-- 805
	'generated tilemap map=236 z=1 layer=1',	-- 806
	'generated tilemap map=237 z=0 layer=2',	-- 807
	'generated tilemap map=237 z=0 layer=1',	-- 808
	'generated tilemap map=237 z=1 layer=2',	-- 809
	'generated tilemap map=237 z=1 layer=1',	-- 810
	'generated tilemap map=238 z=0 layer=2',	-- 811
	'generated tilemap map=238 z=0 layer=1',	-- 812
	'generated tilemap map=238 z=1 layer=2',	-- 813
	'generated tilemap map=238 z=1 layer=1',	-- 814
	'generated tilemap map=239 z=0 layer=2',	-- 815
	'generated tilemap map=239 z=0 layer=1',	-- 816
	'generated tilemap map=239 z=1 layer=1',	-- 817
	'generated tilemap map=240 z=0 layer=2',	-- 818
	'generated tilemap map=240 z=0 layer=1',	-- 819
	'generated tilemap map=240 z=1 layer=2',	-- 820
	'generated tilemap map=240 z=1 layer=1',	-- 821
	'generated tilemap map=241 z=0 layer=2',	-- 822
	'generated tilemap map=241 z=0 layer=1',	-- 823
	'generated tilemap map=241 z=1 layer=2',	-- 824
	'generated tilemap map=241 z=1 layer=1',	-- 825
	'generated tilemap map=242 z=0 layer=2',	-- 826
	'generated tilemap map=242 z=0 layer=1',	-- 827
	'generated tilemap map=242 z=1 layer=2',	-- 828
	'generated tilemap map=242 z=1 layer=1',	-- 829
	'generated tilemap map=243 z=0 layer=2',	-- 830
	'generated tilemap map=243 z=0 layer=1',	-- 831
	'generated tilemap map=243 z=1 layer=2',	-- 832
	'generated tilemap map=243 z=1 layer=1',	-- 833
	'generated tilemap map=244 z=0 layer=2',	-- 834
	'generated tilemap map=244 z=0 layer=1',	-- 835
	'generated tilemap map=244 z=1 layer=2',	-- 836
	'generated tilemap map=244 z=1 layer=1',	-- 837
	'generated tilemap map=245 z=0 layer=2',	-- 838
	'generated tilemap map=245 z=0 layer=1',	-- 839
	'generated tilemap map=245 z=1 layer=2',	-- 840
	'generated tilemap map=245 z=1 layer=1',	-- 841
	'generated tilemap map=246 z=0 layer=2',	-- 842
	'generated tilemap map=246 z=0 layer=1',	-- 843
	'generated tilemap map=246 z=1 layer=2',	-- 844
	'generated tilemap map=246 z=1 layer=1',	-- 845
	'generated tilemap map=247 z=0 layer=2',	-- 846
	'generated tilemap map=247 z=0 layer=1',	-- 847
	'generated tilemap map=247 z=1 layer=2',	-- 848
	'generated tilemap map=247 z=1 layer=1',	-- 849
	'generated tilemap map=248 z=0 layer=2',	-- 850
	'generated tilemap map=248 z=0 layer=1',	-- 851
	'generated tilemap map=248 z=1 layer=2',	-- 852
	'generated tilemap map=248 z=1 layer=1',	-- 853
	'generated tilemap map=249 z=0 layer=2',	-- 854
	'generated tilemap map=249 z=0 layer=1',	-- 855
	'generated tilemap map=249 z=1 layer=2',	-- 856
	'generated tilemap map=249 z=1 layer=1',	-- 857
	'generated tilemap map=250 z=0 layer=2',	-- 858
	'generated tilemap map=250 z=0 layer=1',	-- 859
	'generated tilemap map=250 z=1 layer=2',	-- 860
	'generated tilemap map=250 z=1 layer=1',	-- 861
	'generated tilemap map=251 z=0 layer=2',	-- 862
	'generated tilemap map=251 z=0 layer=1',	-- 863
	'generated tilemap map=251 z=1 layer=2',	-- 864
	'generated tilemap map=251 z=1 layer=1',	-- 865
	'generated tilemap map=252 z=0 layer=2',	-- 866
	'generated tilemap map=252 z=0 layer=1',	-- 867
	'generated tilemap map=252 z=1 layer=2',	-- 868
	'generated tilemap map=252 z=1 layer=1',	-- 869
	'generated tilemap map=253 z=0 layer=2',	-- 870
	'generated tilemap map=253 z=0 layer=1',	-- 871
	'generated tilemap map=253 z=1 layer=2',	-- 872
	'generated tilemap map=253 z=1 layer=1',	-- 873
	'generated tilemap map=254 z=0 layer=2',	-- 874
	'generated tilemap map=254 z=0 layer=1',	-- 875
	'generated tilemap map=254 z=1 layer=2',	-- 876
	'generated tilemap map=254 z=1 layer=1',	-- 877
	'generated tilemap map=255 z=0 layer=2',	-- 878
	'generated tilemap map=255 z=0 layer=1',	-- 879
	'generated tilemap map=255 z=1 layer=2',	-- 880
	'generated tilemap map=255 z=1 layer=1',	-- 881
	'generated tilemap map=256 z=0 layer=2',	-- 882
	'generated tilemap map=256 z=0 layer=1',	-- 883
	'generated tilemap map=256 z=1 layer=2',	-- 884
	'generated tilemap map=256 z=1 layer=1',	-- 885
	'generated tilemap map=257 z=0 layer=2',	-- 886
	'generated tilemap map=257 z=0 layer=1',	-- 887
	'generated tilemap map=257 z=1 layer=2',	-- 888
	'generated tilemap map=257 z=1 layer=1',	-- 889
	'generated tilemap map=258 z=0 layer=1',	-- 890
	'generated tilemap map=258 z=1 layer=2',	-- 891
	'generated tilemap map=258 z=1 layer=1',	-- 892
	'generated tilemap map=259 z=0 layer=2',	-- 893
	'generated tilemap map=259 z=0 layer=1',	-- 894
	'generated tilemap map=259 z=1 layer=1',	-- 895
	'generated tilemap map=260 z=0 layer=1',	-- 896
	'generated tilemap map=261 z=0 layer=2',	-- 897
	'generated tilemap map=261 z=0 layer=1',	-- 898
	'generated tilemap map=261 z=1 layer=2',	-- 899
	'generated tilemap map=261 z=1 layer=1',	-- 900
	'generated tilemap map=262 z=0 layer=2',	-- 901
	'generated tilemap map=262 z=0 layer=1',	-- 902
	'generated tilemap map=262 z=1 layer=2',	-- 903
	'generated tilemap map=262 z=1 layer=1',	-- 904
	'generated tilemap map=263 z=0 layer=2',	-- 905
	'generated tilemap map=263 z=0 layer=1',	-- 906
	'generated tilemap map=263 z=1 layer=2',	-- 907
	'generated tilemap map=263 z=1 layer=1',	-- 908
	'generated tilemap map=264 z=0 layer=2',	-- 909
	'generated tilemap map=264 z=0 layer=1',	-- 910
	'generated tilemap map=264 z=1 layer=2',	-- 911
	'generated tilemap map=264 z=1 layer=1',	-- 912
	'generated tilemap map=265 z=0 layer=2',	-- 913
	'generated tilemap map=265 z=0 layer=1',	-- 914
	'generated tilemap map=265 z=1 layer=2',	-- 915
	'generated tilemap map=265 z=1 layer=1',	-- 916
	'generated tilemap map=266 z=0 layer=2',	-- 917
	'generated tilemap map=266 z=0 layer=1',	-- 918
	'generated tilemap map=266 z=1 layer=2',	-- 919
	'generated tilemap map=266 z=1 layer=1',	-- 920
	'generated tilemap map=267 z=0 layer=2',	-- 921
	'generated tilemap map=267 z=0 layer=1',	-- 922
	'generated tilemap map=267 z=1 layer=2',	-- 923
	'generated tilemap map=267 z=1 layer=1',	-- 924
	'generated tilemap map=268 z=0 layer=2',	-- 925
	'generated tilemap map=268 z=0 layer=1',	-- 926
	'generated tilemap map=268 z=1 layer=2',	-- 927
	'generated tilemap map=268 z=1 layer=1',	-- 928
	'generated tilemap map=269 z=0 layer=2',	-- 929
	'generated tilemap map=269 z=0 layer=1',	-- 930
	'generated tilemap map=269 z=1 layer=2',	-- 931
	'generated tilemap map=269 z=1 layer=1',	-- 932
	'generated tilemap map=270 z=0 layer=2',	-- 933
	'generated tilemap map=270 z=0 layer=1',	-- 934
	'generated tilemap map=270 z=1 layer=2',	-- 935
	'generated tilemap map=270 z=1 layer=1',	-- 936
	'generated tilemap map=271 z=0 layer=2',	-- 937
	'generated tilemap map=271 z=0 layer=1',	-- 938
	'generated tilemap map=271 z=1 layer=2',	-- 939
	'generated tilemap map=271 z=1 layer=1',	-- 940
	'generated tilemap map=272 z=0 layer=2',	-- 941
	'generated tilemap map=272 z=0 layer=1',	-- 942
	'generated tilemap map=272 z=1 layer=2',	-- 943
	'generated tilemap map=272 z=1 layer=1',	-- 944
	'generated tilemap map=273 z=0 layer=2',	-- 945
	'generated tilemap map=273 z=0 layer=1',	-- 946
	'generated tilemap map=273 z=1 layer=2',	-- 947
	'generated tilemap map=273 z=1 layer=1',	-- 948
	'generated tilemap map=274 z=0 layer=2',	-- 949
	'generated tilemap map=274 z=0 layer=1',	-- 950
	'generated tilemap map=274 z=1 layer=2',	-- 951
	'generated tilemap map=274 z=1 layer=1',	-- 952
	'generated tilemap map=275 z=0 layer=2',	-- 953
	'generated tilemap map=275 z=0 layer=1',	-- 954
	'generated tilemap map=275 z=1 layer=2',	-- 955
	'generated tilemap map=276 z=0 layer=2',	-- 956
	'generated tilemap map=276 z=0 layer=1',	-- 957
	'generated tilemap map=276 z=1 layer=2',	-- 958
	'generated tilemap map=276 z=1 layer=1',	-- 959
	'generated tilemap map=277 z=0 layer=2',	-- 960
	'generated tilemap map=277 z=0 layer=1',	-- 961
	'generated tilemap map=277 z=1 layer=2',	-- 962
	'generated tilemap map=277 z=1 layer=1',	-- 963
	'generated tilemap map=278 z=0 layer=2',	-- 964
	'generated tilemap map=278 z=0 layer=1',	-- 965
	'generated tilemap map=278 z=1 layer=2',	-- 966
	'generated tilemap map=278 z=1 layer=1',	-- 967
	'generated tilemap map=279 z=0 layer=2',	-- 968
	'generated tilemap map=279 z=0 layer=1',	-- 969
	'generated tilemap map=279 z=1 layer=2',	-- 970
	'generated tilemap map=279 z=1 layer=1',	-- 971
	'generated tilemap map=280 z=0 layer=2',	-- 972
	'generated tilemap map=280 z=0 layer=1',	-- 973
	'generated tilemap map=280 z=1 layer=2',	-- 974
	'generated tilemap map=280 z=1 layer=1',	-- 975
	'generated tilemap map=281 z=0 layer=2',	-- 976
	'generated tilemap map=281 z=0 layer=1',	-- 977
	'generated tilemap map=281 z=1 layer=2',	-- 978
	'generated tilemap map=281 z=1 layer=1',	-- 979
	'generated tilemap map=282 z=0 layer=2',	-- 980
	'generated tilemap map=282 z=0 layer=1',	-- 981
	'generated tilemap map=282 z=1 layer=2',	-- 982
	'generated tilemap map=282 z=1 layer=1',	-- 983
	'generated tilemap map=283 z=0 layer=2',	-- 984
	'generated tilemap map=283 z=0 layer=1',	-- 985
	'generated tilemap map=283 z=1 layer=2',	-- 986
	'generated tilemap map=283 z=1 layer=1',	-- 987
	'generated tilemap map=284 z=0 layer=2',	-- 988
	'generated tilemap map=284 z=0 layer=1',	-- 989
	'generated tilemap map=284 z=1 layer=2',	-- 990
	'generated tilemap map=284 z=1 layer=1',	-- 991
	'generated tilemap map=285 z=0 layer=2',	-- 992
	'generated tilemap map=285 z=0 layer=1',	-- 993
	'generated tilemap map=285 z=1 layer=2',	-- 994
	'generated tilemap map=285 z=1 layer=1',	-- 995
	'generated tilemap map=287 z=0 layer=2',	-- 996
	'generated tilemap map=287 z=0 layer=1',	-- 997
	'generated tilemap map=287 z=1 layer=2',	-- 998
	'generated tilemap map=287 z=1 layer=1',	-- 999
	'generated tilemap map=288 z=0 layer=2',	-- 1000
	'generated tilemap map=288 z=0 layer=1',	-- 1001
	'generated tilemap map=288 z=1 layer=2',	-- 1002
	'generated tilemap map=288 z=1 layer=1',	-- 1003
	'generated tilemap map=289 z=0 layer=2',	-- 1004
	'generated tilemap map=289 z=0 layer=1',	-- 1005
	'generated tilemap map=289 z=1 layer=2',	-- 1006
	'generated tilemap map=289 z=1 layer=1',	-- 1007
	'generated tilemap map=290 z=0 layer=2',	-- 1008
	'generated tilemap map=290 z=0 layer=1',	-- 1009
	'generated tilemap map=290 z=1 layer=2',	-- 1010
	'generated tilemap map=290 z=1 layer=1',	-- 1011
	'generated tilemap map=291 z=0 layer=2',	-- 1012
	'generated tilemap map=291 z=0 layer=1',	-- 1013
	'generated tilemap map=291 z=1 layer=2',	-- 1014
	'generated tilemap map=291 z=1 layer=1',	-- 1015
	'generated tilemap map=292 z=0 layer=2',	-- 1016
	'generated tilemap map=292 z=0 layer=1',	-- 1017
	'generated tilemap map=292 z=1 layer=2',	-- 1018
	'generated tilemap map=292 z=1 layer=1',	-- 1019
	'generated tilemap map=293 z=0 layer=2',	-- 1020
	'generated tilemap map=293 z=0 layer=1',	-- 1021
	'generated tilemap map=293 z=1 layer=2',	-- 1022
	'generated tilemap map=293 z=1 layer=1',	-- 1023
	'generated tilemap map=294 z=0 layer=2',	-- 1024
	'generated tilemap map=294 z=0 layer=1',	-- 1025
	'generated tilemap map=294 z=1 layer=2',	-- 1026
	'generated tilemap map=294 z=1 layer=1',	-- 1027
	'generated tilemap map=295 z=0 layer=2',	-- 1028
	'generated tilemap map=295 z=0 layer=1',	-- 1029
	'generated tilemap map=295 z=1 layer=2',	-- 1030
	'generated tilemap map=295 z=1 layer=1',	-- 1031
	'generated tilemap map=296 z=0 layer=2',	-- 1032
	'generated tilemap map=296 z=0 layer=1',	-- 1033
	'generated tilemap map=296 z=1 layer=2',	-- 1034
	'generated tilemap map=296 z=1 layer=1',	-- 1035
	'generated tilemap map=297 z=0 layer=2',	-- 1036
	'generated tilemap map=297 z=0 layer=1',	-- 1037
	'generated tilemap map=297 z=1 layer=2',	-- 1038
	'generated tilemap map=297 z=1 layer=1',	-- 1039
	'generated tilemap map=298 z=0 layer=2',	-- 1040
	'generated tilemap map=298 z=0 layer=1',	-- 1041
	'generated tilemap map=298 z=1 layer=2',	-- 1042
	'generated tilemap map=298 z=1 layer=1',	-- 1043
	'generated tilemap map=299 z=0 layer=2',	-- 1044
	'generated tilemap map=299 z=0 layer=1',	-- 1045
	'generated tilemap map=299 z=1 layer=2',	-- 1046
	'generated tilemap map=299 z=1 layer=1',	-- 1047
	'generated tilemap map=300 z=0 layer=2',	-- 1048
	'generated tilemap map=300 z=0 layer=1',	-- 1049
	'generated tilemap map=300 z=1 layer=2',	-- 1050
	'generated tilemap map=300 z=1 layer=1',	-- 1051
	'generated tilemap map=301 z=0 layer=2',	-- 1052
	'generated tilemap map=301 z=0 layer=1',	-- 1053
	'generated tilemap map=301 z=1 layer=2',	-- 1054
	'generated tilemap map=302 z=0 layer=2',	-- 1055
	'generated tilemap map=302 z=0 layer=1',	-- 1056
	'generated tilemap map=302 z=1 layer=2',	-- 1057
	'generated tilemap map=302 z=1 layer=1',	-- 1058
	'generated tilemap map=303 z=0 layer=2',	-- 1059
	'generated tilemap map=303 z=0 layer=1',	-- 1060
	'generated tilemap map=303 z=1 layer=2',	-- 1061
	'generated tilemap map=303 z=1 layer=1',	-- 1062
	'generated tilemap map=304 z=0 layer=2',	-- 1063
	'generated tilemap map=304 z=0 layer=1',	-- 1064
	'generated tilemap map=304 z=1 layer=2',	-- 1065
	'generated tilemap map=304 z=1 layer=1',	-- 1066
	'generated tilemap map=305 z=0 layer=2',	-- 1067
	'generated tilemap map=305 z=0 layer=1',	-- 1068
	'generated tilemap map=305 z=1 layer=2',	-- 1069
	'generated tilemap map=305 z=1 layer=1',	-- 1070
	'generated tilemap map=306 z=0 layer=2',	-- 1071
	'generated tilemap map=306 z=0 layer=1',	-- 1072
	'generated tilemap map=306 z=1 layer=2',	-- 1073
	'generated tilemap map=306 z=1 layer=1',	-- 1074
	'generated tilemap map=307 z=0 layer=2',	-- 1075
	'generated tilemap map=307 z=0 layer=1',	-- 1076
	'generated tilemap map=307 z=1 layer=2',	-- 1077
	'generated tilemap map=307 z=1 layer=1',	-- 1078
	'generated tilemap map=308 z=0 layer=2',	-- 1079
	'generated tilemap map=308 z=0 layer=1',	-- 1080
	'generated tilemap map=308 z=1 layer=2',	-- 1081
	'generated tilemap map=308 z=1 layer=1',	-- 1082
	'generated tilemap map=309 z=0 layer=2',	-- 1083
	'generated tilemap map=309 z=0 layer=1',	-- 1084
	'generated tilemap map=309 z=1 layer=2',	-- 1085
	'generated tilemap map=309 z=1 layer=1',	-- 1086
	'generated tilemap map=310 z=0 layer=2',	-- 1087
	'generated tilemap map=310 z=0 layer=1',	-- 1088
	'generated tilemap map=310 z=1 layer=2',	-- 1089
	'generated tilemap map=310 z=1 layer=1',	-- 1090
	'generated tilemap map=311 z=0 layer=2',	-- 1091
	'generated tilemap map=311 z=0 layer=1',	-- 1092
	'generated tilemap map=311 z=1 layer=2',	-- 1093
	'generated tilemap map=311 z=1 layer=1',	-- 1094
	'generated tilemap map=312 z=0 layer=2',	-- 1095
	'generated tilemap map=312 z=0 layer=1',	-- 1096
	'generated tilemap map=312 z=1 layer=2',	-- 1097
	'generated tilemap map=312 z=1 layer=1',	-- 1098
	'generated tilemap map=313 z=0 layer=2',	-- 1099
	'generated tilemap map=313 z=0 layer=1',	-- 1100
	'generated tilemap map=313 z=1 layer=2',	-- 1101
	'generated tilemap map=313 z=1 layer=1',	-- 1102
	'generated tilemap map=314 z=0 layer=2',	-- 1103
	'generated tilemap map=314 z=0 layer=1',	-- 1104
	'generated tilemap map=314 z=1 layer=2',	-- 1105
	'generated tilemap map=314 z=1 layer=1',	-- 1106
	'generated tilemap map=315 z=0 layer=2',	-- 1107
	'generated tilemap map=315 z=0 layer=1',	-- 1108
	'generated tilemap map=315 z=1 layer=2',	-- 1109
	'generated tilemap map=315 z=1 layer=1',	-- 1110
	'generated tilemap map=316 z=0 layer=2',	-- 1111
	'generated tilemap map=316 z=0 layer=1',	-- 1112
	'generated tilemap map=316 z=1 layer=2',	-- 1113
	'generated tilemap map=316 z=1 layer=1',	-- 1114
	'generated tilemap map=317 z=0 layer=2',	-- 1115
	'generated tilemap map=317 z=0 layer=1',	-- 1116
	'generated tilemap map=318 z=0 layer=2',	-- 1117
	'generated tilemap map=318 z=0 layer=1',	-- 1118
	'generated tilemap map=319 z=0 layer=2',	-- 1119
	'generated tilemap map=319 z=0 layer=1',	-- 1120
	'generated tilemap map=319 z=1 layer=2',	-- 1121
	'generated tilemap map=320 z=0 layer=2',	-- 1122
	'generated tilemap map=320 z=0 layer=1',	-- 1123
	'generated tilemap map=320 z=1 layer=2',	-- 1124
	'generated tilemap map=320 z=1 layer=1',	-- 1125
	'generated tilemap map=321 z=0 layer=2',	-- 1126
	'generated tilemap map=321 z=0 layer=1',	-- 1127
	'generated tilemap map=321 z=1 layer=2',	-- 1128
	'generated tilemap map=321 z=1 layer=1',	-- 1129
	'generated tilemap map=322 z=0 layer=2',	-- 1130
	'generated tilemap map=322 z=0 layer=1',	-- 1131
	'generated tilemap map=322 z=1 layer=2',	-- 1132
	'generated tilemap map=322 z=1 layer=1',	-- 1133
	'generated tilemap map=323 z=0 layer=2',	-- 1134
	'generated tilemap map=323 z=0 layer=1',	-- 1135
	'generated tilemap map=323 z=1 layer=2',	-- 1136
	'generated tilemap map=323 z=1 layer=1',	-- 1137
	'generated tilemap map=324 z=0 layer=2',	-- 1138
	'generated tilemap map=324 z=0 layer=1',	-- 1139
	'generated tilemap map=324 z=1 layer=2',	-- 1140
	'generated tilemap map=324 z=1 layer=1',	-- 1141
	'generated tilemap map=325 z=0 layer=2',	-- 1142
	'generated tilemap map=325 z=0 layer=1',	-- 1143
	'generated tilemap map=325 z=1 layer=2',	-- 1144
	'generated tilemap map=325 z=1 layer=1',	-- 1145
	'generated tilemap map=326 z=0 layer=2',	-- 1146
	'generated tilemap map=326 z=0 layer=1',	-- 1147
	'generated tilemap map=326 z=1 layer=2',	-- 1148
	'generated tilemap map=326 z=1 layer=1',	-- 1149
	'generated tilemap map=327 z=0 layer=2',	-- 1150
	'generated tilemap map=327 z=0 layer=1',	-- 1151
	'generated tilemap map=327 z=1 layer=2',	-- 1152
	'generated tilemap map=327 z=1 layer=1',	-- 1153
	'generated tilemap map=328 z=0 layer=2',	-- 1154
	'generated tilemap map=328 z=0 layer=1',	-- 1155
	'generated tilemap map=328 z=1 layer=2',	-- 1156
	'generated tilemap map=328 z=1 layer=1',	-- 1157
	'generated tilemap map=329 z=0 layer=2',	-- 1158
	'generated tilemap map=329 z=0 layer=1',	-- 1159
	'generated tilemap map=329 z=1 layer=2',	-- 1160
	'generated tilemap map=329 z=1 layer=1',	-- 1161
	'generated tilemap map=330 z=0 layer=2',	-- 1162
	'generated tilemap map=330 z=0 layer=1',	-- 1163
	'generated tilemap map=330 z=1 layer=2',	-- 1164
	'generated tilemap map=330 z=1 layer=1',	-- 1165
	'generated tilemap map=331 z=0 layer=2',	-- 1166
	'generated tilemap map=331 z=0 layer=1',	-- 1167
	'generated tilemap map=331 z=1 layer=2',	-- 1168
	'generated tilemap map=331 z=1 layer=1',	-- 1169
	'generated tilemap map=332 z=0 layer=2',	-- 1170
	'generated tilemap map=332 z=0 layer=1',	-- 1171
	'generated tilemap map=332 z=1 layer=2',	-- 1172
	'generated tilemap map=332 z=1 layer=1',	-- 1173
	'generated tilemap map=333 z=0 layer=2',	-- 1174
	'generated tilemap map=333 z=0 layer=1',	-- 1175
	'generated tilemap map=333 z=1 layer=2',	-- 1176
	'generated tilemap map=334 z=0 layer=2',	-- 1177
	'generated tilemap map=334 z=0 layer=1',	-- 1178
	'generated tilemap map=334 z=1 layer=2',	-- 1179
	'generated tilemap map=334 z=1 layer=1',	-- 1180
	'generated tilemap map=335 z=0 layer=2',	-- 1181
	'generated tilemap map=335 z=0 layer=1',	-- 1182
	'generated tilemap map=335 z=1 layer=2',	-- 1183
	'generated tilemap map=335 z=1 layer=1',	-- 1184
	'generated tilemap map=336 z=0 layer=2',	-- 1185
	'generated tilemap map=336 z=0 layer=1',	-- 1186
	'generated tilemap map=336 z=1 layer=1',	-- 1187
	'generated tilemap map=337 z=0 layer=2',	-- 1188
	'generated tilemap map=337 z=0 layer=1',	-- 1189
	'generated tilemap map=337 z=1 layer=2',	-- 1190
	'generated tilemap map=337 z=1 layer=1',	-- 1191
	'generated tilemap map=338 z=0 layer=2',	-- 1192
	'generated tilemap map=338 z=0 layer=1',	-- 1193
	'generated tilemap map=338 z=1 layer=2',	-- 1194
	'generated tilemap map=338 z=1 layer=1',	-- 1195
	'generated tilemap map=339 z=0 layer=2',	-- 1196
	'generated tilemap map=339 z=0 layer=1',	-- 1197
	'generated tilemap map=339 z=1 layer=2',	-- 1198
	'generated tilemap map=339 z=1 layer=1',	-- 1199
	'generated tilemap map=340 z=0 layer=2',	-- 1200
	'generated tilemap map=340 z=0 layer=1',	-- 1201
	'generated tilemap map=340 z=1 layer=2',	-- 1202
	'generated tilemap map=340 z=1 layer=1',	-- 1203
	'generated tilemap map=341 z=0 layer=2',	-- 1204
	'generated tilemap map=341 z=0 layer=1',	-- 1205
	'generated tilemap map=341 z=1 layer=2',	-- 1206
	'generated tilemap map=341 z=1 layer=1',	-- 1207
	'generated tilemap map=342 z=0 layer=2',	-- 1208
	'generated tilemap map=342 z=0 layer=1',	-- 1209
	'generated tilemap map=342 z=1 layer=2',	-- 1210
	'generated tilemap map=342 z=1 layer=1',	-- 1211
	'generated tilemap map=343 z=0 layer=2',	-- 1212
	'generated tilemap map=343 z=0 layer=1',	-- 1213
	'generated tilemap map=343 z=1 layer=2',	-- 1214
	'generated tilemap map=343 z=1 layer=1',	-- 1215
	'generated tilemap map=344 z=0 layer=2',	-- 1216
	'generated tilemap map=344 z=0 layer=1',	-- 1217
	'generated tilemap map=344 z=1 layer=2',	-- 1218
	'generated tilemap map=344 z=1 layer=1',	-- 1219
	'generated tilemap map=345 z=0 layer=2',	-- 1220
	'generated tilemap map=345 z=0 layer=1',	-- 1221
	'generated tilemap map=345 z=1 layer=2',	-- 1222
	'generated tilemap map=345 z=1 layer=1',	-- 1223
	'generated tilemap map=346 z=0 layer=2',	-- 1224
	'generated tilemap map=346 z=0 layer=1',	-- 1225
	'generated tilemap map=346 z=1 layer=2',	-- 1226
	'generated tilemap map=346 z=1 layer=1',	-- 1227
	'generated tilemap map=347 z=0 layer=2',	-- 1228
	'generated tilemap map=347 z=0 layer=1',	-- 1229
	'generated tilemap map=347 z=1 layer=2',	-- 1230
	'generated tilemap map=347 z=1 layer=1',	-- 1231
	'generated tilemap map=348 z=0 layer=2',	-- 1232
	'generated tilemap map=348 z=0 layer=1',	-- 1233
	'generated tilemap map=348 z=1 layer=2',	-- 1234
	'generated tilemap map=348 z=1 layer=1',	-- 1235
	'generated tilemap map=349 z=0 layer=2',	-- 1236
	'generated tilemap map=349 z=0 layer=1',	-- 1237
	'generated tilemap map=349 z=1 layer=2',	-- 1238
	'generated tilemap map=349 z=1 layer=1',	-- 1239
	'generated tilemap map=350 z=0 layer=2',	-- 1240
	'generated tilemap map=350 z=0 layer=1',	-- 1241
	'generated tilemap map=350 z=1 layer=2',	-- 1242
	'generated tilemap map=350 z=1 layer=1',	-- 1243
	'generated tilemap map=351 z=0 layer=2',	-- 1244
	'generated tilemap map=351 z=0 layer=1',	-- 1245
	'generated tilemap map=352 z=0 layer=2',	-- 1246
	'generated tilemap map=352 z=0 layer=1',	-- 1247
	'generated tilemap map=352 z=1 layer=2',	-- 1248
	'generated tilemap map=352 z=1 layer=1',	-- 1249
	'generated tilemap map=353 z=0 layer=2',	-- 1250
	'generated tilemap map=353 z=0 layer=1',	-- 1251
	'generated tilemap map=353 z=1 layer=2',	-- 1252
	'generated tilemap map=353 z=1 layer=1',	-- 1253
	'generated tilemap map=354 z=0 layer=2',	-- 1254
	'generated tilemap map=354 z=0 layer=1',	-- 1255
	'generated tilemap map=354 z=1 layer=2',	-- 1256
	'generated tilemap map=354 z=1 layer=1',	-- 1257
	'generated tilemap map=355 z=0 layer=2',	-- 1258
	'generated tilemap map=355 z=0 layer=1',	-- 1259
	'generated tilemap map=355 z=1 layer=2',	-- 1260
	'generated tilemap map=355 z=1 layer=1',	-- 1261
	'generated tilemap map=356 z=0 layer=2',	-- 1262
	'generated tilemap map=356 z=0 layer=1',	-- 1263
	'generated tilemap map=356 z=1 layer=1',	-- 1264
	'generated tilemap map=357 z=0 layer=1',	-- 1265
	'generated tilemap map=357 z=1 layer=1',	-- 1266
	'generated tilemap map=358 z=0 layer=2',	-- 1267
	'generated tilemap map=358 z=0 layer=1',	-- 1268
	'generated tilemap map=358 z=1 layer=2',	-- 1269
	'generated tilemap map=358 z=1 layer=1',	-- 1270
	'generated tilemap map=359 z=0 layer=2',	-- 1271
	'generated tilemap map=359 z=0 layer=1',	-- 1272
	'generated tilemap map=359 z=1 layer=2',	-- 1273
	'generated tilemap map=359 z=1 layer=1',	-- 1274
	'generated tilemap map=360 z=0 layer=2',	-- 1275
	'generated tilemap map=360 z=0 layer=1',	-- 1276
	'generated tilemap map=360 z=1 layer=2',	-- 1277
	'generated tilemap map=360 z=1 layer=1',	-- 1278
	'generated tilemap map=361 z=0 layer=2',	-- 1279
	'generated tilemap map=361 z=0 layer=1',	-- 1280
	'generated tilemap map=361 z=1 layer=2',	-- 1281
	'generated tilemap map=361 z=1 layer=1',	-- 1282
	'generated tilemap map=362 z=0 layer=2',	-- 1283
	'generated tilemap map=362 z=0 layer=1',	-- 1284
	'generated tilemap map=362 z=1 layer=2',	-- 1285
	'generated tilemap map=362 z=1 layer=1',	-- 1286
	'generated tilemap map=363 z=0 layer=2',	-- 1287
	'generated tilemap map=363 z=0 layer=1',	-- 1288
	'generated tilemap map=363 z=1 layer=2',	-- 1289
	'generated tilemap map=363 z=1 layer=1',	-- 1290
	'generated tilemap map=364 z=0 layer=2',	-- 1291
	'generated tilemap map=364 z=0 layer=1',	-- 1292
	'generated tilemap map=364 z=1 layer=2',	-- 1293
	'generated tilemap map=364 z=1 layer=1',	-- 1294
	'generated tilemap map=365 z=0 layer=2',	-- 1295
	'generated tilemap map=365 z=0 layer=1',	-- 1296
	'generated tilemap map=365 z=1 layer=2',	-- 1297
	'generated tilemap map=366 z=0 layer=2',	-- 1298
	'generated tilemap map=366 z=0 layer=1',	-- 1299
	'generated tilemap map=366 z=1 layer=2',	-- 1300
	'generated tilemap map=367 z=0 layer=2',	-- 1301
	'generated tilemap map=367 z=0 layer=1',	-- 1302
	'generated tilemap map=367 z=1 layer=2',	-- 1303
	'generated tilemap map=368 z=0 layer=2',	-- 1304
	'generated tilemap map=368 z=0 layer=1',	-- 1305
	'generated tilemap map=368 z=1 layer=2',	-- 1306
	'generated tilemap map=369 z=0 layer=2',	-- 1307
	'generated tilemap map=369 z=0 layer=1',	-- 1308
	'generated tilemap map=369 z=1 layer=2',	-- 1309
	'generated tilemap map=370 z=0 layer=2',	-- 1310
	'generated tilemap map=370 z=0 layer=1',	-- 1311
	'generated tilemap map=370 z=1 layer=2',	-- 1312
	'generated tilemap map=371 z=0 layer=2',	-- 1313
	'generated tilemap map=371 z=0 layer=1',	-- 1314
	'generated tilemap map=371 z=1 layer=2',	-- 1315
	'generated tilemap map=371 z=1 layer=1',	-- 1316
	'generated tilemap map=372 z=0 layer=2',	-- 1317
	'generated tilemap map=372 z=0 layer=1',	-- 1318
	'generated tilemap map=372 z=1 layer=2',	-- 1319
	'generated tilemap map=373 z=0 layer=2',	-- 1320
	'generated tilemap map=373 z=0 layer=1',	-- 1321
	'generated tilemap map=374 z=0 layer=2',	-- 1322
	'generated tilemap map=374 z=0 layer=1',	-- 1323
	'generated tilemap map=375 z=0 layer=2',	-- 1324
	'generated tilemap map=375 z=0 layer=1',	-- 1325
	'generated tilemap map=375 z=1 layer=2',	-- 1326
	'generated tilemap map=375 z=1 layer=1',	-- 1327
	'generated tilemap map=376 z=0 layer=2',	-- 1328
	'generated tilemap map=376 z=0 layer=1',	-- 1329
	'generated tilemap map=377 z=0 layer=2',	-- 1330
	'generated tilemap map=377 z=0 layer=1',	-- 1331
	'generated tilemap map=377 z=1 layer=2',	-- 1332
	'generated tilemap map=377 z=1 layer=1',	-- 1333
	'generated tilemap map=378 z=0 layer=2',	-- 1334
	'generated tilemap map=378 z=0 layer=1',	-- 1335
	'generated tilemap map=378 z=1 layer=2',	-- 1336
	'generated tilemap map=378 z=1 layer=1',	-- 1337
	'generated tilemap map=379 z=0 layer=2',	-- 1338
	'generated tilemap map=379 z=0 layer=1',	-- 1339
	'generated tilemap map=379 z=1 layer=2',	-- 1340
	'generated tilemap map=379 z=1 layer=1',	-- 1341
	'generated tilemap map=380 z=0 layer=2',	-- 1342
	'generated tilemap map=381 z=0 layer=2',	-- 1343
	'generated tilemap map=381 z=0 layer=1',	-- 1344
	'generated tilemap map=382 z=0 layer=2',	-- 1345
	'generated tilemap map=382 z=0 layer=1',	-- 1346
	'generated tilemap map=382 z=1 layer=2',	-- 1347
	'generated tilemap map=382 z=1 layer=1',	-- 1348
	'generated tilemap map=383 z=0 layer=2',	-- 1349
	'generated tilemap map=383 z=0 layer=1',	-- 1350
	'generated tilemap map=383 z=1 layer=2',	-- 1351
	'generated tilemap map=383 z=1 layer=1',	-- 1352
	'generated tilemap map=384 z=0 layer=2',	-- 1353
	'generated tilemap map=384 z=0 layer=1',	-- 1354
	'generated tilemap map=384 z=1 layer=2',	-- 1355
	'generated tilemap map=384 z=1 layer=1',	-- 1356
	'generated tilemap map=385 z=0 layer=2',	-- 1357
	'generated tilemap map=385 z=0 layer=1',	-- 1358
	'generated tilemap map=385 z=1 layer=2',	-- 1359
	'generated tilemap map=385 z=1 layer=1',	-- 1360
	'generated tilemap map=386 z=0 layer=2',	-- 1361
	'generated tilemap map=386 z=0 layer=1',	-- 1362
	'generated tilemap map=386 z=1 layer=2',	-- 1363
	'generated tilemap map=386 z=1 layer=1',	-- 1364
	'generated tilemap map=387 z=0 layer=2',	-- 1365
	'generated tilemap map=387 z=0 layer=1',	-- 1366
	'generated tilemap map=387 z=1 layer=2',	-- 1367
	'generated tilemap map=387 z=1 layer=1',	-- 1368
	'generated tilemap map=388 z=0 layer=2',	-- 1369
	'generated tilemap map=388 z=0 layer=1',	-- 1370
	'generated tilemap map=388 z=1 layer=2',	-- 1371
	'generated tilemap map=388 z=1 layer=1',	-- 1372
	'generated tilemap map=389 z=0 layer=2',	-- 1373
	'generated tilemap map=389 z=0 layer=1',	-- 1374
	'generated tilemap map=389 z=1 layer=2',	-- 1375
	'generated tilemap map=389 z=1 layer=1',	-- 1376
	'generated tilemap map=390 z=0 layer=2',	-- 1377
	'generated tilemap map=390 z=0 layer=1',	-- 1378
	'generated tilemap map=390 z=1 layer=2',	-- 1379
	'generated tilemap map=390 z=1 layer=1',	-- 1380
	'generated tilemap map=391 z=0 layer=2',	-- 1381
	'generated tilemap map=391 z=0 layer=1',	-- 1382
	'generated tilemap map=391 z=1 layer=2',	-- 1383
	'generated tilemap map=391 z=1 layer=1',	-- 1384
	'generated tilemap map=392 z=0 layer=2',	-- 1385
	'generated tilemap map=392 z=0 layer=1',	-- 1386
	'generated tilemap map=392 z=1 layer=2',	-- 1387
	'generated tilemap map=392 z=1 layer=1',	-- 1388
	'generated tilemap map=393 z=0 layer=1',	-- 1389
	'generated tilemap map=394 z=0 layer=2',	-- 1390
	'generated tilemap map=394 z=0 layer=1',	-- 1391
	'generated tilemap map=395 z=0 layer=2',	-- 1392
	'generated tilemap map=395 z=0 layer=1',	-- 1393
	'generated tilemap map=395 z=1 layer=2',	-- 1394
	'generated tilemap map=395 z=1 layer=1',	-- 1395
	'generated tilemap map=396 z=0 layer=2',	-- 1396
	'generated tilemap map=396 z=0 layer=1',	-- 1397
	'generated tilemap map=396 z=1 layer=2',	-- 1398
	'generated tilemap map=396 z=1 layer=1',	-- 1399
	'generated tilemap map=397 z=0 layer=2',	-- 1400
	'generated tilemap map=397 z=0 layer=1',	-- 1401
	'generated tilemap map=397 z=1 layer=2',	-- 1402
	'generated tilemap map=397 z=1 layer=1',	-- 1403
	'generated tilemap map=398 z=0 layer=2',	-- 1404
	'generated tilemap map=398 z=0 layer=1',	-- 1405
	'generated tilemap map=398 z=1 layer=2',	-- 1406
	'generated tilemap map=399 z=0 layer=2',	-- 1407
	'generated tilemap map=399 z=0 layer=1',	-- 1408
	'generated tilemap map=399 z=1 layer=1',	-- 1409
	'generated tilemap map=400 z=0 layer=2',	-- 1410
	'generated tilemap map=400 z=0 layer=1',	-- 1411
	'generated tilemap map=400 z=1 layer=2',	-- 1412
	'generated tilemap map=401 z=0 layer=2',	-- 1413
	'generated tilemap map=401 z=0 layer=1',	-- 1414
	'generated tilemap map=401 z=1 layer=2',	-- 1415
	'generated tilemap map=401 z=1 layer=1',	-- 1416
	'generated tilemap map=402 z=0 layer=2',	-- 1417
	'generated tilemap map=402 z=0 layer=1',	-- 1418
	'generated tilemap map=402 z=1 layer=2',	-- 1419
	'generated tilemap map=402 z=1 layer=1',	-- 1420
	'generated tilemap map=403 z=0 layer=2',	-- 1421
	'generated tilemap map=403 z=0 layer=1',	-- 1422
	'generated tilemap map=403 z=1 layer=2',	-- 1423
	'generated tilemap map=404 z=0 layer=2',	-- 1424
	'generated tilemap map=404 z=0 layer=1',	-- 1425
	'generated tilemap map=404 z=1 layer=2',	-- 1426
	'generated tilemap map=404 z=1 layer=1',	-- 1427
	'generated tilemap map=405 z=0 layer=2',	-- 1428
	'generated tilemap map=405 z=0 layer=1',	-- 1429
	'generated tilemap map=405 z=1 layer=2',	-- 1430
	'generated tilemap map=405 z=1 layer=1',	-- 1431
	'generated tilemap map=406 z=0 layer=2',	-- 1432
	'generated tilemap map=406 z=0 layer=1',	-- 1433
	'generated tilemap map=406 z=1 layer=2',	-- 1434
	'generated tilemap map=406 z=1 layer=1',	-- 1435
	'generated tilemap map=407 z=0 layer=2',	-- 1436
	'generated tilemap map=407 z=0 layer=1',	-- 1437
	'generated tilemap map=407 z=1 layer=2',	-- 1438
	'generated tilemap map=407 z=1 layer=1',	-- 1439
	'generated tilemap map=408 z=0 layer=2',	-- 1440
	'generated tilemap map=408 z=0 layer=1',	-- 1441
	'generated tilemap map=408 z=1 layer=2',	-- 1442
	'generated tilemap map=408 z=1 layer=1',	-- 1443
	'generated tilemap map=409 z=0 layer=2',	-- 1444
	'generated tilemap map=409 z=0 layer=1',	-- 1445
	'generated tilemap map=409 z=1 layer=2',	-- 1446
	'generated tilemap map=409 z=1 layer=1',	-- 1447
	'generated tilemap map=410 z=0 layer=2',	-- 1448
	'generated tilemap map=410 z=0 layer=1',	-- 1449
	'generated tilemap map=410 z=1 layer=2',	-- 1450
	'generated tilemap map=410 z=1 layer=1',	-- 1451
	'generated tilemap map=411 z=0 layer=2',	-- 1452
	'generated tilemap map=411 z=0 layer=1',	-- 1453
	'generated tilemap map=411 z=1 layer=2',	-- 1454
	'generated tilemap map=411 z=1 layer=1',	-- 1455
	'generated tilemap map=412 z=0 layer=2',	-- 1456
	'generated tilemap map=412 z=0 layer=1',	-- 1457
	'generated tilemap map=412 z=1 layer=2',	-- 1458
	'generated tilemap map=412 z=1 layer=1',	-- 1459
	'generated tilemap map=413 z=0 layer=2',	-- 1460
	'generated tilemap map=413 z=0 layer=1',	-- 1461
	'generated tilemap map=413 z=1 layer=2',	-- 1462
	'generated tilemap map=413 z=1 layer=1',	-- 1463
	'generated tilemap map=414 z=0 layer=2',	-- 1464
	'generated tilemap map=414 z=0 layer=1',	-- 1465
	'generated tilemap map=414 z=1 layer=2',	-- 1466
	'generated tilemap map=414 z=1 layer=1',	-- 1467
}
local tilemapBlobIndexForName = table.map(tilemapBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- used by the game and by scripts/getblobs.rua
local dataBlobNameForIndex = {
	[0] = 'battleAnimSets',				-- 0
	'battleAnimEffects',				-- 1
	'battleAnimFrame16x16TileOffsets',	-- 2
	'battleAnimGraphicsSets2bpp',		-- 3
	'battleAnimGraphicsSets3bpp',		-- 4
	'battleAnimFrame16x16Tiles',		-- 5
	'battleAnimScriptOffsets',			-- 6
	'battleAnimScripts',				-- 7
	'worldTilePropLayout',				-- 8	-- this is for cube-world's 6 sides 6x144x144xU32
	'monsterSprites',					-- 9
	'map0_tileprops',					-- 10 - map0_tileprops uint16_t[256] - WoB's tile props table
	'map1_tileprops',					-- 11 - map1_tileprops uint16_t[256] - WoR's " " " "
	'map0_layout',						-- 12 - map0_layout uint8_t[256][256] - WoB's 256x256 tile data
	'map1_layout',						-- 13 - map1_layout uint8_t[256][256] - WoR's " " " "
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

	-- generated from scripts/build-prelim-tilemaps.rua ...

	'generated tileset world 0',	-- 35 (matches World of Balance #28)
	'generated tileset world 1',	-- 36 (matches World of Ruin #29)
	'generated tileset world 2',	-- 37
	'generated tileset 25 z 0 gfxs 42 17 27 0',	-- 38
	'generated tileset 25 z 1 gfxs 42 17 27 0',	-- 39
	'generated tileset 26 z 0 gfxs 42 17 27 0',	-- 40
	'generated tileset 26 z 1 gfxs 42 17 27 0',	-- 41
	'generated tileset 50 z 0 gfxs 61 62 79 62',	-- 42
	'generated tileset 50 z 1 gfxs 61 62 79 62',	-- 43
	'generated tileset 51 z 0 gfxs 61 62 79 62',	-- 44
	'generated tileset 52 z 0 gfxs 61 59 60 60',	-- 45
	'generated tileset 52 z 1 gfxs 61 59 60 60',	-- 46
	'generated tileset 52 z 0 gfxs 61 59 60 62',	-- 47
	'generated tileset 52 z 1 gfxs 61 59 60 62',	-- 48
	'generated tileset 39 z 0 gfxs 4 5 52 7',	-- 49
	'generated tileset 39 z 1 gfxs 4 5 52 7',	-- 50
	'generated tileset 40 z 0 gfxs 4 5 52 7',	-- 51
	'generated tileset 40 z 1 gfxs 4 5 52 7',	-- 52
	'generated tileset 16 z 0 gfxs 25 17 27 26',	-- 53
	'generated tileset 16 z 1 gfxs 25 17 27 26',	-- 54
	'generated tileset 17 z 0 gfxs 25 17 27 26',	-- 55
	'generated tileset 17 z 1 gfxs 25 17 27 26',	-- 56
	'generated tileset 23 z 0 gfxs 34 0 31 32',	-- 57
	'generated tileset 23 z 1 gfxs 34 0 31 32',	-- 58
	'generated tileset 49 z 0 gfxs 34 0 31 32',	-- 59
	'generated tileset 53 z 0 gfxs 10 30 31 32',	-- 60
	'generated tileset 53 z 1 gfxs 10 30 31 32',	-- 61
	'generated tileset 20 z 0 gfxs 10 30 31 32',	-- 62
	'generated tileset 20 z 1 gfxs 10 30 31 32',	-- 63
	'generated tileset 19 z 0 gfxs 10 30 31 32',	-- 64
	'generated tileset 19 z 1 gfxs 10 30 31 32',	-- 65
	'generated tileset 9 z 0 gfxs 14 49 14 14',	-- 66
	'generated tileset 9 z 1 gfxs 14 49 14 14',	-- 67
	'generated tileset 38 z 0 gfxs 14 49 14 14',	-- 68
	'generated tileset 38 z 1 gfxs 14 49 14 14',	-- 69
	'generated tileset 0 z 0 gfxs 0 0 0 0',	-- 70
	'generated tileset 0 z 1 gfxs 0 0 0 0',	-- 71
	'generated tileset 5 z 0 gfxs 10 11 7 8',	-- 72
	'generated tileset 5 z 1 gfxs 10 11 7 8',	-- 73
	'generated tileset 6 z 0 gfxs 10 11 7 8',	-- 74
	'generated tileset 6 z 1 gfxs 10 11 7 8',	-- 75
	'generated tileset 0 z 0 gfxs 0 1 2 3',	-- 76
	'generated tileset 0 z 1 gfxs 0 1 2 3',	-- 77
	'generated tileset 10 z 0 gfxs 15 16 17 18',	-- 78
	'generated tileset 10 z 1 gfxs 15 16 17 18',	-- 79
	'generated tileset 11 z 0 gfxs 15 16 17 18',	-- 80
	'generated tileset 11 z 1 gfxs 15 16 17 18',	-- 81
	'generated tileset 31 z 0 gfxs 15 16 17 18',	-- 82
	'generated tileset 31 z 1 gfxs 15 16 17 18',	-- 83
	'generated tileset 32 z 0 gfxs 15 16 17 18',	-- 84
	'generated tileset 32 z 1 gfxs 15 16 17 18',	-- 85
	'generated tileset 0 z 0 gfxs 0 1 53 64',	-- 86
	'generated tileset 0 z 1 gfxs 0 1 53 64',	-- 87
	'generated tileset 42 z 0 gfxs 0 1 53 64',	-- 88
	'generated tileset 46 z 0 gfxs 14 49 14 14',	-- 89
	'generated tileset 46 z 1 gfxs 14 49 14 14',	-- 90
	'generated tileset 18 z 0 gfxs 28 29 47 50',	-- 91
	'generated tileset 18 z 1 gfxs 28 29 47 50',	-- 92
	'generated tileset 37 z 0 gfxs 28 29 47 50',	-- 93
	'generated tileset 7 z 0 gfxs 12 13 8 19',	-- 94
	'generated tileset 7 z 1 gfxs 12 13 8 19',	-- 95
	'generated tileset 8 z 0 gfxs 12 13 8 19',	-- 96
	'generated tileset 8 z 1 gfxs 12 13 8 19',	-- 97
	'generated tileset 1 z 0 gfxs 4 5 52 7',	-- 98
	'generated tileset 1 z 1 gfxs 4 5 52 7',	-- 99
	'generated tileset 2 z 0 gfxs 4 5 52 7',	-- 100
	'generated tileset 2 z 1 gfxs 4 5 52 7',	-- 101
	'generated tileset 18 z 0 gfxs 28 29 53 50',	-- 102
	'generated tileset 18 z 1 gfxs 28 29 53 50',	-- 103
	'generated tileset 44 z 0 gfxs 28 29 53 50',	-- 104
	'generated tileset 44 z 1 gfxs 28 29 53 50',	-- 105
	'generated tileset 15 z 0 gfxs 23 24 0 17',	-- 106
	'generated tileset 15 z 1 gfxs 23 24 0 17',	-- 107
	'generated tileset 33 z 0 gfxs 14 17 18 5',	-- 108
	'generated tileset 33 z 1 gfxs 14 17 18 5',	-- 109
	'generated tileset 12 z 0 gfxs 20 5 5 5',	-- 110
	'generated tileset 12 z 1 gfxs 20 5 5 5',	-- 111
	'generated tileset 13 z 0 gfxs 21 22 17 0',	-- 112
	'generated tileset 13 z 1 gfxs 21 22 17 0',	-- 113
	'generated tileset 14 z 0 gfxs 21 22 17 0',	-- 114
	'generated tileset 14 z 1 gfxs 21 22 17 0',	-- 115
	'generated tileset 3 z 0 gfxs 0 51 9 1',	-- 116
	'generated tileset 3 z 1 gfxs 0 51 9 1',	-- 117
	'generated tileset 4 z 0 gfxs 0 51 9 1',	-- 118
	'generated tileset 4 z 1 gfxs 0 51 9 1',	-- 119
	'generated tileset 55 z 0 gfxs 65 41 66 18',	-- 120
	'generated tileset 55 z 1 gfxs 65 41 66 18',	-- 121
	'generated tileset 56 z 0 gfxs 65 41 66 18',	-- 122
	'generated tileset 18 z 0 gfxs 28 29 53 64',	-- 123
	'generated tileset 18 z 1 gfxs 28 29 53 64',	-- 124
	'generated tileset 42 z 0 gfxs 28 29 53 64',	-- 125
	'generated tileset 24 z 0 gfxs 38 39 40 74',	-- 126
	'generated tileset 24 z 1 gfxs 38 39 40 74',	-- 127
	'generated tileset 45 z 0 gfxs 38 39 40 74',	-- 128
	'generated tileset 45 z 1 gfxs 38 39 40 74',	-- 129
	'generated tileset 15 z 0 gfxs 23 24 0 0',	-- 130
	'generated tileset 15 z 1 gfxs 23 24 0 0',	-- 131
	'generated tileset 1 z 0 gfxs 4 5 6 7',	-- 132
	'generated tileset 1 z 1 gfxs 4 5 6 7',	-- 133
	'generated tileset 2 z 0 gfxs 4 5 6 7',	-- 134
	'generated tileset 2 z 1 gfxs 4 5 6 7',	-- 135
	'generated tileset 33 z 0 gfxs 14 17 18 4',	-- 136
	'generated tileset 33 z 1 gfxs 14 17 18 4',	-- 137
	'generated tileset 27 z 0 gfxs 43 44 6 7',	-- 138
	'generated tileset 27 z 1 gfxs 43 44 6 7',	-- 139
	'generated tileset 28 z 0 gfxs 43 44 6 7',	-- 140
	'generated tileset 28 z 1 gfxs 43 44 6 7',	-- 141
	'generated tileset 71 z 0 gfxs 73 3 15 15',	-- 142
	'generated tileset 71 z 1 gfxs 73 3 15 15',	-- 143
	'generated tileset 72 z 0 gfxs 73 3 15 15',	-- 144
	'generated tileset 72 z 1 gfxs 73 3 15 15',	-- 145
	'generated tileset 71 z 0 gfxs 73 3 75 75',	-- 146
	'generated tileset 71 z 1 gfxs 73 3 75 75',	-- 147
	'generated tileset 72 z 0 gfxs 73 3 75 75',	-- 148
	'generated tileset 72 z 1 gfxs 73 3 75 75',	-- 149
	'generated tileset 29 z 0 gfxs 45 11 57 8',	-- 150
	'generated tileset 29 z 1 gfxs 45 11 57 8',	-- 151
	'generated tileset 30 z 0 gfxs 45 11 57 8',	-- 152
	'generated tileset 30 z 1 gfxs 45 11 57 8',	-- 153
	'generated tileset 57 z 0 gfxs 67 55 69 70',	-- 154
	'generated tileset 57 z 1 gfxs 67 55 69 70',	-- 155
	'generated tileset 59 z 0 gfxs 67 55 69 70',	-- 156
	'generated tileset 59 z 1 gfxs 67 55 69 70',	-- 157
	'generated tileset 57 z 0 gfxs 67 55 68 57',	-- 158
	'generated tileset 57 z 1 gfxs 67 55 68 57',	-- 159
	'generated tileset 58 z 0 gfxs 67 55 68 57',	-- 160
	'generated tileset 58 z 1 gfxs 67 55 68 57',	-- 161
	'generated tileset 61 z 0 gfxs 72 17 27 18',	-- 162
	'generated tileset 61 z 1 gfxs 72 17 27 18',	-- 163
	'generated tileset 62 z 0 gfxs 72 17 27 18',	-- 164
	'generated tileset 62 z 1 gfxs 72 17 27 18',	-- 165
	'generated tileset 34 z 0 gfxs 54 55 56 58',	-- 166
	'generated tileset 34 z 1 gfxs 54 55 56 58',	-- 167
	'generated tileset 67 z 0 gfxs 54 55 56 58',	-- 168
	'generated tileset 67 z 1 gfxs 54 55 56 58',	-- 169
	'generated tileset 43 z 0 gfxs 35 36 66 79',	-- 170
	'generated tileset 43 z 1 gfxs 35 36 66 79',	-- 171
	'generated tileset 41 z 0 gfxs 35 36 66 79',	-- 172
	'generated tileset 41 z 1 gfxs 35 36 66 79',	-- 173
	'generated tileset 41 z 0 gfxs 35 36 66 0',	-- 174
	'generated tileset 41 z 1 gfxs 35 36 66 0',	-- 175
	'generated tileset 43 z 0 gfxs 35 36 66 0',	-- 176
	'generated tileset 43 z 1 gfxs 35 36 66 0',	-- 177
	'generated tileset 43 z 0 gfxs 35 36 66 62',	-- 178
	'generated tileset 43 z 1 gfxs 35 36 66 62',	-- 179
	'generated tileset 41 z 0 gfxs 35 36 66 62',	-- 180
	'generated tileset 41 z 1 gfxs 35 36 66 62',	-- 181
	'generated tileset 47 z 0 gfxs 54 55 56 57',	-- 182
	'generated tileset 47 z 1 gfxs 54 55 56 57',	-- 183
	'generated tileset 48 z 0 gfxs 54 55 56 57',	-- 184
	'generated tileset 48 z 1 gfxs 54 55 56 57',	-- 185
	'generated tileset 63 z 0 gfxs 54 55 56 78',	-- 186
	'generated tileset 63 z 1 gfxs 54 55 56 78',	-- 187
	'generated tileset 67 z 0 gfxs 54 55 56 78',	-- 188
	'generated tileset 67 z 1 gfxs 54 55 56 78',	-- 189
	'generated tileset 47 z 0 gfxs 54 55 56 58',	-- 190
	'generated tileset 47 z 1 gfxs 54 55 56 58',	-- 191
	'generated tileset 48 z 0 gfxs 54 55 56 58',	-- 192
	'generated tileset 48 z 1 gfxs 54 55 56 58',	-- 193
	'generated tileset 64 z 0 gfxs 14 49 14 14',	-- 194
	'generated tileset 64 z 1 gfxs 14 49 14 14',	-- 195
	'generated tileset 21 z 0 gfxs 10 11 33 8',	-- 196
	'generated tileset 21 z 1 gfxs 10 11 33 8',	-- 197
	'generated tileset 22 z 0 gfxs 10 11 33 8',	-- 198
	'generated tileset 22 z 1 gfxs 10 11 33 8',	-- 199
	'generated tileset 73 z 0 gfxs 25 46 81 17',	-- 200
	'generated tileset 73 z 1 gfxs 25 46 81 17',	-- 201
	'generated tileset 74 z 0 gfxs 25 46 81 17',	-- 202
	'generated tileset 74 z 1 gfxs 25 46 81 17',	-- 203
	'generated tileset 54 z 0 gfxs 63 49 0 0',	-- 204
	'generated tileset 54 z 1 gfxs 63 49 0 0',	-- 205
	'generated tileset 41 z 0 gfxs 35 36 66 53',	-- 206
	'generated tileset 41 z 1 gfxs 35 36 66 53',	-- 207
	'generated tileset 68 z 0 gfxs 35 36 66 53',	-- 208
	'generated tileset 70 z 0 gfxs 37 5 6 7',	-- 209
	'generated tileset 41 z 0 gfxs 35 36 66 64',	-- 210
	'generated tileset 41 z 1 gfxs 35 36 66 64',	-- 211
	'generated tileset 68 z 0 gfxs 35 36 66 64',	-- 212
	'generated tileset 35 z 0 gfxs 48 49 0 0',	-- 213
	'generated tileset 35 z 1 gfxs 48 49 0 0',	-- 214
	'generated tileset 36 z 0 gfxs 48 49 0 0',	-- 215
	'generated tileset 65 z 0 gfxs 75 76 14 77',	-- 216
	'generated tileset 65 z 1 gfxs 75 76 14 77',	-- 217
	'generated tileset 66 z 0 gfxs 75 76 14 77',	-- 218
	'generated tileset 66 z 1 gfxs 75 76 14 77',	-- 219
	'generated tileset 60 z 0 gfxs 28 71 0 0',	-- 220
	'generated tileset 60 z 1 gfxs 28 71 0 0',	-- 221
	'generated tileset 44 z 0 gfxs 28 29 80 0',	-- 222
	'generated tileset 44 z 1 gfxs 28 29 80 0',	-- 223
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

	-- generated from scripts/build-stages.lua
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
}
local voxelmapIndexForName = table.map(voxelmapNameForIndex, |name, i| (i, name)):setmetatable(nil)

return {
	tilemapBlobNameForIndex = tilemapBlobNameForIndex,
	tilemapBlobIndexForName = tilemapBlobIndexForName,
	dataBlobNameForIndex = dataBlobNameForIndex,
	dataBlobIndexForName = dataBlobIndexForName,
	mesh3DNameForIndex = mesh3DNameForIndex,
	mesh3DIndexForName = mesh3DIndexForName,
	sheetBlobIndexForName = sheetBlobIndexForName,
	paletteBlobIndexForName = paletteBlobIndexForName,
	voxelmapNameForIndex = voxelmapNameForIndex,
	voxelmapIndexForName = voxelmapIndexForName,
}
