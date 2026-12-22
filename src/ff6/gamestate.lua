local range = require 'ext.range'
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local defs = require 'defs'

-- the event script glue layer and battle script glue layer have some overlaps...
-- maybe I should rename this to src/ff6/common or util or env-common something...
-- maybe I shouldn't put all the functions in gameState?
-- or maybe I should give it a metatable for when I do load/save?

-- holds game-state flags
-- and client
local gameState = setmetatable({}, {__index=_G})
setfenv(1, gameState)

-- I'll store the master list here separately
--client.ents will hold 1-16 BattleEnt objects for your team characters
-- ... and 17 for the view


-- this is turning into a generic constants file...
maxArmies = 7
viewArmyIndex = 8	-- ... army #8 will be for view (always on current map)
airshipArmyIndex = 9	-- ... army #9 will be for airship (always on world 1 or 2)
numSwitchingParties = 3	-- only switch 3 parties at once

-- keys 0 thru 63 <-> flags 0 thru 511
treasureFlagBytes = {}

treasureFlagSet = |flagIndex, value|do
	local k = flagIndex>>3
	local mask = 1<<(flagIndex&7)
	treasureFlagBytes[k] = treasureFlagBytes[k] or 0
	if value then
		treasureFlagBytes[k] |= mask
	else
		treasureFlagBytes[k] &= ~mask
	end
end

treasureFlagGet = |flagIndex|do
	return 0 ~= 1 & ((treasureFlagBytes[flagIndex>>3] or 0) >> (flagIndex&7))
end

-- keys 0 thru 223 <-> flags 0 thru 1791
-- first 0x60 are map flags, next 0x80 are npc flags
-- this table is 0-based
-- TODO should've called these "eventFlag*" instead of eventFlag
eventFlagBytes = {}

