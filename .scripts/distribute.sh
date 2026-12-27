#!/bin/bash
TARGET_DIRS=("/data/EdgeTX/Radios/Horus X10S/SDCARD/SCRIPTS/TOOLS/" \
"/data/EdgeTX/Radios/Radiomaster Zorro 4in1/SDCARD/SCRIPTS/TOOLS/" \
"/data/EdgeTX/Radios/Radiomaster Zorro ELRS/SDCARD/SCRIPTS/TOOLS/" \
"/data/EdgeTX/Radios/Radiomaster TX16S MK3/SDCARD/SCRIPTS/TOOLS/")


for TARGET in "${TARGET_DIRS[@]}"; do
    cp -v LogManager.lua "$TARGET"
    cp -v -R LogManager "$TARGET"
done