# sheets 0-7:

char sprites are 24x16
so there are 16 x 10 char sprites per sprite sheet
so there are 160 frames in a sprite sheet
there are 4 chars per sprite sheet
so there are 40 frames per char x 4 chars per sprite sheet

# sheet 8 is the tilemap sheet

# meshes:
0 = cube
1 = slope from x-=z- to x+=z+, with 16x16 texcoords
2 = quad with 16x16 texcoords
3 = quad with 8x8 texcoords
4 = cube with top = 16x16 texcoords, sides = v+16, bottom = v+32
5 = slope from x-=z- to x+=z+, with 16x16 texcoords, sides = v+16, bottom = v+32
6 = cube like #4 but half high
7 = slope like #5 but half high (z from -1/2 to 0)
8 = solid half on bottom, slope on top.
