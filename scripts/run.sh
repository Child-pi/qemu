#!/bin/bash
set -e

# Run the compiled RISC-V binary using qemu-riscv32 and save the output to result.log
qemu-riscv32 /app/tflite-micro/gen/riscv32_generic_x86_64_default_gcc/bin/hello_world_test > $(dirname $0)/../record/result.log 2>&1

echo "Run complete. Results saved to ./record/result.log"
