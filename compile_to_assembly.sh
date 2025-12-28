#!/bin/bash
# C++ kodunu hem GCC hem de Clang ile assembly'e çevir

if [ -z "$1" ]; then
    echo "Kullanim: ./compile_to_assembly.sh dosya.cpp"
    exit 1
fi

INPUT_FILE="$1"
BASE_NAME="${INPUT_FILE%.cpp}"

echo "======================================"
echo "Assembly'e çevirme başlıyor..."
echo "======================================"

# GCC ile assembly çıktısı
echo ""
echo "[1] GCC ile assembly çıktısı oluşturuluyor..."
g++ -S -O2 -masm=intel "$INPUT_FILE" -o "${BASE_NAME}_gcc.s"
if [ $? -eq 0 ]; then
    echo "✓ GCC assembly: ${BASE_NAME}_gcc.s"
else
    echo "✗ GCC ile hata oluştu!"
fi

# Clang ile assembly çıktısı
echo ""
echo "[2] Clang ile assembly çıktısı oluşturuluyor..."
clang++ -S -O2 -masm=intel "$INPUT_FILE" -o "${BASE_NAME}_clang.s"
if [ $? -eq 0 ]; then
    echo "✓ Clang assembly: ${BASE_NAME}_clang.s"
else
    echo "✗ Clang ile hata oluştu!"
fi

# GCC ile optimizasyon yok
echo ""
echo "[3] GCC ile assembly (optimizasyon yok)..."
g++ -S -O0 -masm=intel "$INPUT_FILE" -o "${BASE_NAME}_gcc_O0.s"
if [ $? -eq 0 ]; then
    echo "✓ GCC assembly (O0): ${BASE_NAME}_gcc_O0.s"
fi

# Clang ile optimizasyon yok
echo ""
echo "[4] Clang ile assembly (optimizasyon yok)..."
clang++ -S -O0 -masm=intel "$INPUT_FILE" -o "${BASE_NAME}_clang_O0.s"
if [ $? -eq 0 ]; then
    echo "✓ Clang assembly (O0): ${BASE_NAME}_clang_O0.s"
fi

echo ""
echo "======================================"
echo "Tamamlandı! Oluşturulan dosyalar:"
echo "======================================"
ls -lh ${BASE_NAME}*.s 2>/dev/null || echo "Dosyalar bulunamadı"
