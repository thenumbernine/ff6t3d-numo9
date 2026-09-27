--[[
index is 1+ vanilla map index
keys: sheets = per-ff6-layer which tile sheet to use
	value = table of tables, should be in render order
		each with...
		layer = vanilla layer (1-2)
		z = vanilla z (0-1)
		sheet = sheet blob #
		tilemap = tilemap blob #
--]]
return {
	{
		{layer=1, sheetOffset=0, tilemap=0, z=0}
	},
	{
		{layer=1, sheetOffset=1, tilemap=1, z=0}
	},
	{
		{layer=1, sheetOffset=2, tilemap=2, z=0}
	},
	{
		{layer=1, sheetOffset=3, tilemap=3, z=0},
		{layer=1, sheetOffset=4, tilemap=4, z=1}
	},
	{
		{layer=1, sheetOffset=3, tilemap=5, z=0},
		{layer=1, sheetOffset=4, tilemap=6, z=1}
	},
	{
		{layer=1, sheetOffset=3, tilemap=7, z=0},
		{layer=1, sheetOffset=4, tilemap=8, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=9, z=0},
		{layer=1, sheetOffset=7, tilemap=10, z=0},
		{layer=2, sheetOffset=10, tilemap=11, z=1},
		{layer=1, sheetOffset=8, tilemap=12, z=1}
	},
	{
		{layer=2, sheetOffset=11, tilemap=13, z=0},
		{layer=1, sheetOffset=11, tilemap=14, z=0},
		{layer=2, sheetOffset=12, tilemap=15, z=1},
		{layer=1, sheetOffset=12, tilemap=16, z=1}
	},
	{
		{layer=2, sheetOffset=11, tilemap=17, z=0},
		{layer=1, sheetOffset=11, tilemap=18, z=0},
		{layer=2, sheetOffset=12, tilemap=19, z=1},
		{layer=1, sheetOffset=12, tilemap=20, z=1}
	},
	{
		{layer=1, sheetOffset=3, tilemap=21, z=0},
		{layer=1, sheetOffset=4, tilemap=22, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=23, z=0},
		{layer=1, sheetOffset=7, tilemap=24, z=0},
		{layer=2, sheetOffset=10, tilemap=25, z=1},
		{layer=1, sheetOffset=8, tilemap=26, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=27, z=0},
		{layer=1, sheetOffset=7, tilemap=28, z=0},
		{layer=2, sheetOffset=10, tilemap=29, z=1},
		{layer=1, sheetOffset=8, tilemap=30, z=1}
	},
	{
		{layer=2, sheetOffset=13, tilemap=31, z=0},
		{layer=1, sheetOffset=13, tilemap=32, z=0},
		{layer=2, sheetOffset=14, tilemap=33, z=1},
		{layer=1, sheetOffset=14, tilemap=34, z=1}
	},
	{
		{layer=1, sheetOffset=15, tilemap=35, z=0},
		{layer=1, sheetOffset=16, tilemap=36, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=37, z=0},
		{layer=1, sheetOffset=17, tilemap=38, z=0},
		{layer=2, sheetOffset=20, tilemap=39, z=1},
		{layer=1, sheetOffset=18, tilemap=40, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=41, z=0},
		{layer=1, sheetOffset=21, tilemap=42, z=0},
		{layer=2, sheetOffset=24, tilemap=43, z=1},
		{layer=1, sheetOffset=22, tilemap=44, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=45, z=0},
		{layer=1, sheetOffset=17, tilemap=46, z=0},
		{layer=2, sheetOffset=20, tilemap=47, z=1},
		{layer=1, sheetOffset=18, tilemap=48, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=49, z=0},
		{layer=1, sheetOffset=7, tilemap=50, z=0},
		{layer=2, sheetOffset=10, tilemap=51, z=1},
		{layer=1, sheetOffset=8, tilemap=52, z=1}
	},
	{
		{layer=2, sheetOffset=27, tilemap=53, z=0},
		{layer=1, sheetOffset=25, tilemap=54, z=0},
		{layer=2, sheetOffset=28, tilemap=55, z=1},
		{layer=1, sheetOffset=26, tilemap=56, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=57, z=0},
		{layer=1, sheetOffset=29, tilemap=58, z=0},
		{layer=2, sheetOffset=32, tilemap=59, z=1},
		{layer=1, sheetOffset=30, tilemap=60, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=61, z=0},
		{layer=1, sheetOffset=33, tilemap=62, z=0},
		{layer=2, sheetOffset=32, tilemap=63, z=1},
		{layer=1, sheetOffset=34, tilemap=64, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=65, z=0},
		{layer=1, sheetOffset=33, tilemap=66, z=0},
		{layer=2, sheetOffset=32, tilemap=67, z=1},
		{layer=1, sheetOffset=34, tilemap=68, z=1}
	},
	{
		{layer=2, sheetOffset=25, tilemap=69, z=0},
		{layer=1, sheetOffset=25, tilemap=70, z=0},
		{layer=2, sheetOffset=26, tilemap=71, z=1},
		{layer=1, sheetOffset=26, tilemap=72, z=1}
	},
	{
		{layer=2, sheetOffset=37, tilemap=73, z=0},
		{layer=1, sheetOffset=35, tilemap=74, z=0},
		{layer=2, sheetOffset=38, tilemap=75, z=1},
		{layer=1, sheetOffset=36, tilemap=76, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=77, z=0},
		{layer=1, sheetOffset=21, tilemap=78, z=0},
		{layer=2, sheetOffset=24, tilemap=79, z=1},
		{layer=1, sheetOffset=22, tilemap=80, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=81, z=0},
		{layer=1, sheetOffset=21, tilemap=82, z=0},
		{layer=2, sheetOffset=24, tilemap=83, z=1},
		{layer=1, sheetOffset=22, tilemap=84, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=85, z=0},
		{layer=1, sheetOffset=21, tilemap=86, z=0},
		{layer=2, sheetOffset=24, tilemap=87, z=1},
		{layer=1, sheetOffset=22, tilemap=88, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=89, z=0},
		{layer=1, sheetOffset=21, tilemap=90, z=0},
		{layer=2, sheetOffset=24, tilemap=91, z=1},
		{layer=1, sheetOffset=22, tilemap=92, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=93, z=0},
		{layer=1, sheetOffset=21, tilemap=94, z=0},
		{layer=2, sheetOffset=24, tilemap=95, z=1},
		{layer=1, sheetOffset=22, tilemap=96, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=97, z=0},
		{layer=1, sheetOffset=21, tilemap=98, z=0},
		{layer=2, sheetOffset=24, tilemap=99, z=1},
		{layer=1, sheetOffset=22, tilemap=100, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=101, z=0},
		{layer=1, sheetOffset=21, tilemap=102, z=0},
		{layer=2, sheetOffset=24, tilemap=103, z=1},
		{layer=1, sheetOffset=22, tilemap=104, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=105, z=0},
		{layer=1, sheetOffset=21, tilemap=106, z=0},
		{layer=2, sheetOffset=24, tilemap=107, z=1},
		{layer=1, sheetOffset=22, tilemap=108, z=1}
	},
	{
		{layer=2, sheetOffset=41, tilemap=109, z=0},
		{layer=1, sheetOffset=39, tilemap=110, z=0},
		{layer=2, sheetOffset=42, tilemap=111, z=1},
		{layer=1, sheetOffset=40, tilemap=112, z=1}
	},
	{
		{layer=2, sheetOffset=41, tilemap=113, z=0},
		{layer=1, sheetOffset=39, tilemap=114, z=0},
		{layer=2, sheetOffset=42, tilemap=115, z=1},
		{layer=1, sheetOffset=40, tilemap=116, z=1}
	},
	{
		{layer=2, sheetOffset=25, tilemap=117, z=0},
		{layer=1, sheetOffset=25, tilemap=118, z=0},
		{layer=2, sheetOffset=26, tilemap=119, z=1},
		{layer=1, sheetOffset=26, tilemap=120, z=1}
	},
	{
		{layer=2, sheetOffset=37, tilemap=121, z=0},
		{layer=1, sheetOffset=35, tilemap=122, z=0},
		{layer=2, sheetOffset=38, tilemap=123, z=1},
		{layer=1, sheetOffset=36, tilemap=124, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=125, z=0},
		{layer=1, sheetOffset=43, tilemap=126, z=0},
		{layer=2, sheetOffset=46, tilemap=127, z=1},
		{layer=1, sheetOffset=44, tilemap=128, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=129, z=0},
		{layer=1, sheetOffset=47, tilemap=130, z=0},
		{layer=2, sheetOffset=50, tilemap=131, z=1},
		{layer=1, sheetOffset=48, tilemap=132, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=133, z=0},
		{layer=1, sheetOffset=43, tilemap=134, z=0},
		{layer=2, sheetOffset=46, tilemap=135, z=1},
		{layer=1, sheetOffset=44, tilemap=136, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=137, z=0},
		{layer=1, sheetOffset=29, tilemap=138, z=0},
		{layer=2, sheetOffset=32, tilemap=139, z=1},
		{layer=1, sheetOffset=30, tilemap=140, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=141, z=0},
		{layer=1, sheetOffset=43, tilemap=142, z=0},
		{layer=2, sheetOffset=46, tilemap=143, z=1},
		{layer=1, sheetOffset=44, tilemap=144, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=145, z=0},
		{layer=1, sheetOffset=43, tilemap=146, z=0},
		{layer=2, sheetOffset=46, tilemap=147, z=1},
		{layer=1, sheetOffset=44, tilemap=148, z=1}
	},
	{
		{layer=2, sheetOffset=53, tilemap=149, z=0},
		{layer=1, sheetOffset=51, tilemap=150, z=0},
		{layer=2, sheetOffset=54, tilemap=151, z=1},
		{layer=1, sheetOffset=52, tilemap=152, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=153, z=0},
		{layer=1, sheetOffset=43, tilemap=154, z=0},
		{layer=2, sheetOffset=46, tilemap=155, z=1},
		{layer=1, sheetOffset=44, tilemap=156, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=157, z=0},
		{layer=1, sheetOffset=47, tilemap=158, z=0},
		{layer=2, sheetOffset=50, tilemap=159, z=1},
		{layer=1, sheetOffset=48, tilemap=160, z=1}
	},
	{},
	{},
	{
		{layer=2, sheetOffset=59, tilemap=161, z=0},
		{layer=1, sheetOffset=57, tilemap=162, z=0},
		{layer=2, sheetOffset=60, tilemap=163, z=1},
		{layer=1, sheetOffset=58, tilemap=164, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=165, z=0},
		{layer=1, sheetOffset=43, tilemap=166, z=0},
		{layer=2, sheetOffset=46, tilemap=167, z=1},
		{layer=1, sheetOffset=44, tilemap=168, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=169, z=0},
		{layer=1, sheetOffset=47, tilemap=170, z=0},
		{layer=2, sheetOffset=50, tilemap=171, z=1},
		{layer=1, sheetOffset=48, tilemap=172, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=173, z=0},
		{layer=1, sheetOffset=43, tilemap=174, z=0},
		{layer=2, sheetOffset=46, tilemap=175, z=1},
		{layer=1, sheetOffset=44, tilemap=176, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=177, z=0},
		{layer=1, sheetOffset=47, tilemap=178, z=0},
		{layer=2, sheetOffset=50, tilemap=179, z=1},
		{layer=1, sheetOffset=48, tilemap=180, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=181, z=0},
		{layer=1, sheetOffset=47, tilemap=182, z=0},
		{layer=2, sheetOffset=50, tilemap=183, z=1},
		{layer=1, sheetOffset=48, tilemap=184, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=185, z=0},
		{layer=1, sheetOffset=43, tilemap=186, z=0},
		{layer=2, sheetOffset=46, tilemap=187, z=1},
		{layer=1, sheetOffset=44, tilemap=188, z=1}
	},
	{
		{layer=2, sheetOffset=61, tilemap=189, z=0},
		{layer=1, sheetOffset=61, tilemap=190, z=0},
		{layer=2, sheetOffset=62, tilemap=191, z=1},
		{layer=1, sheetOffset=62, tilemap=192, z=1}
	},
	{
		{layer=2, sheetOffset=61, tilemap=193, z=0},
		{layer=1, sheetOffset=61, tilemap=194, z=0},
		{layer=2, sheetOffset=62, tilemap=195, z=1},
		{layer=1, sheetOffset=62, tilemap=196, z=1}
	},
	{
		{layer=1, sheetOffset=63, tilemap=197, z=0},
		{layer=1, sheetOffset=64, tilemap=198, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=199, z=0},
		{layer=1, sheetOffset=65, tilemap=200, z=0},
		{layer=2, sheetOffset=68, tilemap=201, z=1},
		{layer=1, sheetOffset=66, tilemap=202, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=203, z=0},
		{layer=1, sheetOffset=65, tilemap=204, z=0},
		{layer=2, sheetOffset=68, tilemap=205, z=1},
		{layer=1, sheetOffset=66, tilemap=206, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=207, z=0},
		{layer=1, sheetOffset=65, tilemap=208, z=0},
		{layer=2, sheetOffset=68, tilemap=209, z=1},
		{layer=1, sheetOffset=66, tilemap=210, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=211, z=0},
		{layer=1, sheetOffset=65, tilemap=212, z=0},
		{layer=2, sheetOffset=68, tilemap=213, z=1},
		{layer=1, sheetOffset=66, tilemap=214, z=1}
	},
	{
		{layer=2, sheetOffset=71, tilemap=215, z=0},
		{layer=1, sheetOffset=69, tilemap=216, z=0},
		{layer=2, sheetOffset=72, tilemap=217, z=1},
		{layer=1, sheetOffset=70, tilemap=218, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=219, z=0},
		{layer=1, sheetOffset=73, tilemap=220, z=0},
		{layer=2, sheetOffset=76, tilemap=221, z=1},
		{layer=1, sheetOffset=74, tilemap=222, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=223, z=0},
		{layer=1, sheetOffset=73, tilemap=224, z=0},
		{layer=2, sheetOffset=76, tilemap=225, z=1},
		{layer=1, sheetOffset=74, tilemap=226, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=227, z=0},
		{layer=1, sheetOffset=73, tilemap=228, z=0},
		{layer=2, sheetOffset=76, tilemap=229, z=1},
		{layer=1, sheetOffset=74, tilemap=230, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=231, z=0},
		{layer=1, sheetOffset=73, tilemap=232, z=0},
		{layer=2, sheetOffset=76, tilemap=233, z=1},
		{layer=1, sheetOffset=74, tilemap=234, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=235, z=0},
		{layer=1, sheetOffset=73, tilemap=236, z=0},
		{layer=2, sheetOffset=76, tilemap=237, z=1},
		{layer=1, sheetOffset=74, tilemap=238, z=1}
	},
	{
		{layer=2, sheetOffset=79, tilemap=239, z=0},
		{layer=1, sheetOffset=77, tilemap=240, z=0},
		{layer=2, sheetOffset=80, tilemap=241, z=1},
		{layer=1, sheetOffset=78, tilemap=242, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=243, z=0},
		{layer=1, sheetOffset=43, tilemap=244, z=0},
		{layer=2, sheetOffset=82, tilemap=245, z=1},
		{layer=1, sheetOffset=44, tilemap=246, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=247, z=0},
		{layer=1, sheetOffset=43, tilemap=248, z=0},
		{layer=2, sheetOffset=82, tilemap=249, z=1},
		{layer=1, sheetOffset=44, tilemap=250, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=251, z=0},
		{layer=1, sheetOffset=51, tilemap=252, z=0},
		{layer=2, sheetOffset=84, tilemap=253, z=1},
		{layer=1, sheetOffset=52, tilemap=254, z=1}
	},
	{
		{layer=2, sheetOffset=87, tilemap=255, z=0},
		{layer=1, sheetOffset=85, tilemap=256, z=0},
		{layer=2, sheetOffset=88, tilemap=257, z=1},
		{layer=1, sheetOffset=86, tilemap=258, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=259, z=0},
		{layer=1, sheetOffset=43, tilemap=260, z=0},
		{layer=2, sheetOffset=82, tilemap=261, z=1},
		{layer=1, sheetOffset=44, tilemap=262, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=263, z=0},
		{layer=1, sheetOffset=51, tilemap=264, z=0},
		{layer=2, sheetOffset=84, tilemap=265, z=1},
		{layer=1, sheetOffset=52, tilemap=266, z=1}
	},
	{
		{layer=2, sheetOffset=59, tilemap=267, z=0},
		{layer=1, sheetOffset=57, tilemap=268, z=0},
		{layer=2, sheetOffset=60, tilemap=269, z=1},
		{layer=1, sheetOffset=58, tilemap=270, z=1}
	},
	{
		{layer=2, sheetOffset=59, tilemap=271, z=0},
		{layer=1, sheetOffset=57, tilemap=272, z=0},
		{layer=2, sheetOffset=60, tilemap=273, z=1},
		{layer=1, sheetOffset=58, tilemap=274, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=275, z=0},
		{layer=1, sheetOffset=21, tilemap=276, z=0},
		{layer=2, sheetOffset=24, tilemap=277, z=1},
		{layer=1, sheetOffset=22, tilemap=278, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=279, z=0},
		{layer=1, sheetOffset=21, tilemap=280, z=0},
		{layer=2, sheetOffset=24, tilemap=281, z=1},
		{layer=1, sheetOffset=22, tilemap=282, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=283, z=0},
		{layer=1, sheetOffset=21, tilemap=284, z=0},
		{layer=2, sheetOffset=24, tilemap=285, z=1},
		{layer=1, sheetOffset=22, tilemap=286, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=287, z=0},
		{layer=1, sheetOffset=21, tilemap=288, z=0},
		{layer=2, sheetOffset=24, tilemap=289, z=1},
		{layer=1, sheetOffset=22, tilemap=290, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=291, z=0},
		{layer=1, sheetOffset=21, tilemap=292, z=0},
		{layer=2, sheetOffset=24, tilemap=293, z=1},
		{layer=1, sheetOffset=22, tilemap=294, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=295, z=0},
		{layer=1, sheetOffset=21, tilemap=296, z=0},
		{layer=2, sheetOffset=24, tilemap=297, z=1},
		{layer=1, sheetOffset=22, tilemap=298, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=299, z=0},
		{layer=1, sheetOffset=21, tilemap=300, z=0},
		{layer=2, sheetOffset=24, tilemap=301, z=1},
		{layer=1, sheetOffset=22, tilemap=302, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=303, z=0},
		{layer=1, sheetOffset=21, tilemap=304, z=0},
		{layer=2, sheetOffset=24, tilemap=305, z=1},
		{layer=1, sheetOffset=22, tilemap=306, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=307, z=0},
		{layer=1, sheetOffset=21, tilemap=308, z=0},
		{layer=2, sheetOffset=24, tilemap=309, z=1},
		{layer=1, sheetOffset=22, tilemap=310, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=311, z=0},
		{layer=1, sheetOffset=21, tilemap=312, z=0},
		{layer=2, sheetOffset=24, tilemap=313, z=1},
		{layer=1, sheetOffset=22, tilemap=314, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=315, z=0},
		{layer=1, sheetOffset=21, tilemap=316, z=0},
		{layer=2, sheetOffset=24, tilemap=317, z=1},
		{layer=1, sheetOffset=22, tilemap=318, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=319, z=0},
		{layer=1, sheetOffset=21, tilemap=320, z=0},
		{layer=2, sheetOffset=24, tilemap=321, z=1},
		{layer=1, sheetOffset=22, tilemap=322, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=323, z=0},
		{layer=1, sheetOffset=89, tilemap=324, z=0},
		{layer=2, sheetOffset=92, tilemap=325, z=1},
		{layer=1, sheetOffset=90, tilemap=326, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=327, z=0},
		{layer=1, sheetOffset=73, tilemap=328, z=0},
		{layer=2, sheetOffset=76, tilemap=329, z=1},
		{layer=1, sheetOffset=74, tilemap=330, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=331, z=0},
		{layer=1, sheetOffset=51, tilemap=332, z=0},
		{layer=2, sheetOffset=84, tilemap=333, z=1},
		{layer=1, sheetOffset=52, tilemap=334, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=335, z=0},
		{layer=1, sheetOffset=93, tilemap=336, z=0},
		{layer=2, sheetOffset=96, tilemap=337, z=1},
		{layer=1, sheetOffset=94, tilemap=338, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=339, z=0},
		{layer=1, sheetOffset=43, tilemap=340, z=0},
		{layer=2, sheetOffset=46, tilemap=341, z=1},
		{layer=1, sheetOffset=44, tilemap=342, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=343, z=0},
		{layer=1, sheetOffset=97, tilemap=344, z=0},
		{layer=2, sheetOffset=100, tilemap=345, z=1},
		{layer=1, sheetOffset=98, tilemap=346, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=347, z=0},
		{layer=1, sheetOffset=21, tilemap=348, z=0},
		{layer=2, sheetOffset=24, tilemap=349, z=1},
		{layer=1, sheetOffset=22, tilemap=350, z=1}
	},
	{
		{layer=2, sheetOffset=103, tilemap=351, z=0},
		{layer=1, sheetOffset=101, tilemap=352, z=0},
		{layer=2, sheetOffset=104, tilemap=353, z=1},
		{layer=1, sheetOffset=102, tilemap=354, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=355, z=0},
		{layer=1, sheetOffset=105, tilemap=356, z=0},
		{layer=2, sheetOffset=108, tilemap=357, z=1},
		{layer=1, sheetOffset=106, tilemap=358, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=359, z=0},
		{layer=1, sheetOffset=105, tilemap=360, z=0},
		{layer=2, sheetOffset=108, tilemap=361, z=1},
		{layer=1, sheetOffset=106, tilemap=362, z=1}
	},
	{
		{layer=2, sheetOffset=111, tilemap=363, z=0},
		{layer=1, sheetOffset=109, tilemap=364, z=0},
		{layer=2, sheetOffset=112, tilemap=365, z=1},
		{layer=1, sheetOffset=110, tilemap=366, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=367, z=0},
		{layer=1, sheetOffset=105, tilemap=368, z=0},
		{layer=2, sheetOffset=108, tilemap=369, z=1},
		{layer=1, sheetOffset=106, tilemap=370, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=371, z=0},
		{layer=1, sheetOffset=113, tilemap=372, z=0},
		{layer=2, sheetOffset=114, tilemap=373, z=1},
		{layer=1, sheetOffset=114, tilemap=374, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=375, z=0},
		{layer=1, sheetOffset=105, tilemap=376, z=0},
		{layer=2, sheetOffset=108, tilemap=377, z=1},
		{layer=1, sheetOffset=106, tilemap=378, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=379, z=0},
		{layer=1, sheetOffset=105, tilemap=380, z=0},
		{layer=2, sheetOffset=108, tilemap=381, z=1},
		{layer=1, sheetOffset=106, tilemap=382, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=383, z=0},
		{layer=1, sheetOffset=113, tilemap=384, z=0},
		{layer=2, sheetOffset=114, tilemap=385, z=1},
		{layer=1, sheetOffset=114, tilemap=386, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=387, z=0},
		{layer=1, sheetOffset=21, tilemap=388, z=0},
		{layer=2, sheetOffset=24, tilemap=389, z=1},
		{layer=1, sheetOffset=22, tilemap=390, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=391, z=0},
		{layer=1, sheetOffset=21, tilemap=392, z=0},
		{layer=2, sheetOffset=24, tilemap=393, z=1},
		{layer=1, sheetOffset=22, tilemap=394, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=395, z=0},
		{layer=1, sheetOffset=21, tilemap=396, z=0},
		{layer=2, sheetOffset=24, tilemap=397, z=1},
		{layer=1, sheetOffset=22, tilemap=398, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=399, z=0},
		{layer=1, sheetOffset=21, tilemap=400, z=0},
		{layer=2, sheetOffset=24, tilemap=401, z=1},
		{layer=1, sheetOffset=22, tilemap=402, z=1}
	},
	{
		{layer=2, sheetOffset=87, tilemap=403, z=0},
		{layer=1, sheetOffset=85, tilemap=404, z=0},
		{layer=2, sheetOffset=88, tilemap=405, z=1},
		{layer=1, sheetOffset=86, tilemap=406, z=1}
	},
	{
		{layer=2, sheetOffset=115, tilemap=407, z=0},
		{layer=1, sheetOffset=115, tilemap=408, z=0},
		{layer=2, sheetOffset=116, tilemap=409, z=1},
		{layer=1, sheetOffset=116, tilemap=410, z=1}
	},
	{
		{layer=2, sheetOffset=115, tilemap=411, z=0},
		{layer=1, sheetOffset=115, tilemap=412, z=0},
		{layer=2, sheetOffset=116, tilemap=413, z=1},
		{layer=1, sheetOffset=116, tilemap=414, z=1}
	},
	{
		{layer=2, sheetOffset=115, tilemap=415, z=0},
		{layer=1, sheetOffset=115, tilemap=416, z=0},
		{layer=2, sheetOffset=116, tilemap=417, z=1},
		{layer=1, sheetOffset=116, tilemap=418, z=1}
	},
	{
		{layer=2, sheetOffset=117, tilemap=419, z=0},
		{layer=1, sheetOffset=117, tilemap=420, z=0},
		{layer=2, sheetOffset=118, tilemap=421, z=1},
		{layer=1, sheetOffset=118, tilemap=422, z=1}
	},
	{
		{layer=2, sheetOffset=119, tilemap=423, z=0},
		{layer=1, sheetOffset=119, tilemap=424, z=0},
		{layer=2, sheetOffset=120, tilemap=425, z=1},
		{layer=1, sheetOffset=120, tilemap=426, z=1}
	},
	{
		{layer=2, sheetOffset=123, tilemap=427, z=0},
		{layer=1, sheetOffset=121, tilemap=428, z=0},
		{layer=2, sheetOffset=124, tilemap=429, z=1},
		{layer=1, sheetOffset=122, tilemap=430, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=431, z=0},
		{layer=1, sheetOffset=97, tilemap=432, z=0},
		{layer=2, sheetOffset=100, tilemap=433, z=1},
		{layer=1, sheetOffset=98, tilemap=434, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=435, z=0},
		{layer=1, sheetOffset=21, tilemap=436, z=0},
		{layer=2, sheetOffset=24, tilemap=437, z=1},
		{layer=1, sheetOffset=22, tilemap=438, z=1}
	},
	{
		{layer=2, sheetOffset=127, tilemap=439, z=0},
		{layer=1, sheetOffset=125, tilemap=440, z=0},
		{layer=2, sheetOffset=128, tilemap=441, z=1},
		{layer=1, sheetOffset=126, tilemap=442, z=1}
	},
	{
		{layer=2, sheetOffset=131, tilemap=443, z=0},
		{layer=1, sheetOffset=129, tilemap=444, z=0},
		{layer=2, sheetOffset=132, tilemap=445, z=1},
		{layer=1, sheetOffset=130, tilemap=446, z=1}
	},
	{
		{layer=2, sheetOffset=131, tilemap=447, z=0},
		{layer=1, sheetOffset=129, tilemap=448, z=0},
		{layer=2, sheetOffset=132, tilemap=449, z=1},
		{layer=1, sheetOffset=130, tilemap=450, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=451, z=0},
		{layer=1, sheetOffset=133, tilemap=452, z=0},
		{layer=2, sheetOffset=136, tilemap=453, z=1},
		{layer=1, sheetOffset=134, tilemap=454, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=455, z=0},
		{layer=1, sheetOffset=133, tilemap=456, z=0},
		{layer=2, sheetOffset=136, tilemap=457, z=1},
		{layer=1, sheetOffset=134, tilemap=458, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=459, z=0},
		{layer=1, sheetOffset=93, tilemap=460, z=0},
		{layer=2, sheetOffset=96, tilemap=461, z=1},
		{layer=1, sheetOffset=94, tilemap=462, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=463, z=0},
		{layer=1, sheetOffset=65, tilemap=464, z=0},
		{layer=2, sheetOffset=68, tilemap=465, z=1},
		{layer=1, sheetOffset=66, tilemap=466, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=467, z=0},
		{layer=1, sheetOffset=65, tilemap=468, z=0},
		{layer=2, sheetOffset=68, tilemap=469, z=1},
		{layer=1, sheetOffset=66, tilemap=470, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=471, z=0},
		{layer=1, sheetOffset=133, tilemap=472, z=0},
		{layer=2, sheetOffset=136, tilemap=473, z=1},
		{layer=1, sheetOffset=134, tilemap=474, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=475, z=0},
		{layer=1, sheetOffset=65, tilemap=476, z=0},
		{layer=2, sheetOffset=68, tilemap=477, z=1},
		{layer=1, sheetOffset=66, tilemap=478, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=479, z=0},
		{layer=1, sheetOffset=97, tilemap=480, z=0},
		{layer=2, sheetOffset=100, tilemap=481, z=1},
		{layer=1, sheetOffset=98, tilemap=482, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=483, z=0},
		{layer=1, sheetOffset=21, tilemap=484, z=0},
		{layer=2, sheetOffset=24, tilemap=485, z=1},
		{layer=1, sheetOffset=22, tilemap=486, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=487, z=0},
		{layer=1, sheetOffset=105, tilemap=488, z=0},
		{layer=2, sheetOffset=108, tilemap=489, z=1},
		{layer=1, sheetOffset=106, tilemap=490, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=491, z=0},
		{layer=1, sheetOffset=137, tilemap=492, z=0},
		{layer=2, sheetOffset=140, tilemap=493, z=1},
		{layer=1, sheetOffset=138, tilemap=494, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=495, z=0},
		{layer=1, sheetOffset=97, tilemap=496, z=0},
		{layer=2, sheetOffset=100, tilemap=497, z=1},
		{layer=1, sheetOffset=98, tilemap=498, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=499, z=0},
		{layer=1, sheetOffset=137, tilemap=500, z=0},
		{layer=2, sheetOffset=140, tilemap=501, z=1},
		{layer=1, sheetOffset=138, tilemap=502, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=503, z=0},
		{layer=1, sheetOffset=137, tilemap=504, z=0},
		{layer=2, sheetOffset=140, tilemap=505, z=1},
		{layer=1, sheetOffset=138, tilemap=506, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=507, z=0},
		{layer=1, sheetOffset=137, tilemap=508, z=0},
		{layer=2, sheetOffset=140, tilemap=509, z=1},
		{layer=1, sheetOffset=138, tilemap=510, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=511, z=0},
		{layer=1, sheetOffset=137, tilemap=512, z=0},
		{layer=2, sheetOffset=140, tilemap=513, z=1},
		{layer=1, sheetOffset=138, tilemap=514, z=1}
	},
	{
		{layer=2, sheetOffset=143, tilemap=515, z=0},
		{layer=1, sheetOffset=141, tilemap=516, z=0},
		{layer=2, sheetOffset=144, tilemap=517, z=1},
		{layer=1, sheetOffset=142, tilemap=518, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=519, z=0},
		{layer=2, sheetOffset=148, tilemap=520, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=521, z=0},
		{layer=1, sheetOffset=145, tilemap=522, z=0},
		{layer=2, sheetOffset=148, tilemap=523, z=1},
		{layer=1, sheetOffset=146, tilemap=524, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=525, z=0},
		{layer=1, sheetOffset=145, tilemap=526, z=0},
		{layer=2, sheetOffset=148, tilemap=527, z=1},
		{layer=1, sheetOffset=146, tilemap=528, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=529, z=0},
		{layer=1, sheetOffset=145, tilemap=530, z=0},
		{layer=2, sheetOffset=148, tilemap=531, z=1},
		{layer=1, sheetOffset=146, tilemap=532, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=533, z=0},
		{layer=1, sheetOffset=145, tilemap=534, z=0},
		{layer=2, sheetOffset=148, tilemap=535, z=1},
		{layer=1, sheetOffset=146, tilemap=536, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=537, z=0},
		{layer=1, sheetOffset=145, tilemap=538, z=0},
		{layer=2, sheetOffset=148, tilemap=539, z=1},
		{layer=1, sheetOffset=146, tilemap=540, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=541, z=0},
		{layer=1, sheetOffset=145, tilemap=542, z=0},
		{layer=2, sheetOffset=148, tilemap=543, z=1},
		{layer=1, sheetOffset=146, tilemap=544, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=545, z=0},
		{layer=1, sheetOffset=3, tilemap=546, z=0},
		{layer=2, sheetOffset=6, tilemap=547, z=1},
		{layer=1, sheetOffset=4, tilemap=548, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=549, z=0},
		{layer=1, sheetOffset=3, tilemap=550, z=0},
		{layer=2, sheetOffset=6, tilemap=551, z=1},
		{layer=1, sheetOffset=4, tilemap=552, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=553, z=0},
		{layer=1, sheetOffset=3, tilemap=554, z=0},
		{layer=2, sheetOffset=6, tilemap=555, z=1},
		{layer=1, sheetOffset=4, tilemap=556, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=557, z=0},
		{layer=1, sheetOffset=3, tilemap=558, z=0},
		{layer=2, sheetOffset=6, tilemap=559, z=1},
		{layer=1, sheetOffset=4, tilemap=560, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=561, z=0},
		{layer=1, sheetOffset=97, tilemap=562, z=0},
		{layer=2, sheetOffset=100, tilemap=563, z=1},
		{layer=1, sheetOffset=98, tilemap=564, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=565, z=0},
		{layer=1, sheetOffset=3, tilemap=566, z=0},
		{layer=2, sheetOffset=6, tilemap=567, z=1},
		{layer=1, sheetOffset=4, tilemap=568, z=1}
	},
	{
		{layer=2, sheetOffset=149, tilemap=569, z=0},
		{layer=1, sheetOffset=149, tilemap=570, z=0},
		{layer=2, sheetOffset=150, tilemap=571, z=1},
		{layer=1, sheetOffset=150, tilemap=572, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=573, z=0},
		{layer=1, sheetOffset=3, tilemap=574, z=0},
		{layer=2, sheetOffset=6, tilemap=575, z=1},
		{layer=1, sheetOffset=4, tilemap=576, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=577, z=0},
		{layer=1, sheetOffset=3, tilemap=578, z=0},
		{layer=2, sheetOffset=6, tilemap=579, z=1},
		{layer=1, sheetOffset=4, tilemap=580, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=581, z=0},
		{layer=1, sheetOffset=3, tilemap=582, z=0},
		{layer=2, sheetOffset=6, tilemap=583, z=1},
		{layer=1, sheetOffset=4, tilemap=584, z=1}
	},
	{
		{layer=2, sheetOffset=149, tilemap=585, z=0},
		{layer=1, sheetOffset=149, tilemap=586, z=0},
		{layer=2, sheetOffset=150, tilemap=587, z=1},
		{layer=1, sheetOffset=150, tilemap=588, z=1}
	},
	{
		{layer=2, sheetOffset=151, tilemap=589, z=0},
		{layer=1, sheetOffset=151, tilemap=590, z=0},
		{layer=2, sheetOffset=152, tilemap=591, z=1},
		{layer=1, sheetOffset=152, tilemap=592, z=1}
	},
	{
		{layer=2, sheetOffset=143, tilemap=593, z=0},
		{layer=1, sheetOffset=141, tilemap=594, z=0},
		{layer=2, sheetOffset=144, tilemap=595, z=1},
		{layer=1, sheetOffset=142, tilemap=596, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=597, z=0},
		{layer=1, sheetOffset=17, tilemap=598, z=0},
		{layer=2, sheetOffset=20, tilemap=599, z=1},
		{layer=1, sheetOffset=18, tilemap=600, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=601, z=0},
		{layer=1, sheetOffset=17, tilemap=602, z=0},
		{layer=2, sheetOffset=20, tilemap=603, z=1},
		{layer=1, sheetOffset=18, tilemap=604, z=1}
	},
	{
		{layer=2, sheetOffset=155, tilemap=605, z=0},
		{layer=1, sheetOffset=153, tilemap=606, z=0},
		{layer=2, sheetOffset=156, tilemap=607, z=1},
		{layer=1, sheetOffset=154, tilemap=608, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=609, z=0},
		{layer=1, sheetOffset=21, tilemap=610, z=0},
		{layer=2, sheetOffset=24, tilemap=611, z=1},
		{layer=1, sheetOffset=22, tilemap=612, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=613, z=0},
		{layer=1, sheetOffset=21, tilemap=614, z=0},
		{layer=2, sheetOffset=24, tilemap=615, z=1},
		{layer=1, sheetOffset=22, tilemap=616, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=617, z=0},
		{layer=1, sheetOffset=21, tilemap=618, z=0},
		{layer=2, sheetOffset=24, tilemap=619, z=1},
		{layer=1, sheetOffset=22, tilemap=620, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=621, z=0},
		{layer=1, sheetOffset=21, tilemap=622, z=0},
		{layer=2, sheetOffset=24, tilemap=623, z=1},
		{layer=1, sheetOffset=22, tilemap=624, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=625, z=0},
		{layer=1, sheetOffset=21, tilemap=626, z=0},
		{layer=2, sheetOffset=24, tilemap=627, z=1},
		{layer=1, sheetOffset=22, tilemap=628, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=629, z=0},
		{layer=1, sheetOffset=21, tilemap=630, z=0},
		{layer=2, sheetOffset=24, tilemap=631, z=1},
		{layer=1, sheetOffset=22, tilemap=632, z=1}
	},
	{
		{layer=2, sheetOffset=159, tilemap=633, z=0},
		{layer=1, sheetOffset=157, tilemap=634, z=0},
		{layer=2, sheetOffset=160, tilemap=635, z=1},
		{layer=1, sheetOffset=158, tilemap=636, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=637, z=0},
		{layer=1, sheetOffset=113, tilemap=638, z=0},
		{layer=2, sheetOffset=114, tilemap=639, z=1},
		{layer=1, sheetOffset=114, tilemap=640, z=1}
	},
	{
		{layer=2, sheetOffset=119, tilemap=641, z=0},
		{layer=1, sheetOffset=119, tilemap=642, z=0},
		{layer=2, sheetOffset=120, tilemap=643, z=1},
		{layer=1, sheetOffset=120, tilemap=644, z=1}
	},
	{
		{layer=2, sheetOffset=59, tilemap=645, z=0},
		{layer=1, sheetOffset=57, tilemap=646, z=0},
		{layer=2, sheetOffset=60, tilemap=647, z=1},
		{layer=1, sheetOffset=58, tilemap=648, z=1}
	},
	{
		{layer=2, sheetOffset=163, tilemap=649, z=0},
		{layer=1, sheetOffset=161, tilemap=650, z=0},
		{layer=2, sheetOffset=164, tilemap=651, z=1},
		{layer=1, sheetOffset=162, tilemap=652, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=653, z=0},
		{layer=1, sheetOffset=21, tilemap=654, z=0},
		{layer=2, sheetOffset=24, tilemap=655, z=1},
		{layer=1, sheetOffset=22, tilemap=656, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=657, z=0},
		{layer=1, sheetOffset=21, tilemap=658, z=0},
		{layer=2, sheetOffset=24, tilemap=659, z=1},
		{layer=1, sheetOffset=22, tilemap=660, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=661, z=0},
		{layer=1, sheetOffset=21, tilemap=662, z=0},
		{layer=2, sheetOffset=24, tilemap=663, z=1},
		{layer=1, sheetOffset=22, tilemap=664, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=665, z=0},
		{layer=1, sheetOffset=137, tilemap=666, z=0},
		{layer=2, sheetOffset=140, tilemap=667, z=1},
		{layer=1, sheetOffset=138, tilemap=668, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=669, z=0},
		{layer=1, sheetOffset=51, tilemap=670, z=0},
		{layer=2, sheetOffset=84, tilemap=671, z=1},
		{layer=1, sheetOffset=52, tilemap=672, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=673, z=0},
		{layer=1, sheetOffset=105, tilemap=674, z=0},
		{layer=2, sheetOffset=108, tilemap=675, z=1},
		{layer=1, sheetOffset=106, tilemap=676, z=1}
	},
	{
		{layer=2, sheetOffset=167, tilemap=677, z=0},
		{layer=1, sheetOffset=165, tilemap=678, z=0},
		{layer=2, sheetOffset=168, tilemap=679, z=1},
		{layer=1, sheetOffset=166, tilemap=680, z=1}
	},
	{
		{layer=2, sheetOffset=171, tilemap=681, z=0},
		{layer=1, sheetOffset=169, tilemap=682, z=0},
		{layer=2, sheetOffset=172, tilemap=683, z=1},
		{layer=1, sheetOffset=170, tilemap=684, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=685, z=0},
		{layer=1, sheetOffset=113, tilemap=686, z=0},
		{layer=2, sheetOffset=114, tilemap=687, z=1},
		{layer=1, sheetOffset=114, tilemap=688, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=689, z=0},
		{layer=1, sheetOffset=113, tilemap=690, z=0},
		{layer=2, sheetOffset=114, tilemap=691, z=1},
		{layer=1, sheetOffset=114, tilemap=692, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=693, z=0},
		{layer=1, sheetOffset=105, tilemap=694, z=0},
		{layer=2, sheetOffset=108, tilemap=695, z=1},
		{layer=1, sheetOffset=106, tilemap=696, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=697, z=0},
		{layer=1, sheetOffset=173, tilemap=698, z=0},
		{layer=2, sheetOffset=176, tilemap=699, z=1},
		{layer=1, sheetOffset=174, tilemap=700, z=1}
	},
	{
		{layer=2, sheetOffset=149, tilemap=701, z=0},
		{layer=1, sheetOffset=149, tilemap=702, z=0},
		{layer=2, sheetOffset=150, tilemap=703, z=1},
		{layer=1, sheetOffset=150, tilemap=704, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=705, z=0},
		{layer=1, sheetOffset=17, tilemap=706, z=0},
		{layer=2, sheetOffset=20, tilemap=707, z=1},
		{layer=1, sheetOffset=18, tilemap=708, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=709, z=0},
		{layer=1, sheetOffset=97, tilemap=710, z=0},
		{layer=2, sheetOffset=100, tilemap=711, z=1},
		{layer=1, sheetOffset=98, tilemap=712, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=713, z=0},
		{layer=1, sheetOffset=89, tilemap=714, z=0},
		{layer=2, sheetOffset=92, tilemap=715, z=1},
		{layer=1, sheetOffset=90, tilemap=716, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=717, z=0},
		{layer=1, sheetOffset=93, tilemap=718, z=0},
		{layer=2, sheetOffset=96, tilemap=719, z=1},
		{layer=1, sheetOffset=94, tilemap=720, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=721, z=0},
		{layer=1, sheetOffset=17, tilemap=722, z=0},
		{layer=2, sheetOffset=20, tilemap=723, z=1},
		{layer=1, sheetOffset=18, tilemap=724, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=725, z=0},
		{layer=1, sheetOffset=17, tilemap=726, z=0},
		{layer=2, sheetOffset=20, tilemap=727, z=1},
		{layer=1, sheetOffset=18, tilemap=728, z=1}
	},
	{
		{layer=2, sheetOffset=119, tilemap=729, z=0},
		{layer=1, sheetOffset=119, tilemap=730, z=0},
		{layer=2, sheetOffset=120, tilemap=731, z=1},
		{layer=1, sheetOffset=120, tilemap=732, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=733, z=0},
		{layer=1, sheetOffset=21, tilemap=734, z=0},
		{layer=2, sheetOffset=24, tilemap=735, z=1},
		{layer=1, sheetOffset=22, tilemap=736, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=737, z=0},
		{layer=1, sheetOffset=21, tilemap=738, z=0},
		{layer=2, sheetOffset=24, tilemap=739, z=1},
		{layer=1, sheetOffset=22, tilemap=740, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=741, z=0},
		{layer=1, sheetOffset=21, tilemap=742, z=0},
		{layer=2, sheetOffset=24, tilemap=743, z=1},
		{layer=1, sheetOffset=22, tilemap=744, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=745, z=0},
		{layer=1, sheetOffset=21, tilemap=746, z=0},
		{layer=2, sheetOffset=24, tilemap=747, z=1},
		{layer=1, sheetOffset=22, tilemap=748, z=1}
	},
	{
		{layer=2, sheetOffset=179, tilemap=749, z=0},
		{layer=1, sheetOffset=177, tilemap=750, z=0},
		{layer=2, sheetOffset=180, tilemap=751, z=1},
		{layer=1, sheetOffset=178, tilemap=752, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=753, z=0},
		{layer=1, sheetOffset=21, tilemap=754, z=0},
		{layer=2, sheetOffset=24, tilemap=755, z=1},
		{layer=1, sheetOffset=22, tilemap=756, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=757, z=0},
		{layer=1, sheetOffset=21, tilemap=758, z=0},
		{layer=2, sheetOffset=24, tilemap=759, z=1},
		{layer=1, sheetOffset=22, tilemap=760, z=1}
	},
	{
		{layer=2, sheetOffset=183, tilemap=761, z=0},
		{layer=1, sheetOffset=181, tilemap=762, z=0},
		{layer=2, sheetOffset=184, tilemap=763, z=1},
		{layer=1, sheetOffset=182, tilemap=764, z=1}
	},
	{},
	{
		{layer=2, sheetOffset=23, tilemap=765, z=0},
		{layer=1, sheetOffset=21, tilemap=766, z=0},
		{layer=2, sheetOffset=24, tilemap=767, z=1},
		{layer=1, sheetOffset=22, tilemap=768, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=769, z=0},
		{layer=1, sheetOffset=21, tilemap=770, z=0},
		{layer=2, sheetOffset=24, tilemap=771, z=1},
		{layer=1, sheetOffset=22, tilemap=772, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=773, z=0},
		{layer=1, sheetOffset=21, tilemap=774, z=0},
		{layer=2, sheetOffset=24, tilemap=775, z=1},
		{layer=1, sheetOffset=22, tilemap=776, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=777, z=0},
		{layer=1, sheetOffset=21, tilemap=778, z=0},
		{layer=2, sheetOffset=24, tilemap=779, z=1},
		{layer=1, sheetOffset=22, tilemap=780, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=781, z=0},
		{layer=1, sheetOffset=21, tilemap=782, z=0},
		{layer=2, sheetOffset=24, tilemap=783, z=1},
		{layer=1, sheetOffset=22, tilemap=784, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=785, z=0},
		{layer=1, sheetOffset=21, tilemap=786, z=0},
		{layer=2, sheetOffset=24, tilemap=787, z=1},
		{layer=1, sheetOffset=22, tilemap=788, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=789, z=0},
		{layer=1, sheetOffset=21, tilemap=790, z=0},
		{layer=2, sheetOffset=24, tilemap=791, z=1},
		{layer=1, sheetOffset=22, tilemap=792, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=793, z=0},
		{layer=1, sheetOffset=21, tilemap=794, z=0},
		{layer=2, sheetOffset=24, tilemap=795, z=1},
		{layer=1, sheetOffset=22, tilemap=796, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=797, z=0},
		{layer=1, sheetOffset=21, tilemap=798, z=0},
		{layer=2, sheetOffset=24, tilemap=799, z=1},
		{layer=1, sheetOffset=22, tilemap=800, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=801, z=0},
		{layer=1, sheetOffset=21, tilemap=802, z=0},
		{layer=2, sheetOffset=24, tilemap=803, z=1},
		{layer=1, sheetOffset=22, tilemap=804, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=805, z=0},
		{layer=1, sheetOffset=133, tilemap=806, z=0},
		{layer=2, sheetOffset=136, tilemap=807, z=1},
		{layer=1, sheetOffset=134, tilemap=808, z=1}
	},
	{
		{layer=2, sheetOffset=37, tilemap=809, z=0},
		{layer=1, sheetOffset=35, tilemap=810, z=0},
		{layer=2, sheetOffset=38, tilemap=811, z=1},
		{layer=1, sheetOffset=36, tilemap=812, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=813, z=0},
		{layer=1, sheetOffset=113, tilemap=814, z=0},
		{layer=2, sheetOffset=114, tilemap=815, z=1},
		{layer=1, sheetOffset=114, tilemap=816, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=817, z=0},
		{layer=1, sheetOffset=113, tilemap=818, z=0},
		{layer=2, sheetOffset=114, tilemap=819, z=1},
		{layer=1, sheetOffset=114, tilemap=820, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=821, z=0},
		{layer=1, sheetOffset=105, tilemap=822, z=0},
		{layer=2, sheetOffset=108, tilemap=823, z=1},
		{layer=1, sheetOffset=106, tilemap=824, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=825, z=0},
		{layer=2, sheetOffset=10, tilemap=826, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=827, z=0},
		{layer=1, sheetOffset=137, tilemap=828, z=0},
		{layer=2, sheetOffset=140, tilemap=829, z=1},
		{layer=1, sheetOffset=138, tilemap=830, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=831, z=0},
		{layer=1, sheetOffset=97, tilemap=832, z=0},
		{layer=2, sheetOffset=100, tilemap=833, z=1},
		{layer=1, sheetOffset=98, tilemap=834, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=835, z=0},
		{layer=1, sheetOffset=113, tilemap=836, z=0},
		{layer=2, sheetOffset=114, tilemap=837, z=1},
		{layer=1, sheetOffset=114, tilemap=838, z=1}
	},
	{
		{layer=2, sheetOffset=185, tilemap=839, z=0},
		{layer=1, sheetOffset=185, tilemap=840, z=0},
		{layer=2, sheetOffset=186, tilemap=841, z=1},
		{layer=1, sheetOffset=186, tilemap=842, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=843, z=0},
		{layer=1, sheetOffset=93, tilemap=844, z=0},
		{layer=2, sheetOffset=96, tilemap=845, z=1},
		{layer=1, sheetOffset=94, tilemap=846, z=1}
	},
	{
		{layer=2, sheetOffset=189, tilemap=847, z=0},
		{layer=1, sheetOffset=187, tilemap=848, z=0},
		{layer=2, sheetOffset=190, tilemap=849, z=1},
		{layer=1, sheetOffset=188, tilemap=850, z=1}
	},
	{},
	{},
	{},
	{
		{layer=2, sheetOffset=23, tilemap=851, z=0},
		{layer=1, sheetOffset=21, tilemap=852, z=0},
		{layer=2, sheetOffset=24, tilemap=853, z=1},
		{layer=1, sheetOffset=22, tilemap=854, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=855, z=0},
		{layer=1, sheetOffset=21, tilemap=856, z=0},
		{layer=2, sheetOffset=24, tilemap=857, z=1},
		{layer=1, sheetOffset=22, tilemap=858, z=1}
	},
	{},
	{},
	{},
	{},
	{
		{layer=2, sheetOffset=193, tilemap=859, z=0},
		{layer=1, sheetOffset=191, tilemap=860, z=0},
		{layer=2, sheetOffset=194, tilemap=861, z=1},
		{layer=1, sheetOffset=192, tilemap=862, z=1}
	},
	{
		{layer=2, sheetOffset=197, tilemap=863, z=0},
		{layer=1, sheetOffset=195, tilemap=864, z=0},
		{layer=2, sheetOffset=198, tilemap=865, z=1},
		{layer=1, sheetOffset=196, tilemap=866, z=1}
	},
	{
		{layer=2, sheetOffset=193, tilemap=867, z=0},
		{layer=1, sheetOffset=191, tilemap=868, z=0},
		{layer=2, sheetOffset=194, tilemap=869, z=1},
		{layer=1, sheetOffset=192, tilemap=870, z=1}
	},
	{
		{layer=2, sheetOffset=201, tilemap=871, z=0},
		{layer=1, sheetOffset=199, tilemap=872, z=0},
		{layer=2, sheetOffset=202, tilemap=873, z=1},
		{layer=1, sheetOffset=200, tilemap=874, z=1}
	},
	{
		{layer=2, sheetOffset=193, tilemap=875, z=0},
		{layer=1, sheetOffset=191, tilemap=876, z=0},
		{layer=2, sheetOffset=194, tilemap=877, z=1},
		{layer=1, sheetOffset=192, tilemap=878, z=1}
	},
	{
		{layer=2, sheetOffset=205, tilemap=879, z=0},
		{layer=1, sheetOffset=203, tilemap=880, z=0},
		{layer=2, sheetOffset=206, tilemap=881, z=1},
		{layer=1, sheetOffset=204, tilemap=882, z=1}
	},
	{
		{layer=2, sheetOffset=197, tilemap=883, z=0},
		{layer=1, sheetOffset=195, tilemap=884, z=0},
		{layer=2, sheetOffset=198, tilemap=885, z=1},
		{layer=1, sheetOffset=196, tilemap=886, z=1}
	},
	{
		{layer=2, sheetOffset=197, tilemap=887, z=0},
		{layer=1, sheetOffset=195, tilemap=888, z=0},
		{layer=2, sheetOffset=198, tilemap=889, z=1},
		{layer=1, sheetOffset=196, tilemap=890, z=1}
	},
	{
		{layer=2, sheetOffset=193, tilemap=891, z=0},
		{layer=1, sheetOffset=191, tilemap=892, z=0},
		{layer=2, sheetOffset=194, tilemap=893, z=1},
		{layer=1, sheetOffset=192, tilemap=894, z=1}
	},
	{
		{layer=2, sheetOffset=209, tilemap=895, z=0},
		{layer=1, sheetOffset=207, tilemap=896, z=0},
		{layer=2, sheetOffset=210, tilemap=897, z=1},
		{layer=1, sheetOffset=208, tilemap=898, z=1}
	},
	{
		{layer=2, sheetOffset=213, tilemap=899, z=0},
		{layer=1, sheetOffset=211, tilemap=900, z=0},
		{layer=2, sheetOffset=214, tilemap=901, z=1},
		{layer=1, sheetOffset=212, tilemap=902, z=1}
	},
	{
		{layer=2, sheetOffset=209, tilemap=903, z=0},
		{layer=1, sheetOffset=207, tilemap=904, z=0},
		{layer=2, sheetOffset=210, tilemap=905, z=1},
		{layer=1, sheetOffset=208, tilemap=906, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=907, z=0},
		{layer=1, sheetOffset=215, tilemap=908, z=0},
		{layer=2, sheetOffset=218, tilemap=909, z=1},
		{layer=1, sheetOffset=216, tilemap=910, z=1}
	},
	{
		{layer=2, sheetOffset=213, tilemap=911, z=0},
		{layer=1, sheetOffset=211, tilemap=912, z=0},
		{layer=2, sheetOffset=214, tilemap=913, z=1},
		{layer=1, sheetOffset=212, tilemap=914, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=915, z=0},
		{layer=1, sheetOffset=21, tilemap=916, z=0},
		{layer=2, sheetOffset=24, tilemap=917, z=1},
		{layer=1, sheetOffset=22, tilemap=918, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=919, z=0},
		{layer=1, sheetOffset=21, tilemap=920, z=0},
		{layer=2, sheetOffset=24, tilemap=921, z=1},
		{layer=1, sheetOffset=22, tilemap=922, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=923, z=0},
		{layer=1, sheetOffset=21, tilemap=924, z=0},
		{layer=2, sheetOffset=24, tilemap=925, z=1},
		{layer=1, sheetOffset=22, tilemap=926, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=927, z=0},
		{layer=1, sheetOffset=21, tilemap=928, z=0},
		{layer=2, sheetOffset=24, tilemap=929, z=1},
		{layer=1, sheetOffset=22, tilemap=930, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=931, z=0},
		{layer=1, sheetOffset=21, tilemap=932, z=0},
		{layer=2, sheetOffset=24, tilemap=933, z=1},
		{layer=1, sheetOffset=22, tilemap=934, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=935, z=0},
		{layer=1, sheetOffset=219, tilemap=936, z=0},
		{layer=2, sheetOffset=222, tilemap=937, z=1},
		{layer=1, sheetOffset=220, tilemap=938, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=939, z=0},
		{layer=1, sheetOffset=219, tilemap=940, z=0},
		{layer=2, sheetOffset=222, tilemap=941, z=1},
		{layer=1, sheetOffset=220, tilemap=942, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=943, z=0},
		{layer=1, sheetOffset=219, tilemap=944, z=0},
		{layer=2, sheetOffset=222, tilemap=945, z=1},
		{layer=1, sheetOffset=220, tilemap=946, z=1}
	},
	{
		{layer=2, sheetOffset=225, tilemap=947, z=0},
		{layer=1, sheetOffset=223, tilemap=948, z=0},
		{layer=2, sheetOffset=226, tilemap=949, z=1},
		{layer=1, sheetOffset=224, tilemap=950, z=1}
	},
	{
		{layer=2, sheetOffset=229, tilemap=951, z=0},
		{layer=1, sheetOffset=227, tilemap=952, z=0},
		{layer=2, sheetOffset=230, tilemap=953, z=1},
		{layer=1, sheetOffset=228, tilemap=954, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=955, z=0},
		{layer=1, sheetOffset=231, tilemap=956, z=0},
		{layer=2, sheetOffset=234, tilemap=957, z=1},
		{layer=1, sheetOffset=232, tilemap=958, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=959, z=0},
		{layer=1, sheetOffset=235, tilemap=960, z=0},
		{layer=2, sheetOffset=238, tilemap=961, z=1},
		{layer=1, sheetOffset=236, tilemap=962, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=963, z=0},
		{layer=1, sheetOffset=215, tilemap=964, z=0},
		{layer=2, sheetOffset=218, tilemap=965, z=1},
		{layer=1, sheetOffset=216, tilemap=966, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=967, z=0},
		{layer=1, sheetOffset=215, tilemap=968, z=0},
		{layer=2, sheetOffset=218, tilemap=969, z=1},
		{layer=1, sheetOffset=216, tilemap=970, z=1}
	},
	{
		{layer=2, sheetOffset=241, tilemap=971, z=0},
		{layer=1, sheetOffset=239, tilemap=972, z=0},
		{layer=2, sheetOffset=242, tilemap=973, z=1},
		{layer=1, sheetOffset=240, tilemap=974, z=1}
	},
	{
		{layer=2, sheetOffset=245, tilemap=975, z=0},
		{layer=1, sheetOffset=243, tilemap=976, z=0},
		{layer=2, sheetOffset=246, tilemap=977, z=1},
		{layer=1, sheetOffset=244, tilemap=978, z=1}
	},
	{
		{layer=2, sheetOffset=249, tilemap=979, z=0},
		{layer=1, sheetOffset=247, tilemap=980, z=0},
		{layer=2, sheetOffset=250, tilemap=981, z=1},
		{layer=1, sheetOffset=248, tilemap=982, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=983, z=0},
		{layer=1, sheetOffset=251, tilemap=984, z=0},
		{layer=2, sheetOffset=254, tilemap=985, z=1},
		{layer=1, sheetOffset=252, tilemap=986, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=987, z=0},
		{layer=1, sheetOffset=251, tilemap=988, z=0},
		{layer=2, sheetOffset=254, tilemap=989, z=1},
		{layer=1, sheetOffset=252, tilemap=990, z=1}
	},
	{
		{layer=2, sheetOffset=257, tilemap=991, z=0},
		{layer=1, sheetOffset=255, tilemap=992, z=0},
		{layer=2, sheetOffset=258, tilemap=993, z=1},
		{layer=1, sheetOffset=256, tilemap=994, z=1}
	},
	{
		{layer=2, sheetOffset=261, tilemap=995, z=0},
		{layer=1, sheetOffset=259, tilemap=996, z=0},
		{layer=2, sheetOffset=262, tilemap=997, z=1},
		{layer=1, sheetOffset=260, tilemap=998, z=1}
	},
	{
		{layer=2, sheetOffset=265, tilemap=999, z=0},
		{layer=1, sheetOffset=263, tilemap=1000, z=0},
		{layer=2, sheetOffset=266, tilemap=1001, z=1},
		{layer=1, sheetOffset=264, tilemap=1002, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=1003, z=0},
		{layer=1, sheetOffset=267, tilemap=1004, z=0},
		{layer=2, sheetOffset=270, tilemap=1005, z=1},
		{layer=1, sheetOffset=268, tilemap=1006, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=1007, z=0},
		{layer=1, sheetOffset=267, tilemap=1008, z=0},
		{layer=2, sheetOffset=270, tilemap=1009, z=1},
		{layer=1, sheetOffset=268, tilemap=1010, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=1011, z=0},
		{layer=1, sheetOffset=267, tilemap=1012, z=0},
		{layer=2, sheetOffset=270, tilemap=1013, z=1},
		{layer=1, sheetOffset=268, tilemap=1014, z=1}
	},
	{
		{layer=2, sheetOffset=273, tilemap=1015, z=0},
		{layer=1, sheetOffset=271, tilemap=1016, z=0},
		{layer=2, sheetOffset=274, tilemap=1017, z=1},
		{layer=1, sheetOffset=272, tilemap=1018, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=1019, z=0},
		{layer=1, sheetOffset=267, tilemap=1020, z=0},
		{layer=2, sheetOffset=270, tilemap=1021, z=1},
		{layer=1, sheetOffset=268, tilemap=1022, z=1}
	},
	{
		{layer=2, sheetOffset=273, tilemap=1023, z=0},
		{layer=1, sheetOffset=271, tilemap=1024, z=0},
		{layer=2, sheetOffset=274, tilemap=1025, z=1},
		{layer=1, sheetOffset=272, tilemap=1026, z=1}
	},
	{
		{layer=2, sheetOffset=273, tilemap=1027, z=0},
		{layer=1, sheetOffset=271, tilemap=1028, z=0},
		{layer=2, sheetOffset=274, tilemap=1029, z=1},
		{layer=1, sheetOffset=272, tilemap=1030, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=1031, z=0},
		{layer=1, sheetOffset=267, tilemap=1032, z=0},
		{layer=2, sheetOffset=270, tilemap=1033, z=1},
		{layer=1, sheetOffset=268, tilemap=1034, z=1}
	},
	{
		{layer=2, sheetOffset=277, tilemap=1035, z=0},
		{layer=1, sheetOffset=275, tilemap=1036, z=0},
		{layer=2, sheetOffset=278, tilemap=1037, z=1},
		{layer=1, sheetOffset=276, tilemap=1038, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=1039, z=0},
		{layer=1, sheetOffset=113, tilemap=1040, z=0},
		{layer=2, sheetOffset=114, tilemap=1041, z=1},
		{layer=1, sheetOffset=114, tilemap=1042, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=1043, z=0},
		{layer=1, sheetOffset=113, tilemap=1044, z=0},
		{layer=2, sheetOffset=114, tilemap=1045, z=1},
		{layer=1, sheetOffset=114, tilemap=1046, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=1047, z=0},
		{layer=1, sheetOffset=113, tilemap=1048, z=0},
		{layer=2, sheetOffset=114, tilemap=1049, z=1},
		{layer=1, sheetOffset=114, tilemap=1050, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=1051, z=0},
		{layer=1, sheetOffset=113, tilemap=1052, z=0},
		{layer=2, sheetOffset=114, tilemap=1053, z=1},
		{layer=1, sheetOffset=114, tilemap=1054, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=1055, z=0},
		{layer=1, sheetOffset=113, tilemap=1056, z=0},
		{layer=2, sheetOffset=114, tilemap=1057, z=1},
		{layer=1, sheetOffset=114, tilemap=1058, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=1059, z=0},
		{layer=1, sheetOffset=43, tilemap=1060, z=0},
		{layer=2, sheetOffset=46, tilemap=1061, z=1},
		{layer=1, sheetOffset=44, tilemap=1062, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=1063, z=0},
		{layer=1, sheetOffset=43, tilemap=1064, z=0},
		{layer=2, sheetOffset=46, tilemap=1065, z=1},
		{layer=1, sheetOffset=44, tilemap=1066, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=1067, z=0},
		{layer=1, sheetOffset=43, tilemap=1068, z=0},
		{layer=2, sheetOffset=46, tilemap=1069, z=1},
		{layer=1, sheetOffset=44, tilemap=1070, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=1071, z=0},
		{layer=1, sheetOffset=279, tilemap=1072, z=0},
		{layer=2, sheetOffset=282, tilemap=1073, z=1},
		{layer=1, sheetOffset=280, tilemap=1074, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=1075, z=0},
		{layer=1, sheetOffset=133, tilemap=1076, z=0},
		{layer=2, sheetOffset=136, tilemap=1077, z=1},
		{layer=1, sheetOffset=134, tilemap=1078, z=1}
	},
	{},
	{
		{layer=2, sheetOffset=237, tilemap=1079, z=0},
		{layer=1, sheetOffset=235, tilemap=1080, z=0},
		{layer=2, sheetOffset=238, tilemap=1081, z=1},
		{layer=1, sheetOffset=236, tilemap=1082, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1083, z=0},
		{layer=1, sheetOffset=21, tilemap=1084, z=0},
		{layer=2, sheetOffset=24, tilemap=1085, z=1},
		{layer=1, sheetOffset=22, tilemap=1086, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1087, z=0},
		{layer=1, sheetOffset=21, tilemap=1088, z=0},
		{layer=2, sheetOffset=24, tilemap=1089, z=1},
		{layer=1, sheetOffset=22, tilemap=1090, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1091, z=0},
		{layer=1, sheetOffset=21, tilemap=1092, z=0},
		{layer=2, sheetOffset=24, tilemap=1093, z=1},
		{layer=1, sheetOffset=22, tilemap=1094, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=1095, z=0},
		{layer=1, sheetOffset=231, tilemap=1096, z=0},
		{layer=2, sheetOffset=234, tilemap=1097, z=1},
		{layer=1, sheetOffset=232, tilemap=1098, z=1}
	},
	{
		{layer=2, sheetOffset=229, tilemap=1099, z=0},
		{layer=1, sheetOffset=227, tilemap=1100, z=0},
		{layer=2, sheetOffset=230, tilemap=1101, z=1},
		{layer=1, sheetOffset=228, tilemap=1102, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=1103, z=0},
		{layer=1, sheetOffset=235, tilemap=1104, z=0},
		{layer=2, sheetOffset=238, tilemap=1105, z=1},
		{layer=1, sheetOffset=236, tilemap=1106, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=1107, z=0},
		{layer=1, sheetOffset=235, tilemap=1108, z=0},
		{layer=2, sheetOffset=238, tilemap=1109, z=1},
		{layer=1, sheetOffset=236, tilemap=1110, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=1111, z=0},
		{layer=1, sheetOffset=235, tilemap=1112, z=0},
		{layer=2, sheetOffset=238, tilemap=1113, z=1},
		{layer=1, sheetOffset=236, tilemap=1114, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=1115, z=0},
		{layer=1, sheetOffset=251, tilemap=1116, z=0},
		{layer=2, sheetOffset=254, tilemap=1117, z=1},
		{layer=1, sheetOffset=252, tilemap=1118, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=1119, z=0},
		{layer=1, sheetOffset=97, tilemap=1120, z=0},
		{layer=2, sheetOffset=100, tilemap=1121, z=1},
		{layer=1, sheetOffset=98, tilemap=1122, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=1123, z=0},
		{layer=1, sheetOffset=283, tilemap=1124, z=0},
		{layer=2, sheetOffset=286, tilemap=1125, z=1},
		{layer=1, sheetOffset=284, tilemap=1126, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=1127, z=0},
		{layer=1, sheetOffset=283, tilemap=1128, z=0},
		{layer=2, sheetOffset=286, tilemap=1129, z=1},
		{layer=1, sheetOffset=284, tilemap=1130, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=1131, z=0},
		{layer=1, sheetOffset=283, tilemap=1132, z=0},
		{layer=2, sheetOffset=286, tilemap=1133, z=1},
		{layer=1, sheetOffset=284, tilemap=1134, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=1135, z=0},
		{layer=1, sheetOffset=283, tilemap=1136, z=0},
		{layer=2, sheetOffset=286, tilemap=1137, z=1},
		{layer=1, sheetOffset=284, tilemap=1138, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=1139, z=0},
		{layer=1, sheetOffset=173, tilemap=1140, z=0},
		{layer=2, sheetOffset=176, tilemap=1141, z=1},
		{layer=1, sheetOffset=174, tilemap=1142, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=1143, z=0},
		{layer=1, sheetOffset=235, tilemap=1144, z=0},
		{layer=2, sheetOffset=238, tilemap=1145, z=1},
		{layer=1, sheetOffset=236, tilemap=1146, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=1147, z=0},
		{layer=1, sheetOffset=231, tilemap=1148, z=0},
		{layer=2, sheetOffset=234, tilemap=1149, z=1},
		{layer=1, sheetOffset=232, tilemap=1150, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=1151, z=0},
		{layer=1, sheetOffset=279, tilemap=1152, z=0},
		{layer=2, sheetOffset=282, tilemap=1153, z=1},
		{layer=1, sheetOffset=280, tilemap=1154, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=1155, z=0},
		{layer=1, sheetOffset=279, tilemap=1156, z=0},
		{layer=2, sheetOffset=282, tilemap=1157, z=1},
		{layer=1, sheetOffset=280, tilemap=1158, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1159, z=0},
		{layer=1, sheetOffset=89, tilemap=1160, z=0},
		{layer=2, sheetOffset=92, tilemap=1161, z=1},
		{layer=1, sheetOffset=90, tilemap=1162, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1163, z=0},
		{layer=1, sheetOffset=89, tilemap=1164, z=0},
		{layer=2, sheetOffset=92, tilemap=1165, z=1},
		{layer=1, sheetOffset=90, tilemap=1166, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1167, z=0},
		{layer=1, sheetOffset=89, tilemap=1168, z=0},
		{layer=2, sheetOffset=92, tilemap=1169, z=1},
		{layer=1, sheetOffset=90, tilemap=1170, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1171, z=0},
		{layer=1, sheetOffset=89, tilemap=1172, z=0},
		{layer=2, sheetOffset=92, tilemap=1173, z=1},
		{layer=1, sheetOffset=90, tilemap=1174, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1175, z=0},
		{layer=1, sheetOffset=21, tilemap=1176, z=0},
		{layer=2, sheetOffset=24, tilemap=1177, z=1},
		{layer=1, sheetOffset=22, tilemap=1178, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1179, z=0},
		{layer=1, sheetOffset=89, tilemap=1180, z=0},
		{layer=2, sheetOffset=92, tilemap=1181, z=1},
		{layer=1, sheetOffset=90, tilemap=1182, z=1}
	},
	{
		{layer=2, sheetOffset=277, tilemap=1183, z=0},
		{layer=1, sheetOffset=275, tilemap=1184, z=0},
		{layer=2, sheetOffset=278, tilemap=1185, z=1},
		{layer=1, sheetOffset=276, tilemap=1186, z=1}
	},
	{
		{layer=2, sheetOffset=277, tilemap=1187, z=0},
		{layer=1, sheetOffset=275, tilemap=1188, z=0},
		{layer=2, sheetOffset=278, tilemap=1189, z=1},
		{layer=1, sheetOffset=276, tilemap=1190, z=1}
	},
	{
		{layer=2, sheetOffset=53, tilemap=1191, z=0},
		{layer=1, sheetOffset=51, tilemap=1192, z=0},
		{layer=2, sheetOffset=54, tilemap=1193, z=1},
		{layer=1, sheetOffset=52, tilemap=1194, z=1}
	},
	{
		{layer=2, sheetOffset=53, tilemap=1195, z=0},
		{layer=1, sheetOffset=51, tilemap=1196, z=0},
		{layer=2, sheetOffset=54, tilemap=1197, z=1},
		{layer=1, sheetOffset=52, tilemap=1198, z=1}
	},
	{
		{layer=2, sheetOffset=287, tilemap=1199, z=0},
		{layer=1, sheetOffset=287, tilemap=1200, z=0},
		{layer=2, sheetOffset=288, tilemap=1201, z=1},
		{layer=1, sheetOffset=288, tilemap=1202, z=1}
	},
	{
		{layer=2, sheetOffset=159, tilemap=1203, z=0},
		{layer=1, sheetOffset=157, tilemap=1204, z=0},
		{layer=2, sheetOffset=160, tilemap=1205, z=1},
		{layer=1, sheetOffset=158, tilemap=1206, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=1207, z=0},
		{layer=1, sheetOffset=43, tilemap=1208, z=0},
		{layer=2, sheetOffset=46, tilemap=1209, z=1},
		{layer=1, sheetOffset=44, tilemap=1210, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=1211, z=0},
		{layer=1, sheetOffset=43, tilemap=1212, z=0},
		{layer=2, sheetOffset=46, tilemap=1213, z=1},
		{layer=1, sheetOffset=44, tilemap=1214, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=1215, z=0},
		{layer=1, sheetOffset=3, tilemap=1216, z=0},
		{layer=2, sheetOffset=6, tilemap=1217, z=1},
		{layer=1, sheetOffset=4, tilemap=1218, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=1219, z=0},
		{layer=1, sheetOffset=3, tilemap=1220, z=0},
		{layer=2, sheetOffset=6, tilemap=1221, z=1},
		{layer=1, sheetOffset=4, tilemap=1222, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=1223, z=0},
		{layer=1, sheetOffset=279, tilemap=1224, z=0},
		{layer=2, sheetOffset=282, tilemap=1225, z=1},
		{layer=1, sheetOffset=280, tilemap=1226, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=1227, z=0},
		{layer=1, sheetOffset=279, tilemap=1228, z=0},
		{layer=2, sheetOffset=282, tilemap=1229, z=1},
		{layer=1, sheetOffset=280, tilemap=1230, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1231, z=0},
		{layer=1, sheetOffset=21, tilemap=1232, z=0},
		{layer=2, sheetOffset=24, tilemap=1233, z=1},
		{layer=1, sheetOffset=22, tilemap=1234, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1235, z=0},
		{layer=1, sheetOffset=21, tilemap=1236, z=0},
		{layer=2, sheetOffset=24, tilemap=1237, z=1},
		{layer=1, sheetOffset=22, tilemap=1238, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1239, z=0},
		{layer=1, sheetOffset=21, tilemap=1240, z=0},
		{layer=2, sheetOffset=24, tilemap=1241, z=1},
		{layer=1, sheetOffset=22, tilemap=1242, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1243, z=0},
		{layer=1, sheetOffset=21, tilemap=1244, z=0},
		{layer=2, sheetOffset=24, tilemap=1245, z=1},
		{layer=1, sheetOffset=22, tilemap=1246, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=1247, z=0},
		{layer=1, sheetOffset=215, tilemap=1248, z=0},
		{layer=2, sheetOffset=218, tilemap=1249, z=1},
		{layer=1, sheetOffset=216, tilemap=1250, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1251, z=0},
		{layer=1, sheetOffset=21, tilemap=1252, z=0},
		{layer=2, sheetOffset=24, tilemap=1253, z=1},
		{layer=1, sheetOffset=22, tilemap=1254, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=1255, z=0},
		{layer=1, sheetOffset=219, tilemap=1256, z=0},
		{layer=2, sheetOffset=222, tilemap=1257, z=1},
		{layer=1, sheetOffset=220, tilemap=1258, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=1259, z=0},
		{layer=1, sheetOffset=93, tilemap=1260, z=0},
		{layer=2, sheetOffset=96, tilemap=1261, z=1},
		{layer=1, sheetOffset=94, tilemap=1262, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=1263, z=0},
		{layer=1, sheetOffset=251, tilemap=1264, z=0},
		{layer=2, sheetOffset=254, tilemap=1265, z=1},
		{layer=1, sheetOffset=252, tilemap=1266, z=1}
	},
	{
		{layer=2, sheetOffset=291, tilemap=1267, z=0},
		{layer=1, sheetOffset=289, tilemap=1268, z=0},
		{layer=2, sheetOffset=292, tilemap=1269, z=1},
		{layer=1, sheetOffset=290, tilemap=1270, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=1271, z=0},
		{layer=1, sheetOffset=231, tilemap=1272, z=0},
		{layer=2, sheetOffset=234, tilemap=1273, z=1},
		{layer=1, sheetOffset=232, tilemap=1274, z=1}
	},
	{
		{layer=2, sheetOffset=295, tilemap=1275, z=0},
		{layer=1, sheetOffset=293, tilemap=1276, z=0},
		{layer=2, sheetOffset=296, tilemap=1277, z=1},
		{layer=1, sheetOffset=294, tilemap=1278, z=1}
	},
	{
		{layer=2, sheetOffset=299, tilemap=1279, z=0},
		{layer=1, sheetOffset=297, tilemap=1280, z=0},
		{layer=2, sheetOffset=300, tilemap=1281, z=1},
		{layer=1, sheetOffset=298, tilemap=1282, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=1283, z=0},
		{layer=1, sheetOffset=235, tilemap=1284, z=0},
		{layer=2, sheetOffset=238, tilemap=1285, z=1},
		{layer=1, sheetOffset=236, tilemap=1286, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=1287, z=0},
		{layer=1, sheetOffset=235, tilemap=1288, z=0},
		{layer=2, sheetOffset=238, tilemap=1289, z=1},
		{layer=1, sheetOffset=236, tilemap=1290, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=1291, z=0},
		{layer=1, sheetOffset=173, tilemap=1292, z=0},
		{layer=2, sheetOffset=176, tilemap=1293, z=1},
		{layer=1, sheetOffset=174, tilemap=1294, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=1295, z=0},
		{layer=1, sheetOffset=173, tilemap=1296, z=0},
		{layer=2, sheetOffset=176, tilemap=1297, z=1},
		{layer=1, sheetOffset=174, tilemap=1298, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=1299, z=0},
		{layer=1, sheetOffset=173, tilemap=1300, z=0},
		{layer=2, sheetOffset=176, tilemap=1301, z=1},
		{layer=1, sheetOffset=174, tilemap=1302, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=1303, z=0},
		{layer=1, sheetOffset=17, tilemap=1304, z=0},
		{layer=2, sheetOffset=20, tilemap=1305, z=1},
		{layer=1, sheetOffset=18, tilemap=1306, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=1307, z=0},
		{layer=1, sheetOffset=173, tilemap=1308, z=0},
		{layer=2, sheetOffset=176, tilemap=1309, z=1},
		{layer=1, sheetOffset=174, tilemap=1310, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1311, z=0},
		{layer=1, sheetOffset=89, tilemap=1312, z=0},
		{layer=2, sheetOffset=92, tilemap=1313, z=1},
		{layer=1, sheetOffset=90, tilemap=1314, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1315, z=0},
		{layer=1, sheetOffset=89, tilemap=1316, z=0},
		{layer=2, sheetOffset=92, tilemap=1317, z=1},
		{layer=1, sheetOffset=90, tilemap=1318, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1319, z=0},
		{layer=1, sheetOffset=89, tilemap=1320, z=0},
		{layer=2, sheetOffset=92, tilemap=1321, z=1},
		{layer=1, sheetOffset=90, tilemap=1322, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1323, z=0},
		{layer=1, sheetOffset=21, tilemap=1324, z=0},
		{layer=2, sheetOffset=24, tilemap=1325, z=1},
		{layer=1, sheetOffset=22, tilemap=1326, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1327, z=0},
		{layer=1, sheetOffset=89, tilemap=1328, z=0},
		{layer=2, sheetOffset=92, tilemap=1329, z=1},
		{layer=1, sheetOffset=90, tilemap=1330, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1331, z=0},
		{layer=1, sheetOffset=21, tilemap=1332, z=0},
		{layer=2, sheetOffset=24, tilemap=1333, z=1},
		{layer=1, sheetOffset=22, tilemap=1334, z=1}
	},
	{
		{layer=2, sheetOffset=301, tilemap=1335, z=0},
		{layer=1, sheetOffset=301, tilemap=1336, z=0},
		{layer=2, sheetOffset=302, tilemap=1337, z=1},
		{layer=1, sheetOffset=302, tilemap=1338, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=1339, z=0},
		{layer=1, sheetOffset=267, tilemap=1340, z=0},
		{layer=2, sheetOffset=270, tilemap=1341, z=1},
		{layer=1, sheetOffset=268, tilemap=1342, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=1343, z=0},
		{layer=1, sheetOffset=43, tilemap=1344, z=0},
		{layer=2, sheetOffset=82, tilemap=1345, z=1},
		{layer=1, sheetOffset=44, tilemap=1346, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=1347, z=0},
		{layer=1, sheetOffset=231, tilemap=1348, z=0},
		{layer=2, sheetOffset=234, tilemap=1349, z=1},
		{layer=1, sheetOffset=232, tilemap=1350, z=1}
	},
	{
		{layer=2, sheetOffset=305, tilemap=1351, z=0},
		{layer=1, sheetOffset=303, tilemap=1352, z=0},
		{layer=2, sheetOffset=306, tilemap=1353, z=1},
		{layer=1, sheetOffset=304, tilemap=1354, z=1}
	},
	{
		{layer=2, sheetOffset=309, tilemap=1355, z=0},
		{layer=1, sheetOffset=307, tilemap=1356, z=0},
		{layer=2, sheetOffset=310, tilemap=1357, z=1},
		{layer=1, sheetOffset=308, tilemap=1358, z=1}
	},
	{
		{layer=2, sheetOffset=313, tilemap=1359, z=0},
		{layer=1, sheetOffset=311, tilemap=1360, z=0},
		{layer=2, sheetOffset=314, tilemap=1361, z=1},
		{layer=1, sheetOffset=312, tilemap=1362, z=1}
	},
	{
		{layer=2, sheetOffset=315, tilemap=1363, z=0},
		{layer=1, sheetOffset=47, tilemap=1364, z=0},
		{layer=2, sheetOffset=316, tilemap=1365, z=1},
		{layer=1, sheetOffset=48, tilemap=1366, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=1367, z=0},
		{layer=1, sheetOffset=317, tilemap=1368, z=0},
		{layer=2, sheetOffset=320, tilemap=1369, z=1},
		{layer=1, sheetOffset=318, tilemap=1370, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=1371, z=0},
		{layer=1, sheetOffset=317, tilemap=1372, z=0},
		{layer=2, sheetOffset=320, tilemap=1373, z=1},
		{layer=1, sheetOffset=318, tilemap=1374, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=1375, z=0},
		{layer=1, sheetOffset=317, tilemap=1376, z=0},
		{layer=2, sheetOffset=320, tilemap=1377, z=1},
		{layer=1, sheetOffset=318, tilemap=1378, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=1379, z=0},
		{layer=1, sheetOffset=317, tilemap=1380, z=0},
		{layer=2, sheetOffset=320, tilemap=1381, z=1},
		{layer=1, sheetOffset=318, tilemap=1382, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=1383, z=0},
		{layer=1, sheetOffset=317, tilemap=1384, z=0},
		{layer=2, sheetOffset=320, tilemap=1385, z=1},
		{layer=1, sheetOffset=318, tilemap=1386, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=1387, z=0},
		{layer=1, sheetOffset=317, tilemap=1388, z=0},
		{layer=2, sheetOffset=320, tilemap=1389, z=1},
		{layer=1, sheetOffset=318, tilemap=1390, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1391, z=0},
		{layer=1, sheetOffset=21, tilemap=1392, z=0},
		{layer=2, sheetOffset=24, tilemap=1393, z=1},
		{layer=1, sheetOffset=22, tilemap=1394, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1395, z=0},
		{layer=1, sheetOffset=21, tilemap=1396, z=0},
		{layer=2, sheetOffset=24, tilemap=1397, z=1},
		{layer=1, sheetOffset=22, tilemap=1398, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1399, z=0},
		{layer=1, sheetOffset=21, tilemap=1400, z=0},
		{layer=2, sheetOffset=24, tilemap=1401, z=1},
		{layer=1, sheetOffset=22, tilemap=1402, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1403, z=0},
		{layer=1, sheetOffset=21, tilemap=1404, z=0},
		{layer=2, sheetOffset=24, tilemap=1405, z=1},
		{layer=1, sheetOffset=22, tilemap=1406, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1407, z=0},
		{layer=1, sheetOffset=21, tilemap=1408, z=0},
		{layer=2, sheetOffset=24, tilemap=1409, z=1},
		{layer=1, sheetOffset=22, tilemap=1410, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1411, z=0},
		{layer=1, sheetOffset=21, tilemap=1412, z=0},
		{layer=2, sheetOffset=24, tilemap=1413, z=1},
		{layer=1, sheetOffset=22, tilemap=1414, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=1415, z=0},
		{layer=1, sheetOffset=113, tilemap=1416, z=0},
		{layer=2, sheetOffset=114, tilemap=1417, z=1},
		{layer=1, sheetOffset=114, tilemap=1418, z=1}
	},
	{
		{layer=2, sheetOffset=323, tilemap=1419, z=0},
		{layer=1, sheetOffset=321, tilemap=1420, z=0},
		{layer=2, sheetOffset=324, tilemap=1421, z=1},
		{layer=1, sheetOffset=322, tilemap=1422, z=1}
	},
	{
		{layer=2, sheetOffset=327, tilemap=1423, z=0},
		{layer=1, sheetOffset=325, tilemap=1424, z=0},
		{layer=2, sheetOffset=328, tilemap=1425, z=1},
		{layer=1, sheetOffset=326, tilemap=1426, z=1}
	},
	{
		{layer=2, sheetOffset=87, tilemap=1427, z=0},
		{layer=1, sheetOffset=85, tilemap=1428, z=0},
		{layer=2, sheetOffset=88, tilemap=1429, z=1},
		{layer=1, sheetOffset=86, tilemap=1430, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=1431, z=0},
		{layer=1, sheetOffset=113, tilemap=1432, z=0},
		{layer=2, sheetOffset=114, tilemap=1433, z=1},
		{layer=1, sheetOffset=114, tilemap=1434, z=1}
	},
	{
		{layer=2, sheetOffset=331, tilemap=1435, z=0},
		{layer=1, sheetOffset=329, tilemap=1436, z=0},
		{layer=2, sheetOffset=332, tilemap=1437, z=1},
		{layer=1, sheetOffset=330, tilemap=1438, z=1}
	},
	{
		{layer=2, sheetOffset=209, tilemap=1439, z=0},
		{layer=1, sheetOffset=207, tilemap=1440, z=0},
		{layer=2, sheetOffset=210, tilemap=1441, z=1},
		{layer=1, sheetOffset=208, tilemap=1442, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1443, z=0},
		{layer=1, sheetOffset=21, tilemap=1444, z=0},
		{layer=2, sheetOffset=24, tilemap=1445, z=1},
		{layer=1, sheetOffset=22, tilemap=1446, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=1447, z=0},
		{layer=1, sheetOffset=21, tilemap=1448, z=0},
		{layer=2, sheetOffset=24, tilemap=1449, z=1},
		{layer=1, sheetOffset=22, tilemap=1450, z=1}
	},
	{
		{layer=2, sheetOffset=331, tilemap=1451, z=0},
		{layer=2, sheetOffset=332, tilemap=1452, z=1}
	},
	{
		{layer=2, sheetOffset=105, tilemap=1453, z=0},
		{layer=1, sheetOffset=105, tilemap=1454, z=0},
		{layer=2, sheetOffset=106, tilemap=1455, z=1},
		{layer=1, sheetOffset=106, tilemap=1456, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=1457, z=0},
		{layer=1, sheetOffset=47, tilemap=1458, z=0},
		{layer=2, sheetOffset=334, tilemap=1459, z=1},
		{layer=1, sheetOffset=48, tilemap=1460, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=1461, z=0},
		{layer=1, sheetOffset=47, tilemap=1462, z=0},
		{layer=2, sheetOffset=334, tilemap=1463, z=1},
		{layer=1, sheetOffset=48, tilemap=1464, z=1}
	},
	{
		{layer=2, sheetOffset=335, tilemap=1465, z=0},
		{layer=1, sheetOffset=43, tilemap=1466, z=0},
		{layer=2, sheetOffset=336, tilemap=1467, z=1},
		{layer=1, sheetOffset=44, tilemap=1468, z=1}
	},
	{
		{layer=2, sheetOffset=335, tilemap=1469, z=0},
		{layer=1, sheetOffset=43, tilemap=1470, z=0},
		{layer=2, sheetOffset=336, tilemap=1471, z=1},
		{layer=1, sheetOffset=44, tilemap=1472, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=1473, z=0},
		{layer=1, sheetOffset=47, tilemap=1474, z=0},
		{layer=2, sheetOffset=334, tilemap=1475, z=1},
		{layer=1, sheetOffset=48, tilemap=1476, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=1477, z=0},
		{layer=1, sheetOffset=47, tilemap=1478, z=0},
		{layer=2, sheetOffset=334, tilemap=1479, z=1},
		{layer=1, sheetOffset=48, tilemap=1480, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=1481, z=0},
		{layer=1, sheetOffset=47, tilemap=1482, z=0},
		{layer=2, sheetOffset=334, tilemap=1483, z=1},
		{layer=1, sheetOffset=48, tilemap=1484, z=1}
	},
	{
		{layer=2, sheetOffset=339, tilemap=1485, z=0},
		{layer=1, sheetOffset=337, tilemap=1486, z=0},
		{layer=2, sheetOffset=340, tilemap=1487, z=1},
		{layer=1, sheetOffset=338, tilemap=1488, z=1}
	},
	{
		{layer=2, sheetOffset=341, tilemap=1489, z=0},
		{layer=1, sheetOffset=341, tilemap=1490, z=0},
		{layer=2, sheetOffset=342, tilemap=1491, z=1},
		{layer=1, sheetOffset=342, tilemap=1492, z=1}
	},
	{
		{layer=2, sheetOffset=345, tilemap=1493, z=0},
		{layer=1, sheetOffset=343, tilemap=1494, z=0},
		{layer=2, sheetOffset=346, tilemap=1495, z=1},
		{layer=1, sheetOffset=344, tilemap=1496, z=1}
	},
	{
		{layer=2, sheetOffset=349, tilemap=1497, z=0},
		{layer=1, sheetOffset=347, tilemap=1498, z=0},
		{layer=2, sheetOffset=350, tilemap=1499, z=1},
		{layer=1, sheetOffset=348, tilemap=1500, z=1}
	},
	{
		{layer=1, sheetOffset=329, tilemap=1501, z=0},
		{layer=1, sheetOffset=330, tilemap=1502, z=1}
	},
	{
		{layer=2, sheetOffset=331, tilemap=1503, z=0},
		{layer=1, sheetOffset=329, tilemap=1504, z=0},
		{layer=2, sheetOffset=332, tilemap=1505, z=1},
		{layer=1, sheetOffset=330, tilemap=1506, z=1}
	},
	{
		{layer=2, sheetOffset=353, tilemap=1507, z=0},
		{layer=1, sheetOffset=351, tilemap=1508, z=0},
		{layer=2, sheetOffset=354, tilemap=1509, z=1},
		{layer=1, sheetOffset=352, tilemap=1510, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=1511, z=0},
		{layer=1, sheetOffset=173, tilemap=1512, z=0},
		{layer=2, sheetOffset=176, tilemap=1513, z=1},
		{layer=1, sheetOffset=174, tilemap=1514, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=1515, z=0},
		{layer=1, sheetOffset=89, tilemap=1516, z=0},
		{layer=2, sheetOffset=92, tilemap=1517, z=1},
		{layer=1, sheetOffset=90, tilemap=1518, z=1}
	},
	{
		{layer=2, sheetOffset=355, tilemap=1519, z=0},
		{layer=1, sheetOffset=355, tilemap=1520, z=0},
		{layer=2, sheetOffset=356, tilemap=1521, z=1},
		{layer=1, sheetOffset=356, tilemap=1522, z=1}
	},
	{
		{layer=2, sheetOffset=357, tilemap=1523, z=0},
		{layer=1, sheetOffset=357, tilemap=1524, z=0},
		{layer=2, sheetOffset=358, tilemap=1525, z=1},
		{layer=1, sheetOffset=358, tilemap=1526, z=1}
	},
	{
		{layer=2, sheetOffset=355, tilemap=1527, z=0},
		{layer=1, sheetOffset=355, tilemap=1528, z=0},
		{layer=2, sheetOffset=356, tilemap=1529, z=1},
		{layer=1, sheetOffset=356, tilemap=1530, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=1531, z=0},
		{layer=1, sheetOffset=47, tilemap=1532, z=0},
		{layer=2, sheetOffset=334, tilemap=1533, z=1},
		{layer=1, sheetOffset=48, tilemap=1534, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=1535, z=0},
		{layer=1, sheetOffset=47, tilemap=1536, z=0},
		{layer=2, sheetOffset=334, tilemap=1537, z=1},
		{layer=1, sheetOffset=48, tilemap=1538, z=1}
	},
	{
		{layer=2, sheetOffset=355, tilemap=1539, z=0},
		{layer=1, sheetOffset=355, tilemap=1540, z=0},
		{layer=2, sheetOffset=356, tilemap=1541, z=1},
		{layer=1, sheetOffset=356, tilemap=1542, z=1}
	},
	{
		{layer=2, sheetOffset=359, tilemap=1543, z=0},
		{layer=1, sheetOffset=275, tilemap=1544, z=0},
		{layer=2, sheetOffset=360, tilemap=1545, z=1},
		{layer=1, sheetOffset=276, tilemap=1546, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=1547, z=0},
		{layer=1, sheetOffset=43, tilemap=1548, z=0},
		{layer=2, sheetOffset=46, tilemap=1549, z=1},
		{layer=1, sheetOffset=44, tilemap=1550, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=1551, z=0},
		{layer=1, sheetOffset=73, tilemap=1552, z=0},
		{layer=2, sheetOffset=76, tilemap=1553, z=1},
		{layer=1, sheetOffset=74, tilemap=1554, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=1555, z=0},
		{layer=1, sheetOffset=133, tilemap=1556, z=0},
		{layer=2, sheetOffset=136, tilemap=1557, z=1},
		{layer=1, sheetOffset=134, tilemap=1558, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=1559, z=0},
		{layer=1, sheetOffset=73, tilemap=1560, z=0},
		{layer=2, sheetOffset=76, tilemap=1561, z=1},
		{layer=1, sheetOffset=74, tilemap=1562, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=1563, z=0},
		{layer=1, sheetOffset=251, tilemap=1564, z=0},
		{layer=2, sheetOffset=254, tilemap=1565, z=1},
		{layer=1, sheetOffset=252, tilemap=1566, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=1567, z=0},
		{layer=1, sheetOffset=251, tilemap=1568, z=0},
		{layer=2, sheetOffset=254, tilemap=1569, z=1},
		{layer=1, sheetOffset=252, tilemap=1570, z=1}
	},
	{
		{layer=2, sheetOffset=363, tilemap=1571, z=0},
		{layer=1, sheetOffset=361, tilemap=1572, z=0},
		{layer=2, sheetOffset=364, tilemap=1573, z=1},
		{layer=1, sheetOffset=362, tilemap=1574, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=1575, z=0},
		{layer=1, sheetOffset=231, tilemap=1576, z=0},
		{layer=2, sheetOffset=234, tilemap=1577, z=1},
		{layer=1, sheetOffset=232, tilemap=1578, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=1579, z=0},
		{layer=1, sheetOffset=65, tilemap=1580, z=0},
		{layer=2, sheetOffset=68, tilemap=1581, z=1},
		{layer=1, sheetOffset=66, tilemap=1582, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=1583, z=0},
		{layer=1, sheetOffset=97, tilemap=1584, z=0},
		{layer=2, sheetOffset=100, tilemap=1585, z=1},
		{layer=1, sheetOffset=98, tilemap=1586, z=1}
	}
}