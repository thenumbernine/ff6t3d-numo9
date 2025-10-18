#!/bin/sh
git checkout -- code.lua
git checkout -- persist.bin
cp meshes-with-comments/*.obj .
./regen-voxelplanes.rua
