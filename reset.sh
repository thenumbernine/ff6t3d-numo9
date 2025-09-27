#!/bin/sh
git checkout -- code.lua
cp meshes-with-comments/*.obj .
./regen-voxelplanes.rua