-- there's 768 map flags, 1024 npc flags, total 1792 bits = 224 bytes
eventFlagIndex = {
	intro_terra = 1,	-- set in arvis' house when you regain control
	intro_locke = 3,
	intro_edgar = 4,
	intro_sabin = 5,
	FigaroCastle_Kefka = 6,
	FigaroCastle_Sabin = 7,
	FigaroCastle_followLocke = 8,
	-- 9 == unused
	SouthFigaro_shadowInPub = 10,
	SouthFigaro_introShadow = 11,
	-- 12 == unused
	MtKolts_Vargas1 = 13,
	MtKolts_Vargas2 = 14,
	MtKolts_Vargas3 = 15,
	MtKolts_VargasBattle = 16,
	ReturnersHideout_meetBanon = 17,
	ReturnersHideout_meetBanon2 = 18,	-- set at same time as 17, tested in 108 & 109 start for map music, but also used to test for "who put this note here?!"
	ReturnersHideout_BanonsPlan = 19,
	ReturnersHideout_decline1 = 20,
	ReturnersHideout_decline2 = 21,
	ReturnersHideout_decline3 = 22,
	ReturnersHideout_woundedReturner = 23,
	ReturnersHideout_BanonJoined = 24,
	LeteRiver_firstBattle = 25,
	LeteRiver_UltrosBattle = 26,
	SouthFigaro_introCeles = 27,
	SouthFigaro_CelesNamed = 28,
	SouthFigaro_CelesRescued = 29,
	SouthFigaroCave_TunnelArm = 30,
	Narshe_BanonGuard = 31,
	Narshe_SecretEntrance = 32,
	Narshe_BanonElder = 33,
	GausDad_Stove = 34,
	-- 35 = unused
	ShadowsDream1 = 36,
	-- 37 = unused
	ShadowsDream2 = 38,
	ShadowsDream3 = 39,
	ShadowsDream4 = 40,
	intro_KefkasTower = 41,
	FloatingIsland_MetShadow = 42,
	ImperialCamp_Leo2 = 43,
	ImperialCamp_Kefka1 = 44,
	ImperialCamp_Kefka2 = 45,
	ImperialCamp_Kefka3 = 46,
	ImperialCamp_Kefka4 = 47,
	Doma_introCyan = 48,
	Doma_kingDead = 49,
	Doma_CyansFamilyDead = 50,
	ImperialCamp_Cyan1 = 51,
	ImperialCamp_Cyan2 = 52,
	ImperialCamp_Cyan3 = 53,
	ImperialCamp_Cyan4 = 54,
	ImperialCamp_AfterEscape = 55,
	PhantomTrain_intro = 56,
	PhantomTrain_trainDeparted = 57,
	PhantomTrain_trainGone = 58,
	PhantomTrain_finalBattle = 59,
	BarenFalls_intro = 60,
	PhantomTrain_enteredSeatingCar = 61,
	-- 62 = unused
	intro_gau = 63,
	-- 64 = unused
	CrescentMountain_DivingHelmetFound = 65,
	-- 66 = unused
	Nikeah_CyanAndHooker = 67,
	Nikeah_travelToNarshe = 68,
	Narshe_after3fork = 69,
	Narshe_afterKefkaBattle = 70,	--  only set once in event-script, never read
	Narshe_followTerra = 71,
	FigaroCastle_gotEdgar = 72,	-- "SabinWandering" in everything8215/ff6tools, but seems this is the determining whether we have access to "go to kohlingen?" ... maybe it's can-wander and can-go-to-kohlingen?
	FigaroCastle_EdgarAndSabin = 73,
	SouthFigaro_SabinAndDuncansWife = 74,
	Kohlingen_Rachel = 75,
	Kohlingen_CrazyMan = 76,
	Kohlingen_RachelFlashbackDone = 77,
	-- 78 = unused
	Kohlingen_CrazyManFlashbackDone = 79,
	-- 80 = unused
	-- 81 = unused
	-- 82 = unused
	Zozo_introRamuh = 83,
	Zozo_RamuhGone = 84,

	-- 93 affects Narshe
	SouthernContinent_Landed = 94,
	MagitekFactory_KefkaAndEspers = 95,
	MagitekFactory_IfritShiva = 96,

	MagitekFactory_KefkaAndCeles = 104,
	MagitekFactory_TrainRideStart = 105,
	MagitekFactory_TrainRideEnd = 106,
	MagitekFactory_craneBattle = 107,
	Esperville_intro = 108,
	Esperville_MaduinMadonna = 109,
	Esperville_TerraBorn = 110,

	Esperville_done = 112,

	-- 118 affects Narshe, affects dialog incl Lone Wolf

	CaveToSealedGate_AirshipParked = 121,
	CaveToSealedGate_AirshipCrashed = 122,
	Vector_AfterEsperAttack = 123,
	Vector_BeforeBanquet = 124,
	Vector_AfterBanquet = 125,
	intro_umaro = 126,
	KefkasTower_RockSlide = 127,
	KefkasTower_Gate = 128,
	Blackjack_CidAndSetzer = 129,

	Albrook_BoardedShip = 131,

	Albrook_MeetLeo = 133,
	Albrook_TerraAndLeo = 134,
	Albrook_LockeAndCeles = 135,

	Albrook_ReachedIsland = 137,

	Thamasa_FireKid = 139,
	Thamasa_CureKid = 140,
	Thamasa_StragoAndRelmNamed = 141,
	Thamasa_WokeUpAtInn = 142,
	Thamasa_BurningBuilding = 143,
	Thamasa_FlameEater = 144,
	Thamasa_ToEsperCave = 145,
	Thamasa_ShadowLeft = 146,

	EsperCave_Ultros = 149,
	EsperCave_Statues2 = 150,	-- set same as 151 and never touched again
	EsperCave_Statues = 151,
	WoB_EsperCaveVisible = 152,
	EsperCave_MetEspers = 153,
	Albrook_ShadowsMusic = 154,
	Thamasa_FoughtKefka = 155,
	Thamasa_LeosGrave = 156,
	Thamasa_Completed = 157,
	FloatingIsland_CanAccess = 158,
	FloatingIsland_CannotAccess = 159,
	FloatingIsland_IAF = 160,

	FloatingIsland_ShadowDied = 163,
	inWoR = 164,

	HidePartyOnMap10 = 166,
	WoRNikeah_CrimsonRobber1 = 167,
	WoRNikeah_CrimsonRobber2 = 168,
	WoRNikeah_CrimsonRobber3 = 169,
	WoRNikeah_CrimsonRobber4 = 170,
	WoRNikeah_CrimsonRobberLeftCafe = 171,
	WoRNikeah_CrimsonRobbersSailing = 172,
	WoRSouthFigaroCave_Music = 173,
	WoRSouthFigaroCave_Noise1 = 174,
	WoRSouthFigaroCave_Noise2 = 175,
	WoRSouthFigaroCave_Noise3 = 176,
	WoRSouthFigaroCave_RecoverySpring = 177,
	SolitaryIsland_FoundDeadCid = 178,
	SolitaryIsland_CidRecovered = 179,
	SolitaryIsland_CidDied = 180,

	WoRNarshe_GotRagnarok = 182,

	WoRNarshe_GotCursedShield = 184,

	FantaicsTower_GotStrago = 186,

	KefkasTower_Guardian = 188,
	KefkasTower_Inferno = 189,
	WoRMobliz_TerraKatarinMissing = 190,
	WoRMobliz_gotTerra = 191,

	DarylsTomb_DLRO = 194,
	DarylsTomb_ERAU = 195,
	DarylsTomb_QSSI = 196,
	DarylsTomb_WEHT = 197,
	WoRFigaroCastle_gotEdgar = 198,
	WoRFigaroCastle_Tentacles = 199,
	AncientCastle_gotOdin = 200,

	WoRKohlingen_gotSetzer = 202,
	DarylsTomb_openedEntrance = 203,
	DarylsTomb_Flashback = 204,
	DarylsTomb_GotFalcon = 205,

	KefkasTower_twoDoorways = 208,

	MtZozo_gotCyan = 210,

	GogosCave_gotGogo = 212,

	PhoenixCave_gotLocke = 215,

	OwzersHouse_gotStarlet = 217,
	DomaCastle_CyansDream = 218,

	WoRFigaroCastleIsWest = 220,

	FigaroCastle_onFire = 222,

	SabinsHouse_EdgarDlg = 256,
	SouthFigaro_MerchantToOldMan = 257,
	SouthFigaro_MerchantToPub = 258,
	SouthFigaro_LockeIsGreenSoldier = 259,
	SouthFigaro_LockeIsMerchant = 260,
	SouthFigaro_occupied = 261,
	WoRFigaroCastleIsEast = 262,
	SouthFigaro_deliveredCider = 263,
	SouthFigaroCave_guardLeaves = 264,

	MtKolts_VargasJumpsDown = 266,
	WoBFigaroCastleIsEast = 267,		-- aka next to Narshe
	WoBFigaroCastleIsWest = 268,		-- aka next to Kohlingen
	SouthFigaro_WoundTheClock = 269,
	Jidoor_NamedSetzer = 270,

	OperaHouse_UltrosIntro = 272,
	OperaHouse_PerformanceSuccess = 273,
	DaryslTomb_solvedPuzzle = 274,
	OperaHouse_failed1x = 275,
	OperaHouse_failed2x = 276,
	OperaHouse_failed3x = 277,
	Esperville_event1 = 278,
	Esperville_event2 = 279,
	Esperville_event3 = 280,
	OperaHouse_ShadowLeft = 281,

	SouthFigaroCave_JumpOnTurtle = 291,
	partyCount_notEmpty = 292,
	partyCount_bit1 = 293,
	partyCount_bit0 = 294,
	disableWarp = 295,		-- "disable warp" according to everything8215/ff6tool (and not in /ff6), but why is it a condition tested for figaro castle submerge/emerge?
	NarsheGuards1 = 296,
	NarsheGuards2 = 297,
	NarsheGuards3 = 298,
	Narshe_EnteredCave = 299,
	Narshe_WhelkGate = 300,
	-- 301 affects Narshe
	NarsheCaves_GotHer = 302,
	NarsheCaves_3Way_DoBattle = 303,
	NarsheGuards4 = 304,
	NarsheGuards5 = 305,
	Narshe_KefkaBattle_Started = 306,	-- only used in map22
	somethingAboutSavePoints_307 = 307,
	howToRideChocobo = 308,
	Narshe_Whelk = 309,

	Narshe_afterKefkaBattle2 = 313,	-- set same as 70, only used in map22, but this is read in map22 start

	-- 318-328 are used by kefka narshe battle soldier npcs 9-20
	Narshe_KefkaBattle_Soldier1 = 318,
	Narshe_KefkaBattle_Soldier2 = 319,
	Narshe_KefkaBattle_Soldier3 = 320,
	Narshe_KefkaBattle_Soldier4 = 321,
	Narshe_KefkaBattle_Soldier5 = 322,
	Narshe_KefkaBattle_Soldier6 = 323,
	Narshe_KefkaBattle_Soldier7 = 324,
	Narshe_KefkaBattle_Soldier8 = 325,
	Narshe_KefkaBattle_Soldier9 = 326,
	Narshe_KefkaBattle_Soldier10 = 327,
	Narshe_KefkaBattle_Soldier11 = 328,

	ImperialCamp_Scene1 = 337,

	Jidoor_boughtZoneseek = 364,
	Jidoor_boughtGolem = 365,
	WoRCrescentMountain_switch = 366,
	Airship_learnedControls = 367,
	Airship_ready = 368,

	-- if these are set then diving helmet stuff is skipped
	--388 searching for Gau's shiny treasure touch0
	--389 searching for Gau's shiny treasure touch1
	--390 searching for Gau's shiny treasure touch2

	-- also Lete river?
	Airship_IdlePartyVisible = 374,

	--379 searching for Gau's shiny treasure touch3

	charSwitch_terra = 416,		-- 16 flags, 416-431 - used in charSwitch() based on which characters are present
	charSwitch_locke = 417,
	charSwitch_cyan = 418,
	charSwitch_shadow = 419,
	charSwitch_edgar = 420,
	charSwitch_sabin = 421,
	charSwitch_celes = 422,
	charSwitch_strago = 423,
	charSwitch_relm = 424,
	charSwitch_setzer = 425,
	charSwitch_mog = 426,
	charSwitch_gau = 427,
	charSwitch_gogo = 428,
	charSwitch_umaro = 429,
	charSwitch_char15 = 430,
	charSwitch_char16 = 431,
	partyDirUp = 432,			-- 4 flags, 432-435
	partyDirRight = 433,
	partyDirDown = 434,
	partyDirLeft = 435,
	pressedA = 436,
	-- set many times, tested many times, only cleared by map 49 (narshe security checkpoint) npcs 0,1,2,3,4,5,7
	-- gets cleared when you open "save" menu in the world map.
	clearWhenPartySteps = 437,
	mapObjNeedsLoad = 438,		-- everything8215/ff6/notes/field-ram.txt $1EB6 has ??? after it...
	serpentTrench_arrowDir = 439,	-- false = right, true = left
	WorldMap_AltMusic = 440,
	airshipIsVisible = 441,
	airshipIsOnGround = 442,
	partyIsOnVeldt = 443,

	notEnoughGP = 446,
	partyIsOnASavePoint = 447,

	disableSprintShoes = 449,
	disableMainMenu = 450,

	enableCharacterPortraits = 454,

	--Narshe3Day_something = 458 (toggled when party switching is toggled)
	Thamasa_RelmsMusic = 459,
	songOverride = 460,
	disableRandomBattles = 461,	-- set by 'WarpAnimation' to false, never reset ever
	enablePartySwitching = 462,
	mapEventRunning = 463,
	rareItem_cider = 464,			-- 28 flags, 464-491 (484- are unused)
	rareItem_oldClockKey = 465,
	rareItem_yummyFish = 466,
	rareItem_normalFish = 467,
	rareItem_rottenFish = 468,
	rareItem_fish = 469,			-- ??? worse than rotten fish? what is this, poison fish?  poisson fish?
	rareItem_lumpOfMetal = 470,
	rareItem_lolasLetter = 471,
	rareItem_coral = 472,
	rareItem_cyansBooks = 473,
	rareItem_royalLetter = 474,
	rareItem_rustRid = 475,
	rareItem_autograph = 476,
	rareItem_manicure = 477,
	rareItem_operaRecord = 478,
	rareItem_magnifyingGlass = 479,
	rareItem_eerieStone = 480,
	rareItem_oddPicture = 481,
	rareItem_dullPicture = 482,
	rareItem_pendant = 483,
	rareItem_unused_20 = 484,
	rareItem_unused_21 = 485,
	rareItem_unused_22 = 486,
	rareItem_unused_23 = 487,
	rareItem_unused_24 = 488,
	rareItem_unused_25 = 489,
	rareItem_unused_26 = 490,
	rareItem_unused_27 = 491,

	Colosseum_SelectedValidItem = 494,
	Colosseum_FightingShadow = 495,
	localControl = 496,			-- 16 flags, 496-511 = local control flags
	-- (localControl needs to be 'false' for sabin's house npc to talk to you)
	-- (localControl needs to be 'false' for the phantom train caboose scene to play out...)
	-- local to what?
	-- should I clear on map change? clear on battle?
	-- clear on event stop (no, because then all the events that test for its existence would be moot)
	localControl2 = 497,
	localControl3 = 498,
	localControl4 = 499,
	localControl5 = 500,
	localControl6 = 501,
	localControl7 = 502,
	localControl8 = 503,
	localControl9 = 504,
	localControl10 = 505,
	localControl11 = 506,
	localControl12 = 507,
	localControl13 = 508,
	localControl14 = 509,
	localControl15 = 510,
	localControl16 = 511,
	VectorBanquet_talkedTo2 = 512,
	VectorBanquet_talkedTo3 = 513,
	VectorBanquet_talkedTo4 = 514,
	VectorBanquet_talkedTo5 = 515,
	VectorBanquet_talkedTo6 = 516,
	VectorBanquet_talkedTo7 = 517,
	VectorBanquet_talkedTo8 = 518,
	VectorBanquet_talkedTo9 = 519,
	VectorBanquet_talkedTo10 = 520,
	VectorBanquet_talkedTo11 = 521,
	VectorBanquet_talkedTo12 = 522,
	VectorBanquet_talkedTo13 = 523,
	VectorBanquet_talkedTo14 = 524,
	VectorBanquet_talkedTo15 = 525,
	VectorBanquet_talkedTo16 = 526,
	VectorBanquet_talkedTo17 = 527,
	VectorBanquet_talkedTo18 = 528,
	VectorBanquet_talkedTo19 = 529,
	VectorBanquet_talkedTo20 = 530,
	VectorBanquet_talkedTo21 = 531,
	VectorBanquet_talkedTo22 = 532,
	VectorBanquet_talkedTo23 = 533,
	VectorBanquet_talkedTo24 = 534,
	VectorBanquet_talkedSoldier1 = 535,
	VectorBanquet_talkedSoldier2 = 536,
	VectorBanquet_talkedSoldier3 = 537,
	VectorBanquet_talkedSoldier4 = 538,
	VectorBanquet_talkedSoldier5 = 539,
	VectorBanquet_talkedSoldier6 = 540,
	VectorBanquet_talkedSoldier7 = 541,
	VectorBanquet_talkedSoldier8 = 542,
	VectorBanquet_talkedSoldier9 = 543,
	VectorBanquet_talkedSoldier10 = 544,
	VectorBanquet_talkedSoldier11 = 545,
	VectorBanquet_talkedSoldier12 = 546,
	VectorBanquet_talkedSoldier13 = 547,
	VectorBanquet_talkedSoldier14 = 548,
	VectorBanquet_talkedSoldier15 = 549,
	VectorBanquet_talkedSoldier16 = 550,
	VectorBanquet_talkedSoldier17 = 551,
	VectorBanquet_talkedSoldier18 = 552,
	VectorBanquet_talkedSoldier19 = 553,
	VectorBanquet_talkedSoldier20 = 554,
	VectorBanquet_talkedSoldier21 = 555,
	VectorBanquet_talkedSoldier22 = 556,
	VectorBanquet_talkedSoldier23 = 557,
	VectorBanquet_talkedSoldier24 = 558,
	-- 559 affects Narshe
	-- 569 affects Narshe
	-- 570 affects Narshe
	-- 571 affects Narshe
	-- 572 affects Narshe
	-- 573 affects Narshe

	-- 582 = used with airship, set in AirshipDeck(), set when you're on the airship?
	--

	WoB_UnusedUmaroCave = 633,

	Mobliz_letterRead = 638,	-- maybe
	--Mobliz_letterHidden = 648,	-- maybe

	WoRZozo_RustRidForSale = 664,
	MtZozo_StormDragonFlying = 665,
	MtZozo_StormDragonBeat = 666,

	timer1 = 683,		-- 4 flags, 683-686
	timer2 = 684,
	timer3 = 685,
	timer4 = 686,

	continueMusicDuringBattle = 700,
	--701 = BlackjackGround sets before switching to map 3, which checks it and hides leader if it's set (and clears it)

	Ending_enableFadeBars= 704,

	party1_flag1 = 708,
	party1_flag2 = 709,
	party1_flag3 = 710,
	party1_flag4 = 711,
	party2_flag1 = 712,
	party2_flag2 = 713,
	party2_flag3 = 714,
	party2_flag4 = 715,
	party3_flag1 = 716,
	party3_flag2 = 717,
	party3_flag3 = 718,
	party3_flag4 = 719,
	PhoenixCave_waterDrained = 720,
	PhoenixCave_spikesLowered3 = 721,
	PhoenixCave_party1_stonesMoved = 722,
	PhoenixCave_party2_stonesMoved = 723,
	PhoenixCave_party1_steppingStones = 724,
	PhoenixCave_party2_steppingStones = 725,
	PhoenixCave_loweredPlatform = 726,
	UmarosCave_gotFenrir = 727,
	Narshe_SecurityCheckpoint = 728,
	Kohlingen_disableRachelsHouseMusic = 729,
	FanaticsTower_gemBoxChest = 730,
	FanaticsTower_beatMagiMaster = 731,
	FanaticsTower_switch = 732,
	AncientCastle_gotRaiden = 733,
	AncientCastle_PressedSwitch = 734,
	AncientCastle_Flashback = 735,
	charInit_terra = 736,	-- 16 flags, 736-751
	charInit_locke = 737,
	charInit_cyan = 738,
	charInit_shadow = 739,
	charInit_edgar = 740,
	charInit_sabin = 741,
	charInit_celes = 742,
	charInit_strago = 743,
	charInit_relm = 744,
	charInit_setzer = 745,
	charInit_mog = 746,
	charInit_gau = 747,
	charInit_gogo = 748,
	charInit_umaro = 749,
	charInit_char15 = 750,
	charInit_char16 = 751,
	charAvail_terra = 752,	-- 14 flags, 752-765
	charAvail_locke = 753,
	charAvail_cyan = 754,
	charAvail_shadow = 755,
	charAvail_edgar = 756,
	charAvail_sabin = 757,
	charAvail_celes = 758,
	charAvail_strago = 759,
	charAvail_relm = 760,
	charAvail_setzer = 761,
	charAvail_mog = 762,
	charAvail_gau = 763,
	charAvail_gogo = 764,
	charAvail_umaro = 765,
	gotoNarsheAfterMagitekMarch = 766,
	atLeastOneSaveGame = 767,

	-- npc flags 0-1023 are map flags 768-1791
	-- in the NPC structure they are indexed 0-1023
	-- while in event script the "npc flags" are still offset by +768

	-- offset 0x90e <-> npc flags byte ofs 0x2e <-> npc flag #368-376 <-> map flags #1136 looks like it is the previous world map used

	-- everything8215 doesn't have 1127 assigned to a 10th soldier,
	-- but map20_touch9 does clear flags 1118 thru 1127
	-- hmm
	npcAlwaysOn = 768,

	-- 797 is set to false after the narshe-kefka battle ends & you're in Arvis's house ... also in map109 & map110

	falcon_terra = 904,
	falcon_locke = 905,
	falcon_shadow = 906,
	falcon_cyan = 907,
	falcon_edgar = 908,
	falcon_sabin = 909,
	falcon_celes = 910,
	falcon_strago = 911,
	falcon_relm = 912,
	falcon_setzer = 913,
	falcon_mog = 914,
	falcon_gau = 915,
	falcon_gogo = 916,
	falcon_umaro = 917,

	ImperialBase_Soldier1 = 1118,
	ImperialBase_Soldier2 = 1119,
	ImperialBase_Soldier3 = 1120,
	ImperialBase_Soldier4 = 1121,
	ImperialBase_Soldier5 = 1122,
	ImperialBase_Soldier6 = 1123,
	ImperialBase_Soldier7 = 1124,
	ImperialBase_Soldier8 = 1125,
	ImperialBase_Soldier9 = 1126,

	blackjack_terra = 1143,
	blackjack_locke = 1144,
	blackjack_cyan = 1145,
	blackjack_shadow = 1146,
	blackjack_edgar = 1147,
	blackjack_sabin = 1148,
	blackjack_celes = 1149,
	blackjack_strago = 1150,
	blackjack_relm = 1151,
	blackjack_setzer = 1152,
	blackjack_mog = 1153,
	blackjack_gau = 1154,
	blackjack_gogo = 1155,
	blackjack_umaro = 1156,

	Narshe_ArvisHouse_ArvisBanon = 1538,
	Narshe_ArvisHouseInside_LockedBackDoor = 1542,
	Narshe_ArvisHouseOutside_LockedBackDoor = 1544,

	--NarsheCaves_3Way_something = 1545, -- == false upon segment start
	NarsheCaves_3Way_EvilNPC1 = 1546,
	NarsheCaves_3Way_EvilNPC2 = 1547,
	NarsheCaves_3Way_EvilNPC3 = 1548,
	NarsheCaves_3Way_EvilNPC4 = 1549,
	NarsheCaves_3Way_EvilNPC5 = 1550,
	NarsheCaves_3Way_EvilNPC6 = 1551,
	--NarsheCaves_3Way_something = 1552, -- = true upon segment start

	--maybe for name collision's sake I should separate NPC flags and event flags?
	Narshe_KefkaBattle_Soldier12Alive = 1564,
	Narshe_KefkaBattle_Soldier1Alive = 1565,
	Narshe_KefkaBattle_Soldier2Alive = 1566,
	Narshe_KefkaBattle_Soldier3Alive = 1567,
	Narshe_KefkaBattle_Soldier4Alive = 1568,
	Narshe_KefkaBattle_Soldier5Alive = 1569,
	Narshe_KefkaBattle_Soldier6Alive = 1570,
	Narshe_KefkaBattle_Soldier7Alive = 1571,
	Narshe_KefkaBattle_Soldier8Alive = 1572,
	Narshe_KefkaBattle_Soldier9Alive = 1573,
	Narshe_KefkaBattle_Soldier10Alive = 1574,
	Narshe_KefkaBattle_Soldier11Alive = 1575,

	Narshe_GuardsAtFrontEntrance = 1578,

	--NarsheCave_something during vector flashback = 1580,

	NarsheCaves_3Way_FinalBoss = 1585,

	WoB_Narshe_LoneWolf = 1599,
	Narshe_Cliffs_LoneWolfMog = 1600,
	Narshe_Cliffs_BlockedBridge = 1601,
	Narshe_GuyOutsideTutorialHouse = 1698,
	Narshe_EldersHouse_ArvisBanonElder = 1614,
	Narshe_ArvisHouse_LockedFrontDoor = 1672,
}
eventFlagNameForIndex = table.map(eventFlagIndex, |i,name| (name,i)):setmetatable(nil)

-- assign dup names here so they don't overwrite in eventFlagNameForIndex
eventFlagIndex.partyCount = eventFlagIndex.partyCount_notEmpty
eventFlagIndex.charSwitchFlags = eventFlagIndex.charSwitch_terra
eventFlagIndex.partyDir = eventFlagIndex.partyDirUp
eventFlagIndex.rareItem = eventFlagIndex.rareItem_cider
eventFlagIndex.charInitFlags = eventFlagIndex.charInit_terra
eventFlagIndex.charAvailFlags = eventFlagIndex.charAvail_terra
eventFlagIndex.falconFlags = eventFlagIndex.falcon_terra
eventFlagIndex.blackjackFlags = eventFlagIndex.blackjack_terra
eventFlagIndex.timer = eventFlagIndex.timer1

unlockJob=|jobName|do
	for i=1,14 do
		client.ents[i]:getJobInfo(jobName).unlocked = true
	end

	fork(||do
		local Window = require 'window'
		local s = 'Unlocked Job: '..jobName
print(s)
		Window{
			client = client,
			lines = {s},
			ok = |:| self:close(),
		}
	end)
end

-- map flag getter
-- this is its own function because some flags double as vars, so I'll need to conditionally read/write their values
eventFlagSet = |flagIndex, value, silent|do
	if type(flagIndex) == 'string' then flagIndex = eventFlagIndex![flagIndex] end
if not silent then	-- hide any out-of-script calls
	print('eventFlagSet', flagIndex, value, eventFlagNameForIndex[flagIndex] or '')
end
	-- 164 is 'inWoR'
	-- 416-431 are the 'charSwitch' options
	if flagIndex == eventFlagIndex.partyDirUp then
		client.army.leader.dirIndex = 1
	elseif flagIndex == eventFlagIndex.partyDirRight then
		client.army.leader.dirIndex = 0
	elseif flagIndex == eventFlagIndex.partyDirDown then
		client.army.leader.dirIndex = 3
	elseif flagIndex == eventFlagIndex.partyDirLeft then
		client.army.leader.dirIndex = 2
	else
		local k = flagIndex>>3
		local mask = 1<<(flagIndex&7)
		eventFlagBytes[k] = eventFlagBytes[k] or 0
		if value then
			eventFlagBytes[k] |= mask
		else
			eventFlagBytes[k] &= ~mask
		end
	end

	-- after setting check
	if flagIndex == eventFlagIndex.enablePartySwitching then
		for i=1,numSwitchingParties do
			local hidden
			if value then	-- enable switching <=> show all parties
				hidden = false
			else			-- disable switching <=> show only active party ...?
				hidden = client.armies[i] ~= client.army
			end
			client.armies[i].hidden = hidden
		end
	end
end

eventFlagGet = |flagIndex|do
	if type(flagIndex) == 'string' then flagIndex = eventFlagIndex![flagIndex] end
	if flagIndex == eventFlagIndex.partyDirUp then
		return client.army.leader.dirIndex == 1
	elseif flagIndex == eventFlagIndex.partyDirRight then
		return client.army.leader.dirIndex == 0
	elseif flagIndex == eventFlagIndex.partyDirDown then
		return client.army.leader.dirIndex == 3
	elseif flagIndex == eventFlagIndex.partyDirLeft then
		return client.army.leader.dirIndex == 2
	elseif flagIndex == eventFlagIndex.pressedA then
		return btnp'a'
	else
		return 0 ~= 1 & ((eventFlagBytes[flagIndex>>3] or 0) >> (flagIndex&7))
	end
end

eventFlag = setmetatable({}, {
	__index = |t,k| eventFlagGet(k),
	__newindex = |t,k,v| eventFlagSet(k,v,true),
})

-- keys 0 thru 36 for battle flags 0 thru 295
-- ff6.lua's SaveSlot 'battleVars' overlaps this starting at the 4th byte...
battleFlagBytes = {}

battleFlagIndex = {
	magicOnly = 56, 	-- i.e. fanatics tower
	morphLasts2x = 57,
	morphLastsInf = 58,
	wonBattle = 64,		-- false == lost
	mmmmagic = 65,
	morphAvail = 66,
	espersAvail = 67,
	didntRun = 68,		-- false == ran away
	endedInTime = 69,	-- false == timer ended
	timerShown = 70,
	zoneEaterAteYou = 71,
	doomGazeDefeated = 72,
}
battleFlagNameForIndex = table.map(battleFlagIndex, |i,name| (name,i)):setmetatable(nil)

--[[
in everything8215's ff6tool, battle-flags are called "local battle switch"
and they seem to be 0-295 = 36 bytes
In the save file only 20 bytes are saved, so 16 get lost.

BYTE		BIT		DESC
-- TEMP PER BATTLE: --
0-3			0-31		'local' (reset each battle?)
-- GLOBALLY SAVED: --
4-23		32-191		'global' 0-159
4-8			32-71		'global' 0-39
							64 == false <=> lost last battle ?
9-10		72-87		'conditional' 40-55
							(are also 'global' 40-55?)
							(but 'global' just means it gets saved, no script indexes by global right?)
	... wait, maybe battleFlagGet/Set is by global, i.e. offset by 32?
11			88			'magic only' (fanatics tower)
11			89			double morph duration
11			90			permanent morph (phunbaba)
11			91-95		more 'global' 59-63
12			96			defeated in battle ('global' 64 ... so local, global, and conditionl have different base alignment...)
12			97			"mmmagic?" scene
			...
13			111			global 79
14-15		112-127		doom gaze HP
16			128-135		cursed shield battle counter
17-23		136-191		'global' 104-159
-- TEMP PER BATTLE: --
24			192-199		forcefield per element
25			200-207		number of targets
26			208-215		number of types of monsters
27-34:6		216-278		'local'
36			288-295		'monster flags' (like which of the 6 formation slots are used??)
--]]
battleFlagGet = |flagIndex|do
	if type(flagIndex) == 'string' then flagIndex = battleFlagIndex![flagIndex] end
	return 0 ~= 1 & ((battleFlagBytes[flagIndex>>3] or 0) >> (flagIndex&7))
end

battleFlagSet = |flagIndex,value| do
	if type(flagIndex) == 'string' then flagIndex = battleFlagIndex![flagIndex] end
if not silent then	-- hide any out-of-script calls
	print('battleFlagSet', flagIndex, value, battleFlagNameForIndex[flagIndex] or '')
end

	local k = flagIndex>>3
	local mask = 1<<(flagIndex&7)
	battleFlagBytes[k] = battleFlagBytes[k] or 0
	if value then
		battleFlagBytes[k] |= mask
	else
		battleFlagBytes[k] &= ~mask
	end
end

battleFlag = setmetatable({}, {
	__index = |t,k| battleFlagGet(k),
	__newindex = |t,k,v| battleFlagSet(k,v,true),
})

-- battle vars overlap battle flags, right?
-- and battle flags start at byte 0, because the highest i see referenced is 295 (296 flags = 37 flags)
-- ... but only 4-24 are saved?
battleVarGet = |flagIndex|
	battleFlagBytes[flagIndex] or 0

battleVarSet = |flagIndex, value| do
	battleFlagBytes[flagIndex] = 0xff & value
end
battleVarInc = |flagIndex, value| do
	battleFlagBytes[flagIndex] = battleFlagBytes[flagIndex] or 0
	battleFlagBytes[flagIndex] += value
	battleFlagBytes[flagIndex] &= 0xff
end
battleVarDec = |flagIndex, value| do
	battleFlagBytes[flagIndex] = battleFlagBytes[flagIndex] or 0
	battleFlagBytes[flagIndex] -= value
	battleFlagBytes[flagIndex] &= 0xff
end


-- which of the 576 formations you've encountered for Gau's Rage
-- (but Gau can only learn 256 of them)
formationFlagBytes = {}
formationFlagGet = |flagIndex|do
	return 0 ~= 1 & ((formationFlagBytes[flagIndex>>3] or 0) >> (flagIndex&7))
end
formationFlagSet = |flagIndex,value| do
	local k = flagIndex>>3
	local mask = 1<<(flagIndex&7)
	formationFlagBytes[k] = formationFlagBytes[k] or 0
	if value then
		formationFlagBytes[k] |= mask
	else
		formationFlagBytes[k] &= ~mask
	end
end
formationFlag = setmetatable({}, {
	__index = |t,k| formationFlagGet(k),
	__newindex = |t,k,v| formationFlagSet(k,v,true),
})


gauLeapFlagBytes = {}
gauLeapFlagGet = |flagIndex|do
	return 0 ~= 1 & ((gauLeapFlagBytes[flagIndex>>3] or 0) >> (flagIndex&7))
end
gauLeapFlagSet = |flagIndex,value| do
	local k = flagIndex>>3
	local mask = 1<<(flagIndex&7)
	gauLeapFlagBytes[k] = gauLeapFlagBytes[k] or 0
	if value then
		gauLeapFlagBytes[k] |= mask
	else
		gauLeapFlagBytes[k] &= ~mask
	end
end
gauLeapFlag = setmetatable({}, {
	__index = |t,k| gauLeapFlagGet(k),
	__newindex = |t,k,v| gauLeapFlagSet(k,v,true),
})


-- returns the first sortedObjs[] which is the current leader in event-script.
eventGetLeader = ||sortedObjs?[1]

-- now use sortedObjs[1-4] for objIndexes 49-52
-- this is my "SortObjs" method
-- ... which in snes is called every 4 frames upon request
-- but I'll just do it immediately and hope nothing bad happens.
-- (should this also move current-army to current-stage?)
rebuildSortedObjs=||do
	eventPriorityChars = eventPriorityChars or table()
	local client = gameState.client
	sortedObjs = table()
	for i=1,4 do
		local ch = eventPriorityChars[i]
		if ch then
			if ch.scriptDeleted then
				for j=i,4 do
					eventPriorityChars[i] = nil
				end
			elseif ch.army == client.army then
				sortedObjs:insert(ch)
			end
		end
	end
	-- TODO pad anything anywhere here? or force entries to be nil?
	-- now add non-active-party
	for _,e in ipairs(client.army.ents) do
		if e then
			sortedObjs:insertUnique(e)
		end
	end
	-- now view
	sortedObjs:insertUnique(client.ents[17])
	-- now add the rest
	for i=1,16 do
		sortedObjs:insertUnique(client.ents[i])
	end
	-- now NPCs
	sortedObjs:append(client.stage.npcs)
end


userControl = false
screenLocked = false	-- ??? on = follow 'view', off = follow party ... ?
refreshClientControl = ||do
	-- and not screenLocked
	client.canTurnCamera = userControl
	client.canControlLeader = userControl
	-- I'm starting to think manual should always be true during cutscenes...
	-- and screenLocked should determine whether we follow the view or the event-leader
	--client.view.manual = screenLocked
end


-- same with view? make a temp obj?  cuz i'm lazy? hmm
-- same with client.stage
-- defined in src/ff6/scene.lua's init

-- used in src/stages.lua's loadStage args.randomBattleIndex (which is generated-stage-specific)
-- still autogen-centric
formationBattle = |formationIndex, isVeldt|do
print('formationBattle', formationIndex, isVeldt)
	-- save what battle we've encountered
	formationFlagSet(formationIndex, true, true)

	-- push hidden and solid
	formationBattlePushChar = {}
	local pushChar = |i, ch|do
		formationBattlePushChar[i] = {
			hidden = ch.hidden,
			scriptDeleted = ch.scriptDeleted,
			solid = ch.solid,
			standPos = ch.standPos:clone(),
			lastStandPos = ch.lastStandPos:clone(),
		}
		ch.hidden = not client.army.ents:findi(ch)
		ch.scriptDeleted = ch.hidden
		ch.solid = true
	end
	for i,ch in ipairs(client.ents) do
		pushChar(i, ch)
	end
	pushChar(#client.ents+1, view)

	-- push the army characters as well
	-- (battle event scripts can add/remove to the army cuz the battle regards the army as the list of playable characters
	--  while the event-script regards the army as the current party)
	formationBattlePushArmy = table(client.army.ents)

	-- just clear it from npc since we're already saving state outside the entities
	-- or don't?
	local npcPush = {}
	for i,n in ipairs(client.stage.npcs) do
		npcPush[i] = {
			hidden = n.hidden,
			solid = n.solid,
		}
		n.hidden = true
		n.solid = false
		--n.scriptDeleted or nah hidden is enough?
	end


	--[[
	position all units around the leader ... somewhere ...
	I have in BattleEnt:update for party non-leaders to track leader via followBuffer
	but if the game script makes them hidden then my code is moving them out of the party ... so they wont follow ...
	so just in case, reposition them here.
	do it even if they are following since follow position is arbitrary at time of battle.
	--]]
	local client = client
	local army = client and client.army
	local leader = army and army.leader
	if leader then
		for _,e in ipairs(army.ents) do
			if e and e ~= leader then
				e:setPos(
					leader.pos
					+ vec3(
						math.random(0,2)-1,
						math.random(0,2)-1,
						0
					)
				)
			end
		end
	end


	local pushThreads = table()
	local threads = require 'util'.threads
	for i=#threads.threads,1,-1 do
		local th = threads.threads[i]
		if th ~= coroutine.running() then
			pushThreads:insert(1, threads.threads:remove(i))
		end
	end
print('new script battle -- pushing '..#pushThreads..' threads, leaving '..#threads.threads)
	-- we should have 1 thread left (or 0 if the main thread is calling this...)

	-- clear our battle state
	battleFlagSet(battleFlagIndex.wonBattle, false)
	battleFlagSet(battleFlagIndex.didntRun, false)
	battleFlagSet(battleFlagIndex.endedInTime, false)

	local eventEnv = require 'ff6.event-env'
	local pushFade = eventEnv.fadeAmount
	eventEnv.fadeAmount = 0

	xpcall(||do
		-- start a new battle
		local Stage = require 'stage'
		local battle, monsterArmy = Stage.battleAgainstFormation(client, formationIndex, isVeldt)

		-- wait for battle to finish
		-- TODO can a client ever leave a battle before it finishes, while others are still fighting in it?
		local join = require 'util'.join
		join(battle.updateThread)
	end, |err| print(err..'\n'..traceback()))

	-- set our battle state
	-- (notice how to handle this with multi-simultaneous-battle?)
	local won = not not battle.winningClients?:findi(client)
-- TODO...
won = true
	battleFlagSet(battleFlagIndex.wonBattle, won)
	battleFlagSet(battleFlagIndex.didntRun, true)	-- I don't have running yet (ever?)
	battleFlagSet(battleFlagIndex.endedInTime, true)	-- I don't have battles end by timer

	eventEnv.fadeAmount = pushFade

	-- restore party to original form
	for _,e in ipairs(client.army.ents) do
		if e and e.army then e.army:removeEnt(e) end
	end
	client.army.ents = formationBattlePushArmy
	formationBattlePushArmy = nil
	for _,e in ipairs(client.army.ents) do
		if e then e.army = client.army end
	end
	client.army.leader = client.army:getLeader()


	-- TODO this glitches if you start a battle on a touch tile ...
	-- ... so ... just don't do that ...

	-- for this 'join' to finish, the current-running thread will need to be resume'd on repeat while it checks for the battle.updateThread's status.
	-- that means if we push/pop all threads then we still need to leave the runnnig thread in the thread pool
	-- but what if it doesn't join?  then it'll finish ... then fine?
	-- and if it does join, what if someone is blocking on it?  still should be fine as long as upon its resume all threads get restored?
	-- and hopefully a client.drawThread doesn't start a battle...
print('END script battle, restoring '..#pushThreads..' threads')
	-- notice this will at least rearrange the running thread by moving it to the front, if that matters.
	for _,th in ipairs(pushThreads) do
		threads.threads:insert(th)
	end


	--[[ here or in battle.lua?
	if we lost then
		death animation
		reload / new game
		- and set flag 64, which is the "lost battle" flag
			so sometimes the script keeps running
	end
	--]]

	-- pop hidden and solid
	local popChar = |i, ch|do
		local pop = formationBattlePushChar[i]
		if pop then	-- hmmmmmmm
			ch.hidden = pop.hidden
			ch.scriptDeleted = pop.scriptDeleted
			ch.solid = pop.solid
			ch:setStandPos(pop.standPos:unpack())
			ch.lastStandPos:set(pop.lastStandPos:unpack())
		end
	end
	for i,ch in ipairs(client.ents) do
		popChar(i, ch)
	end
	popChar(#client.ents+1, view)
	formationBattlePushChar = nil

	for i,n in ipairs(client.stage.npcs) do
		local pop = npcPush[i]
		if pop then
			n.hidden = pop.hidden
			n.solid = pop.solid
		end
	end

	-- this checks if we won, and shows the game-over screen if we didn't.
	-- TODO what about events that want to check the won-battle flag and do other stuff?
	-- should we call this here (and risk skipping those scripts?)
	-- or call this after event threads (but what about mid-event-script battles?)
	-- yeahhhh...
	-- this kills us right after the intro Tritoch battle
	-- TODO how to avoid that?  when to call this?
	-- wait is this ever called outside EventScript?
	-- how do normal battles deal with this?
	--eventEnv.run(require 'ff6.event.common'!.PostBattle)
end

-- where 2 = normal and 3 = sprint shoes and 5 = obj-script-only
getWalkSpeedFromFF6 := |walkSpeed| 15 / 16 * (1 << walkSpeed)

-- game dirs: 0=up, 1=right, 2=down, 3=left
-- my dirs: 0=right, 1=up, 2=left, 3=down
getDirFromFF6 = |ff6dir| 3 & (1 - ff6dir)

npcFlagsSetHidden = ||do
	for _,n in ipairs(client.stage.npcs) do
		-- is it 0-based or 1-based?
		-- is 0 a special value for 'always visible'?
		if n.npcFlag then
			-- 768 is the map flag size / offset to first npc flag
			n.hidden = not eventFlagGet(768 + n.npcFlag)
			n.scriptDeleted = n.hidden
		end
	end
end

-- setup palette for event script effects
initStagePalette = ||do
	local stage = client and client.stage
	if not stage then return end
	local mapPalAddr = blobaddr('palette', stage.palette) + ((stage.paletteOffset or 0) << 1)
	local dstaddr = blobaddr('palette', paletteBlobIndexForName.map_dynamic)
	memcpy(dstaddr, mapPalAddr, 256)	-- 128 colors x 2 bytes per color

	-- also set colors 128-255 to character colors? i.e. Character palettes 0-7
	-- hmm how to use character #1 palette indexes >= 128, or character #2 palette?
	local spritePalAddr = blobaddr('palette', paletteBlobIndexForName!['Characters #1'])
	memcpy(dstaddr + 256, spritePalAddr, 256)
end


objScriptThreads = table()	-- keys = 0-63 to correspond with object indexes


-- master-list of vehicle names, used for save/load
allVehicleNames = table{'chocobo', 'magitek', 'raft', 'airship'}

-- put this somehwere else maybe? idk?
-- used in eventEnv's objSetVehicle
-- and in stageEnv's NPC init
vehicleNames = {'chocobo', 'magitek', 'raft'}

-- separate table for setMap w/ args.vehicle
setMapVehicleNames = {'airship', 'chocobo'}

refreshViewForVehicle=||do
	if not client then return end
	local army = client.army
	if not army then return end
	local leader = army.leader
	if not leader then return end	-- load will call set ent effect flags which will cause refresh view, but shortly after it'll assign leader and correctly call this

	local AutogenStage = require 'ff6.autogen-stage'
	local stage = client.stage

	local vehicle = leader.vehicle or leader.eventVehicle
	local view = client.view
	if vehicle == 'airship' then
		view.tiltUpAngle = 75
		view.distBase = 8
		view.altBase = 3
		-- but this won't help because the party gets revealed somewhere else
		if not require 'ff6.event-env'.eventIsRunning() then
			for _,e in ipairs(army.ents) do
				if e and e ~= leader then
					e.hidden = true
				end
			end
		end
	-- [[
	elseif defs.mixingIn3DStages
	and not AutogenStage:isa(stage)
	then
		view.tiltUpAngle = 55
		view.distBase = stage.viewDistBase or 5
		view.altBase = stage.viewAltBase or 7
	--]]
	else
		-- align to 90
		view.destAngle = math.round(view.destAngle / 90) * 90
		-- set to whatever src/ff6/scene inits it to
		view.tiltUpAngle = 10
		view.distBase = 1
		view.altBase = 8
		-- I think I can only do this in a fixed place and trcking previous-to-current-vehicle state
		-- if I do it here then it messes up the new map position
		-- then again, it seems like an intermittant bug regardless of this
		if not require 'ff6.event-env'.eventIsRunning() then
			for _,e in ipairs(army.ents) do
				if e then
					e.hidden = false
				end
			end
		end
	end
end

--[[
get the 2d stage index,
or for defs.mixingIn3DStages get the 3d one
(this will involve picking it based on your destination position)

destPos is *not* flipped, right?
--]]
get2Dor3DStageIndex = |mapIndex, destPos|do
	local Stages = require 'stages'
	local stageIndex = Stages.stageIndexForOriginalIndex![mapIndex]

	if not defs.mixingIn3DStages then
		return stageIndex
	end

	-- see if there's something to remap to
	stageIndex = Stages.mixing3DStageIndexForOriginalIndex[mapIndex] or stageIndex

	local x, y = destPos:unpack()

	-- mapIndex == 19 is Narshe Intro
	-- mapIndex == 20 is Narshe WoB
	-- mapIndex == 21 is Narshe North WoB
	-- mapIndex == 22 is Narshe North Hilltop WoB
	-- mapIndex == 23 is Narshe North Cliff WoB

	-- ========= NARSHE INDOORS LAYOUTS =========

	-- (despite using a layout that is chopped into smaller rooms,
	--  for the most part map #s and used rooms are 1:1)

	if mapIndex == 24 then
		if x < 20 and y < 20 then
			-- ....... unused - armor shop
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 36 and y < 20 then
			-- weapon shop
			stageIndex = Stages.stageIndexForName!['Narshe Weapon Shop - voxelmap version']
		elseif x < 50 and y < 20 then
			-- ....... unused - item shop
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 72 and y < 20 then
			-- ....... unused - relic shop
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 90 and y < 20 then
			-- ....... unused - treasure house
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 30 then
			-- ....... unused - inn
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 50 then
			-- weapon shop room #2
			stageIndex = Stages.stageIndexForName!['Narshe Weapon Shop Room #2 - voxelmap version']
		elseif x < 72 then
			-- ....... unused - arvis' house
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 92 then
			-- ....... unused - sick dude's house
			print('!!! WARNING !!! jumped to an unused region')
		elseif y < 32 then
			-- ....... unused - elder's house
			print('!!! WARNING !!! jumped to an unused region')
		else
			-- ....... unused (gfx mismatch)
			print('!!! WARNING !!! jumped to an unused region')
		end
	-- mapIndex == 25 is 1:1 with Narshe Armor Shop
	-- mapIndex == 26 is 1:1 with Narshe Item Shop
	-- mapIndex == 27 is 1:1 with Narshe Relic Shop
	-- mapIndex == 28 is 1:1 with Narshe Inn
	-- mapIndex == 29 is unused
	elseif mapIndex == 30 then
		if x < 20 and y < 20 then
			-- ....... unused - armor shop
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 36 and y < 20 then
			-- ....... unused - weapon shop
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 50 and y < 20 then
			-- ....... unused - item shop
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 72 and y < 20 then
			-- ....... unused - relic shop
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 90 and y < 20 then
			-- treasure house
			stageIndex = Stages.stageIndexForName!['Narshe Treasure House - voxelmap version']
		elseif x < 30 then
			-- ....... unused - inn
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 50 then
			-- ....... unused - weapon shop room #2
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 72 then
			-- arvis' house
			stageIndex = Stages.stageIndexForName!["Narshe Arvis' House - voxelmap version"]
		elseif x < 92 then
			-- sick dude's house
			stageIndex = Stages.stageIndexForName!["Narshe Old Man's House - voxelmap version"]
		elseif y < 32 then
			-- elder's house
			stageIndex = Stages.stageIndexForName!["Narshe Elder's House - voxelmap version"]
		else
			-- ....... unused (gfx mismatch)
			print('!!! WARNING !!! jumped to an unused region')
		end
	-- mapIndex == 31 is unused

	-- ========= narshe outdoors =========

	-- mapIndex == 32 is Narshe WoR
	-- mapIndex == 33 is Narshe North WoR
	-- mapIndex == 34 is Narshe North Hilltop WoR
	-- mapIndex == 35 is Narshe North Cliff WoR

	-- ========= narshe north mines maps =========

	elseif mapIndex == 36 then
		-- top row:
		if x < 24 and y < 36 then
			-- Narshe WoR West Cave
			stageIndex = Stages.stageIndexForName!['Narshe West Cave #3 - WoR - voxelmap version']
		elseif x < 48 and y < 37 then
			-- ....... unused - Narshe North Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 72 and y < 28 then
			-- Narshe WoR North Cave #2
			stageIndex = Stages.stageIndexForName!['Narshe North Cave #2 - WoR - voxelmap version']
		elseif x < 100 and y < 32 then
			-- ....... unused - Tritoch Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif y < 20 then
			-- Narshe WoR North Bridge Cave
			stageIndex = Stages.stageIndexForName!['Narshe North Bridge Cave - WoR - voxelmap version']
		-- bottom row:
		elseif x < 32 then
			-- Narshe WoR North Cave #3
			stageIndex = Stages.stageIndexForName!['Narshe North Cave #2 - WoR - voxelmap version']
		elseif x < 60 then
			-- ....... unused (gfx mismatch)
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 90 then
			-- Narshe WoR Tritoch Cave
			stageIndex = Stages.stageIndexForName!['Narshe Tritoch Cave - WoR - voxelmap version']
		else
			-- Narshe WoR North Cave
			stageIndex = Stages.stageIndexForName!['Narshe North Cave - WoR - voxelmap version']
		end
	--elseif mapIndex == 40 then	-- unused map
	elseif mapIndex == 41 then
		-- top row:
		if x < 24 and y < 36 then
			-- Narshe WoB West Cave
			stageIndex = Stages.stageIndexForName!['Narshe West Cave #3 - WoB - voxelmap version']
		elseif x < 48 and y < 37 then
			-- Narshe Intro North Caves
			stageIndex = Stages.stageIndexForName!['Narshe North Cave - Intro - voxelmap version']
		elseif x < 72 and y < 28 then
			-- Narshe WoB North Cave #2
			stageIndex = Stages.stageIndexForName!['Narshe North Cave #2 - WoB - voxelmap version']
		elseif x < 100 and y < 32 then
			-- ....... unused - Tritoch Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif y < 20 then
			-- Narshe WoB North Bridge Cave
			stageIndex = Stages.stageIndexForName!['Narshe North Bridge Cave - WoB - voxelmap version']
		-- bottom row:
		elseif x < 32 then
			-- Narshe WoB North cave #3
			stageIndex = Stages.stageIndexForName!['Narshe North Cave #2 - WoR - voxelmap version']
		elseif x < 60 then
			-- ....... unused (gfx mismatch)
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 90 then
			-- ....... unused - Tritoch Cave
			print('!!! WARNING !!! jumped to an unused region')
		else
			-- ....... unused - Narshe North Cave
			print('!!! WARNING !!! jumped to an unused region')
		end
		-- notice for this tile-layout there are 4 other rooms, namely for tritoch rooms, but there's no doors, so you can't reach them in mapIndex==41 ...
	elseif mapIndex == 42 then
		-- top row:
		if x < 24 and y < 36 then
			-- ....... unused - Narshe West Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 48 and y < 37 then
			-- ....... unused - Narshe North Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 72 and y < 28 then
			-- ....... unused - Narshe North Cave #2
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 100 and y < 32 then
			-- Narshe Intro Tritoch Cave
			stageIndex = Stages.stageIndexForName!['Narshe Tritoch Cave - Intro - voxelmap version']
		elseif y < 20 then
			-- ....... unused - Narshe North Bridge Cave
			print('!!! WARNING !!! jumped to an unused region')
		-- bottom row:
		elseif x < 32 then
			-- ....... unused - Narshe North Cave #3
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 60 then
			-- ....... unused (gfx mismatch)
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 90 then
			-- ....... unused - Narshe Tritoch Cave
			print('!!! WARNING !!! jumped to an unused region')
		else
			-- ....... unused - Narshe North Cave
			print('!!! WARNING !!! jumped to an unused region')
		end
	elseif mapIndex == 43 then
		-- top row:
		if x < 24 and y < 36 then
			-- ....... unused - Narshe West Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 48 and y < 37 then
			-- ....... unused - Narshe North Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 72 and y < 28 then
			-- ....... unused - Narshe North Cave #2
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 100 and y < 32 then
			-- ....... unused - Tritoch Cave
			print('!!! WARNING !!! jumped to an unused region')
		elseif y < 20 then
			-- ....... unused - Narshe North Bridge Cave
			print('!!! WARNING !!! jumped to an unused region')
		-- bottom row:
		elseif x < 32 then
			-- ....... unused - Narshe North Cave #3
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 60 then
			-- ....... unused (gfx mismatch)
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 90 then
			-- Narshe WoB Tritoch Cave
			stageIndex = Stages.stageIndexForName!['Narshe Tritoch Cave - WoB - voxelmap version']
		else
			-- Narshe WoB North Cave
			stageIndex = Stages.stageIndexForName!['Narshe North Cave - WoB - voxelmap version']
		end

	-- ========= narshe west caves layouts =========

	-- mapIndex == 37 is 1:1 WoR Narshe Cave 3-Way Battle
	elseif mapIndex == 38 then
		if x < 28 then
			-- ....... unused - 3-way moogle battle (left)
		elseif x < 48 and y > 40 then
			-- ....... unused (gfx mismatch) (lower-left)
		elseif x > 92 and y > 36 then
			-- ....... unused - moogle home (lower-right)
		elseif x > 98 then
			-- Narshe WoR Security Checkpoint (upper-right)
			stageIndex = Stages.stageIndexForName!['Narshe Security Checkpoint - WoR - voxelmap version']
		elseif x > 74 and y < 34 then
			-- Narshe WoR West Cave #2 (upper 2nd from right)
			stageIndex = Stages.stageIndexForName!['Narshe West Cave #2 - WoR - voxelmap version']
		else
			-- Narshe WoR West Cave #1 to Arvis' House
			stageIndex = Stages.stageIndexForName!['Narshe West Cave #1 - WoR - voxelmap version']
		end

	-- mapIndex == 44 is 1:1 WoR Narshe Moogle Cave
	-- mapIndex == 48 is 1:1 with Narshe WoB West Cave #2
	-- mapIndex == 49 is 1:1 with Narshe WoB Security Checkpoint
	-- mapIndex == 50 is 1:1 with Narshe WoB West Cave #1
	-- mapIndex == 51 is 1:1 WoB Narshe Cave 3-Way Battle
	-- mapIndex == 52 is 1:1 WoB Narshe Moogle Cave


	-- mapIndex == 39 is Narshe North Intro
	-- mapIndex == 45, 46 is unused blank maps
	-- mapIndex == 47 is South Figaro sneaking out

	-- mapIndex == 53 is South Figaro Turtle Cave ... there's 3 other parts to this layout, but gfx mismatch

	-- ========= figaro castle =========

	-- mapIndex == 54 is submersion mode
	-- mapIndex == 55 is outdoors, fully maps to a single voxelmap stage
	-- mapIndex == 56 is kefka marching through desert (TODO new voxelmap scene ... or just use tilemap ...)

	-- ========= figaro castle indoors layouts =========

	-- mapIndex == 57 is king's bedroom, maps to single voxelmap
	-- mapIndex == 58 is throneroom, maps to single voxelmap
	elseif mapIndex == 59 then
		if x < 20 and y < 35 then
			-- left shop
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Left Shop - voxelmap version']
		elseif x < 20 then
			-- entrance hallway
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Entrance Hallway - voxelmap version']
		elseif x < 40 then
			-- room before throneroom
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Hallway Before Throneroom - voxelmap version']
		elseif x < 55 and y < 35 then
			-- right shop
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Right Shop - voxelmap version']
		elseif x < 55 then
			-- left side's 4 beds ... not used with map 59
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Left Beds - voxelmap version']
		elseif x < 75 and y < 35 then
			-- king's bedroom
			--stageIndex = Stages.stageIndexForName!['Figaro Castle - Royal Bedroom - voxelmap version']
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 75 then
			-- left side stairs beneath 4 beds
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Beneath Left Beds - voxelmap version']
		elseif x < 90 and y < 35 then
			-- right side stairs beneath library
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Beneath Library - voxelmap version']
		elseif x < 90 then
			-- right tower with bed
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Right Tower With Bed - voxelmap version']
		elseif x < 115 and y < 35 then
			-- library
			--stageIndex = Stages.stageIndexForName!['Figaro Castle - Library - voxelmap version']
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 115 then
			-- throneroom
			--stageIndex = Stages.stageIndexForName!['Figaro Castle - Throne Room - voxelmap version']
			print('!!! WARNING !!! jumped to an unused region')
		else
			-- room above room before throneroom
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Room Above Throne Room - voxelmap version']
		end
	-- mapIndex == 60 is library, maps to single voxelmap

	-- ========= figaro castle basement / opera house / south figaro basement layouts =========

	elseif mapIndex == 61 then
		if x < 20 and y < 23 then
			-- 62: figaro castle basement hallway to engine room
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 20 and y < 43 then
			-- 61: figaro castle basement "go to kohlingen?"
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Submersion Room - voxelmap version']
		elseif x < 20 then
			-- 66: figaro castle basement regal crown room
		elseif x < 40 and y < 25 then
			-- 64: figaro castle basement engine room
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 40 then
			-- 61: figaro castle basement prison
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Prison - voxelmap version']
		elseif x < 50 and y < 23 then
			-- 63: figaro castle basement stairs down left
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Basement Left Stairs Down - voxelmap version']
		elseif x < 60 and y < 23 then
			-- 63: figaro castle basement stairs down right
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Basement Right Stairs Down - voxelmap version']
		elseif x < 77 and y < 23 then
			-- 65: figaro castle basement soul saber room
			print('!!! WARNING !!! jumped to an unused region')
		elseif x < 92 and y < 23 then
			-- 63: figaro castle basement south treasure room
			stageIndex = Stages.stageIndexForName!['Figaro Castle - Basement South Treasure Room - voxelmap version']
		elseif x < 88 and y >= 23 then
			-- opera main room, wrong gfx tileset
		elseif x < 108 and y < 28 then
			-- opera rehersal room, wrong gfx tileset
		elseif x < 104 and y >= 28 then
			-- south figaro basement stairs downleft to treasures
		elseif y < 20 then
			-- opera stairs up and left to rafters
		elseif y < 40 then
			-- opera stairs up and right to controls
		else
			-- south figaro basement prison
		end

	--elseif mapIndex == 62 then	-- 1 tile layout
	--elseif mapIndex == 64 then	-- 1 tile layout
	--elseif mapIndex == 65 then	-- 1 tile layout
	--elseif mapIndex == 66 then	-- 1 tile layout
	--elseif mapIndex == 67 then	-- actually has no objects, just used in script

	-- entrance to south figaro caves is 1:1 with voxelmap
	--elseif mapIndex == 71 then

	-- south figaro caves
	elseif mapIndex == 68 then
		if 0 <= x and x <= 36
		and 32 <= 63-y and 63-y <= 63
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Main - WoR - voxelmap version']
		elseif 9 <= x and x <= 22
		and 19 <= 63-y and 63-y <= 33
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Exit - WoR - voxelmap version']
		elseif 37 <= x and x <= 63
		and 21 <= 63-y and 63-y <= 43
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 37 <= x and x <= 63
		and 44 <= 63-y and 63-y <= 63
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 23 <= x and x <= 50
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 51 <= x and x <= 63
		and 0 <= 63-y and 63-y <= 20
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Overpass to Exit - WoR - voxelmap version']
		end
	elseif mapIndex == 69 then
		if 0 <= x and x <= 36
		and 32 <= 63-y and 63-y <= 63
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Main - WoB - voxelmap version']
		elseif 9 <= x and x <= 22
		and 19 <= 63-y and 63-y <= 33
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Exit - WoB - voxelmap version']
		elseif 37 <= x and x <= 63
		and 21 <= 63-y and 63-y <= 43
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 37 <= x and x <= 63
		and 44 <= 63-y and 63-y <= 63
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 23 <= x and x <= 50
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 51 <= x and x <= 63
		and 0 <= 63-y and 63-y <= 20
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Overpass to Exit - WoB - voxelmap version']
		end
	elseif mapIndex == 72 then
		if 0 <= x and x <= 36
		and 32 <= 63-y and 63-y <= 63
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Main - Intro - voxelmap version']
		elseif 9 <= x and x <= 22
		and 19 <= 63-y and 63-y <= 33
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Exit - Intro - voxelmap version']
		elseif 37 <= x and x <= 63
		and 21 <= 63-y and 63-y <= 43
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 37 <= x and x <= 63
		and 44 <= 63-y and 63-y <= 63
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 23 <= x and x <= 50
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 51 <= x and x <= 63
		and 0 <= 63-y and 63-y <= 20
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Overpass to Exit - Intro - voxelmap version']
		end

	elseif mapIndex == 70 then
		if 0 <= x and x <= 36
		and 32 <= 63-y and 63-y <= 63
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 9 <= x and x <= 22
		and 19 <= 63-y and 63-y <= 33
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 37 <= x and x <= 63
		and 21 <= 63-y and 63-y <= 43
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Turtle Room - WoB - voxelmap version']
		elseif 37 <= x and x <= 63
		and 44 <= 63-y and 63-y <= 63
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Treasure Overpass - WoB - voxelmap version']
		elseif 23 <= x and x <= 50
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 51 <= x and x <= 63
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		end
	elseif mapIndex == 73 then
		if 0 <= x and x <= 36
		and 32 <= 63-y and 63-y <= 63
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 9 <= x and x <= 22
		and 19 <= 63-y and 63-y <= 33
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 37 <= x and x <= 63
		and 21 <= 63-y and 63-y <= 43
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Turtle Room - Intro - voxelmap version']
		elseif 37 <= x and x <= 63
		and 44 <= 63-y and 63-y <= 63
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Treasure Overpass - Intro - voxelmap version']
		elseif 23 <= x and x <= 50
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 51 <= x and x <= 63
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		end
	elseif mapIndex == 90 then
		if 0 <= x and x <= 36
		and 32 <= 63-y and 63-y <= 63
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 9 <= x and x <= 22
		and 19 <= 63-y and 63-y <= 33
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 37 <= x and x <= 63
		and 21 <= 63-y and 63-y <= 43
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Turtle Room - WoR - voxelmap version']
		elseif 37 <= x and x <= 63
		and 44 <= 63-y and 63-y <= 63
		then
			stageIndex = Stages.stageIndexForName!['South Figaro Cave Treasure Overpass - WoR - voxelmap version']
		elseif 23 <= x and x <= 50
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		elseif 51 <= x and x <= 63
		and 0 <= 63-y and 63-y <= 20
		then
			print('!!! WARNING !!! jumped to an unused region')
		end
	end

	return stageIndex
end

-- defaults:
parentMapIndex = 0
parentMapPos = vec2(84, 33)	-- coords in vanilla, i.e. not yet y-flipped

--[[
args:
	mapIndex = #
	zUpper = true/false
	showTitle = true/false
	dir = #
	pos = {x, y}
	vehicle = #
	flag2 = true/false
	flag3 = true/false
	flag4 = true/false
	noSizeUpdate = true/false
	noFadeIn = true/false
	useStartEvent = true/false
	async = true/false = just whether we wait for fade out or not

TODO should've renamed mapIndex to map
--]]
setMap = |args|do
	-- shorthand
	if type(args) == 'number' then
		args = {dir=0, pos={1,1}, mapIndex=args}
	end

	-- floor() so tostring() doesn't append .0
	local mapIndex = math.floor(args!.mapIndex)
	-- pos in original coords (y-flipped from numo9 voxelmap coords)
	local destPos = vec2(args!.pos)

print('setMap mapIndex='..tostring(mapIndex)
	..' pos='..destPos
	..' dir='..tostring(args.dir)
	..(args.useStartEvent and ' useStartEvent' or '')
	..(args.async and ' async' or '')
	..(args.setParentMap and ' setParentMap' or '')
	..(args.showDestName and ' showDestName' or '')
	..(args.noFadeIn and ' noFadeIn' or '')
	..(args.entrance and ' entrance' or '')
	..(args.vehicle and ' vehicle' or '')
)

	-- if we're changing maps then kill all our obj scripts
	local threads = require 'util'.threads
	for _,th in ipairs(objScriptThreads:values()) do
		threads:remove(th)
	end
	objScriptThreads = table()

	if mapIndex == 511 then
		if not parentMapIndex then
			print("!!! WARNING !!! got a request to set stage to parent, but there was no parent...")
			return
		end
		mapIndex = parentMapIndex
		destPos:set(parentMapPos)
		print('setMap to parent mapIndex', mapIndex, 'pos', destPos)
	end

--[[
TODO when do we use parentMapPos vs when do we use the door destPos?
- almost all doors to 511==parent have correct parentMapPos ..
... except places like chocobo stables, whose dest is {0,0}
... and if we used 511's destPos then what would be the purpose of setParentMap's destPos anyways?
- meanwhile the start script parentMapPos is set to narshe exactly,
... then the bigdoor to leave narshe would take you right to land directly on narshe
... but for some reason the game bumps it to one beneath narshe
       (on setmap does it cycle all objs and bump you y+ past any?)

with all that said ...
... and it turns out there's a few other places in game that have this problem.
another is south figaro.
and another is cave to south figaro WoR turtle scene.
--]]
if client.stage.originalIndex == 20		-- WoB Narshe at intro
and mapIndex == 0
and destPos.x == 84 and destPos.y == 33
then
	destPos.y += 1
elseif client.stage.originalIndex == 75	-- WoB South Figaro
and mapIndex == 0
and ((destPos.x == 85 and destPos.y == 112)
	or (destPos.x == 87 and destPos.y == 112))	-- hmm what changed this, or what determines/sets it?
then
	destPos.y -= 1
elseif client.stage.originalIndex == 169
and mapIndex == 0
and destPos.x == 117 and destPos.y == 61
then
	destPos.y -= 1
elseif client.stage.originalIndex == 55		-- WoB Figaro Castle
and mapIndex == 0
and destPos.x == 30 and destPos.y == 48
then
	destPos.y += 1
elseif client.stage.originalIndex == 221	-- WoB Zozo
and mapIndex == 0
and destPos.x == 22 and destPos.y == 93
then
	destPos.y -= 1
elseif client.stage.originalIndex == 396
and mapIndex == 1
and destPos.x == 76 and destPos.y == 240
then
	destPos.x -= 1
elseif client.stage.originalIndex == 74	-- WoR South Figaro
and mapIndex == 1
and destPos.x == 113 and destPos.y == 95
then
	destPos.x += 1
elseif client.stage.originalIndex == 90	-- WoR South Figaro Turtle Cave Room
and mapIndex == 92
and destPos.x == 68 and destPos.y == 12
then
	destPos.y -= 1
elseif client.stage.originalIndex == 55	-- WoR Figaro Castle
and mapIndex == 1
and destPos.x == 81 and destPos.y == 85
then
	destPos.y += 1
end


	local Stages = require 'stages'

	if args.setParentMap then
		-- maybe we don't want to hold onto the stage here?
		-- maybe we just want the index
		-- maybe we want the stage to unload... (and don't want to hold onto duplicate copies in memory...)
		parentMapIndex = client.stage.originalIndex
		if not parentMapIndex then
			print("!!! WARNING !!! couldn't determine ff6-map-index from client.stage with name", client.stage.name)
		else
			-- floor() so tostring() doesn't append .0
			parentMapIndex = math.floor(parentMapIndex)
			-- y-flip this, but that means loading the stage...
			-- or at least looking at its voxelmap ...
			local stageArgs = Stages.stageArgs![get2Dor3DStageIndex(parentMapIndex, view.standPos)]
			-- NOTICE stageargs Door onPlayerTouch *without* delay, and this at view.standPos, works
			-- (but I was sus that battles on step on door touch were messing up the  door destination ...)
			-- so I added yield() before setMap, but that made view.stadnPos here always on the door location and you get trapped when trying to leave
			-- so I kept the yield there and changed this to lastStandPos
			parentMapPos:set(
				view.standPos.x,
				(stageArgs.autogenSize or stageArgs.size).y - 1 - view.standPos.y
			)
			-- but this is setting airship parentMapPos to {0,0} always...
			--parentMapPos:set(view.lastStandPos.x, sy-1-view.lastStandPos.y)
print('setMap setting parent mapIndex', parentMapIndex, parentMapPos)
		end
	end

	local prevStage = client.stage
	print('... prev map', prevStage?.originalIndex)


	-- if we're using defs.mixingIn3DStages
	-- then, depending on your mapIndex & destPos, pick your voxel stage, and use that instead
	local newStage, freshlyLoaded = Stages.loadStage(get2Dor3DStageIndex(mapIndex, destPos))

	local sameMap = newStage == prevStage
	client.stage = newStage

	if not freshlyLoaded then
		--[[
		alright ...
		vanilla game, reset all ents every load
		but in my engine you can have concurrent stages (for anticipation of multiplayer)
		that means for the vanilla game playthrough,
		... i need to explicitly reinit all ents/npcs/doors here
		so how about we just constantly move everyone into the current stage,
		... and constantly unload the old stage?
		--]]
		-- ok now we need to reload our stage
		--[[
		sometimes you go thru a door change (south figaro basement to celes prison)
		 and it's the same stage
		 but NPCs need to reset!
		so don't unload stage at all
		and instead, on door change, reset all NPCs
		(and you can go back to storing unused characters in map #5)
		--]]
		-- out with the old...
		for _,t in ipairs{newStage.npcs, newStage.doors, newStage.treasures} do
			for _,e in ipairs(t) do
				e:delete()
			end
		end

		if newStage.aux and newStage.aux.layers then
			for _,tilemapInfo in ipairs(newStage.aux.layers) do
				reset('tilemap', tilemapInfo.tilemap)
			end
		end

		-- in with the new...
		-- (this trusts heavily that Stage.onload only builds these entities...)
		if newStage.onload then newStage:onload'reload' end

		for _,layerPos in pairs(newStage.layersPos or {}) do layerPos:set(0,0) end
		for _,layerVel in pairs(newStage.layersVel or {}) do layerVel:set(0,0) end
	end

	-- and move all previously createObj'd objs into it ...
	-- or just move the clients army into it?
	-- note there is a separate move-party-to-map command...
	local yFlippedDestStandPos = vec3(newStage:_2Dto3D(
		destPos.x,
		-- if it's a 3D mixin stage then y-flip by the autogenSize (i.e. the 2D stage's size)
		-- if that's not there then this is a 2D staeg, and y-flip by its size
		(newStage.autogenSize or newStage.size).y - 1 - destPos.y,
		-1
	))

	client.stage = newStage	-- client always use this stage, regardless of his army/ents

	-- everything8215/src/field/init.asm LoadMap
	-- local control is cleared when loading a new map
	-- hmmmm but Ebot's Rock seems to expect these to clear even when loading same map.
	-- does anyone need them to preserve when loading same map?
	for i=0,15 do
		eventFlagSet(eventFlagIndex.localControl+i, false, true)
	end

	-- trying to go by everything8215/ff6 LoadMap
	if not sameMap then
		-- clear flags 432-439 0xbf == 10111111_2
		-- (i.e. eventFlagBytes[54] & 0xbf)
		eventFlagSet(432, false, true)
		eventFlagSet(433, false, true)
		eventFlagSet(434, false, true)
		eventFlagSet(435, false, true)
		eventFlagSet(436, false, true)
		eventFlagSet(437, false, true)
		eventFlagSet(439, false, true)

		-- wait maybe instead of setting position for whole army, maybe just leader?
		-- otherwise I think it messes up some script transitions (ramuh showing off esper world, then back to zozo, party pos is messed up...)
		--if args.entrance then
			client.army:moveToStage(newStage, yFlippedDestStandPos)
		--[[
		else
			client.army:moveToStage(newStage)
			-- non-entrance, i.e. scripted, then only move the leader
			client.army.leader:setStandPos(yFlippedDestStandPos:unpack())
			-- FIXME hmm this ain't it.  army is still mashed together.  its probably the objMove stuff converging party when the members are hidden...
		end
		--]]
		-- but this alone didn't fix it
		-- while changing objIsLeader to add hidden condition did fix it.
		-- and doing this messes up the transition from vector to zozo terra
		-- so don't do this.

		client.armies[viewArmyIndex]:moveToStage(newStage, yFlippedDestStandPos)

		-- if it's a scripted map change then we want to move over all parties?
		-- or wait nah?
		-- some scripted map changes in Phoenix Cave did want only active party to change map (like fall through floor)
		-- other times, non-party members needed to change map (finding Locke / going to Kohlingen)
	else
		local leader = client.army.leader
		leader:setStandPos(yFlippedDestStandPos:unpack())
		leader.lastStandPos:set(yFlippedDestStandPos:unpack())
	end

	view:setStandPos(yFlippedDestStandPos:unpack())
	client.view.destCenter:set(yFlippedDestStandPos)	-- z+1 for pos instead of standPos ?

	-- setup voxel flags, bg, etc
	client:refreshStage(newStage)

	if args.entrance then
		screenLocked = false
		userControl = true
		refreshClientControl()
	end

	-- reset visibility based on npc flag
	npcFlagsSetHidden()

	--[[
	-- always show party on setMap? nah, intro cutscene change to narshe shows your party there
	-- everything8215/ff6 setMap calls GetTopChar, which sets visible the top character
	-- yup, in src/field/init.asm LoadMap
	-- ... oh wait, should GetTopChar reveal the top eventPriorityChars? hmm...
	--]]
	--client.army.leader.hidden = false
	local leader = eventGetLeader()
	if args.entrance then
		if leader then leader.hidden = false end
	end
	-- un-delete also?
	-- should this also be for setStandPos above?
	-- shadow's dreams says maybe you shouldn't reveal ...

	if args.vehicle then
		-- set on the leader?
		-- set on the whole party?
		for _,e in ipairs(client.army.ents) do
			if e then
				--e.vehicle?
				e.eventVehicle = setMapVehicleNames[args.vehicle]
				e.vehicleHideRider = false	-- right?
			end
		end
		-- but don't clear airship/raft here, because too often in the script it'll set vehicle then setmap (without vehicle)
		--refreshViewForVehicle()
	end
	-- this function now has tilt based on mixingIn3DStages so just always call it...
	refreshViewForVehicle()

	if args.showDestName
	and newStage.originalName
	then
		-- popup window, show the name, close it after a while, don't interfere with input...
		fork(||do
			local Window = require 'window'
			local win = Window{
				client = client,
				noInteraction = true,
				hideCursor = true,
				hideBG = true,
				lines = {newStage.originalName},
			}
			require 'util'.sleep(3)
			win:close()
		end)
	end

	local eventEnv = require 'ff6.event-env'
	if not args.noFadeIn then
		-- [[ hmm, should I be fading out also? and blocking?
		eventEnv.fadeAmount = 1
		eventEnv.fadeIn(1)	-- fade in (to 0) over 1 second
		-- hmm this is bailing out too quickly and leaving with epsilon fade
		-- and that kills lighting
		--]]
		--[[ for now
		eventEnv.fadeThread = nil
		eventEnv.fadeAmount = 0
		--]]
	end
	eventEnv.flashAmount = 0
	eventEnv.finalBlendMode = nil

	-- do this here so the function can redirect any character-palette npcs or client-ents to use dynamic palettes instead
	initStagePalette()

	--[[
	ok so intro west narshe caves in map 50 ...
	event script is running / thread is in eventThreads ...
	last command is setMap 51, which calls map51_start ...
	... that will create the walk threads,
	... then it will end.
		no more eventThreads while the monsters walk.
		only objScriptThreads , which are separate ...
	--]]
	if args.useStartEvent
	-- in figaro castle, map 55 sets 'locke leads you' (flag 8)
	-- and map 60 start needs it to run
	-- so a door transition needs a start script
	-- so do all doors trigger start scripts?
	or args.entrance
	-- exception, the world map doesn't have a start event, but there is a separate function: everything8215/ff6/src/world/world_mod.asm's WorldMod
	-- and that should always run, even if we are not an entrance and not using start-event (i.e. airship changing maps)
	or newStage.originalIndex == 0
	or newStage.originalIndex == 1
	then
		local has, mapFuncs = pcall(require, 'ff6.event.'..mapIndex)
		if has and mapFuncs.start then
			mapFuncs.start()
		end
	end

	for i,e in ipairs(client.ents) do
		e.followFirst = 0
		e.followLast = 0
	end

	yield()
end


--[[
ff6 variation of 'castSpell'
checks for spell == spells.Battle or spell == spells.Special and handles them accordingly
(TODO somehow remove the need for this
	... then how to specify actions in spells[] and rages[] per monster?
	... or in general, how for monsters to replace Battle and Special with other skills/actions?
	... and then how to enumerate those in the rages[] / sketches[] lists?
)

args:
	battle = battle this is in
	ent = whose turn it is
	target = (optional) entity is targetted
	tile = tile is targetted
	spell = what spell in src/spells.lua
	skill = skill is calling this, in src/skills.lua
	subskill = (optional) subskill is calling this

	'noDelay' = omit charge-timer and still cast spell now
	'noCost' = omit testing for mp cost
--]]
ff6CastSpell = |args|do
	local spells = require 'spells'

	-- if the spell is fight then do fight ...
	if args.spell == spells.Battle
	or args.spell == spells.Special
	then
		-- TODO elseif it's 239 <-> "Special" then ...
		--  use the ent's .specialAttack (and .specialAttackName)
		--  ff6.lua has a list of what the modifiers do
		args = table.union({}, args)

		-- hmmmmmm
		-- how to replace monsters pick-spell with pick-skill ...
		local skills = require 'skills'
		local skillInst = skills.Fight{ent=args.ent}
		skillInst.tile = args.tile:clone()
		args.battle:attackTile(skillInst)
	else
		local spellIndex = table.findi(spells, args.spell)
		local skillClass = require 'util'.skillForSpell[spellIndex-1]
		setmetatable(args, skillClass)
		if args.noDelay then
			args.battle:castSpellNow(args)
		else
			args.battle:castSpell(args)
		end
	end
end

_G.GS = gameState	-- debugging

return gameState
