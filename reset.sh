#!/bin/sh
git checkout -- code.lua
cp meshes-with-comments/*.obj .
./regen-block-planes.rua
