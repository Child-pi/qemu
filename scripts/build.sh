#!/bin/bash
set -e

# Clone tflite-micro if not exists
if [ ! -d "/app/tflite-micro" ]; then
    git clone https://github.com/Child-pi/tflite-micro.git /app/tflite-micro
fi

cd /app/tflite-micro

# Fix the compilation error for RISC-V toolchain (std::erfc -> erfcf)
sed -i 's/std::erfc(in/erfcf(in/g' tensorflow/lite/kernels/internal/reference/gelu.h

# Build the hello_world example for riscv32_generic
make -f tensorflow/lite/micro/tools/make/Makefile TARGET=riscv32_generic hello_world_test

echo "Build complete."
