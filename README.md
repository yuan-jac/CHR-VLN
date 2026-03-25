# 3dgs 项目

此仓库包含 3D 相关的工具与数据集，脚本位于 `scripts/`，模型位于 `models/`。

## 使用 vllm 启动 Qwen3.5-27B

参见 `scripts/README_START_VLLM.md` 获取详细说明。快速示例：

```bash
conda activate yuan
export VLLM_USE_MODELSCOPE=true
export CUDA_VISIBLE_DEVICES=0,1,2,3
vllm serve Qwen/Qwen3.5-27B --port 8000 --tensor-parallel-size 4 \
  --max-model-len 262144 --reasoning-parser qwen3 --language-model-only
```

也可使用项目内脚本：

```bash
./scripts/start_vllm_qwen.sh --gpus 0,1,2,3 --port 8000 --background
```

脚本会将后台日志写到项目根目录下的 `vllm_qwen.log`。
