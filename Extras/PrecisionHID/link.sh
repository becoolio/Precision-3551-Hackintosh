#!/bin/bash
set -e
clang -arch x86_64 -mkernel -fno-common -nostdinc -isystem src/MacKernelSDK-master/Headers -isystem "$(clang -print-resource-dir)/include" -DKERNEL -mmacosx-version-min=10.11 -c kmod.c -o obj/kmod.o
xcrun ld-classic -arch x86_64 -kext -platform_version macos 10.11 15.5 -undefined dynamic_lookup -o newhid obj/*.o src/MacKernelSDK-master/Library/x86_64/libkmod.a
