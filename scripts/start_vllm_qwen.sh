#!/usr/bin/env bash
set -euo pipefail

# 启动脚本: 在 conda 环境 yuan 中使用 4 张卡启动 vllm 服务
# 用法: ./scripts/start_vllm_qwen.sh [--gpus 0,1,2,3] [--port 8000] [--background]

GPUS="3，4"
PORT=8000
BACKGROUND=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --gpus) GPUS="$2"; shift 2;;
    --port) PORT="$2"; shift 2;;
    --background) BACKGROUND=1; shift;;
    *) echo "Unknown arg: $1"; exit 1;;
  esac
done

source /home/chongzheng_p23/miniconda3/etc/profile.d/conda.sh
conda activate yuan

export VLLM_USE_MODELSCOPE=true
export CUDA_VISIBLE_DEVICES=$GPUS
export OMP_NUM_THREADS=1

echo "Starting vllm serve with GPUs=$GPUS on port $PORT (tensor-parallel-size=4)"

CMD=(vllm serve Qwen/Qwen3.5-27B --port "$PORT" --tensor-parallel-size 4 \
  --max-model-len 262144 --reasoning-parser qwen3 --language-model-only)

if [[ $BACKGROUND -eq 1 ]]; then
  nohup "${CMD[@]}" > vllm_qwen.log 2>&1 &
  echo "Started in background; logs: vllm_qwen.log"
else
  exec "${CMD[@]}"
fi
