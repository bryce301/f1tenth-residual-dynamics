#!/bin/bash
# hold-005 variant: classical fit, then the 32x32 and 64x64 residuals in parallel on the GPU, then evaluate/export/verify.
# Logs: out/train_log.txt (main), out/train_32x32.log, out/train_64x64.log.
set -eo pipefail
cd "$(dirname "$0")"; mkdir -p out
PY=.venv_gpu/bin/python
step() { echo "===== python $* =====" | tee -a out/train_log.txt; $PY -u "$@" 2>&1 | tee -a out/train_log.txt; }
: > out/train_log.txt
date | tee -a out/train_log.txt
TRAIN_DEVICE=cuda step fit_classical.py
TRAIN_DEVICE=cuda $PY -u train_residual.py > out/train_32x32.log 2>&1 & a=$!
TRAIN_DEVICE=cuda $PY -u train_residual.py --hidden 64 64 > out/train_64x64.log 2>&1 & b=$!
wait $a; wait $b
cat out/train_32x32.log out/train_64x64.log >> out/train_log.txt
step evaluate.py
step export_model.py
step verify.py || true
date | tee -a out/train_log.txt
