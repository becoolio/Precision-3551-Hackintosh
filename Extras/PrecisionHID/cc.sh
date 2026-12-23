#!/bin/bash
set -e
mkdir -p obj
for f in "$@";do
clang++ -arch x86_64 -std=gnu++14 -mkernel -fapple-kext -fno-exceptions -fno-rtti -fno-common -fno-builtin -fstack-protector-strong -mno-red-zone -mno-sse -mno-sse2 -mno-mmx -nostdinc -nostdinc++ -isystem src/MacKernelSDK-master/Headers -isystem "$(clang -print-resource-dir)/include" -DKERNEL -DKERNEL_PRIVATE -DDRIVER_PRIVATE -D__APPLE_API_PRIVATE -D__KERNEL__ -D__APPLE_API_UNSTABLE -mmacosx-version-min=10.11 -Os -Wno-deprecated-declarations -Ihid/VoodooI2CHID -c "$f" -o "obj/$(basename "${f%.cpp}").o"
done
