#!/bin/bash
# Clang ile kolay derleme scripti

if [ -z "$1" ]; then
    echo "Kullanim: ./compile_clang.sh dosya.cpp"
    exit 1
fi

INPUT_FILE="$1"
OUTPUT_FILE="${INPUT_FILE%.cpp}"

echo "Clang ile derleniyor: $INPUT_FILE"
clang++ --target=x86_64-w64-mingw32 \
    --sysroot=/c/msys64/mingw64 \
    -I/c/msys64/mingw64/include/c++/14.2.0 \
    -I/c/msys64/mingw64/include/c++/14.2.0/x86_64-w64-mingw32 \
    "$INPUT_FILE" -o "$OUTPUT_FILE"

if [ $? -eq 0 ]; then
    echo "✓ Derleme basarili: $OUTPUT_FILE"
else
    echo "✗ Derleme hatasi!"
    exit 1
fi
