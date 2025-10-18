#!/bin/sh
git checkout -- code.lua persist.bin
cp meshes-with-comments/*.obj .
./regen-voxelplanes.rua
