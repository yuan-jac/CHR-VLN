# 启动 Qwen3.5-27B 的 vllm 服务（说明）

此说明用于在本项目中使用 `vllm` 启动 Qwen3.5-27B 模型的示例命令与脚本说明。

先决条件
- 已安装 Miniconda/Anaconda，且存在 `yuan` 环境。
- 模型目录位于 `models/Qwen3.5-27B`，包含 safetensors 和 config 等文件。
- 机器上有可用 GPU（示例中使用 4 张卡：0,1,2,3）。
- 在 `yuan` 环境中已安装 `vllm`（脚本假设可通过 `vllm` 命令调用）。

快速启动（命令行）

在 shell 中运行：

```bash
conda activate yuan
export VLLM_USE_MODELSCOPE=true
export CUDA_VISIBLE_DEVICES=0,1,2,3   # 根据实际 GPU 列表调整
vllm serve Qwen/Qwen3.5-27B --port 8000 --tensor-parallel-size 4 \
  --max-model-len 262144 --reasoning-parser qwen3 --language-model-only
```

使用脚本（推荐）
- 脚本位置：`scripts/start_vllm_qwen.sh`。
- 可选参数：`--gpus`（默认 `0,1,2,3`），`--port`（默认 `8000`），`--background`（后台运行）。

示例（后台运行）：

```bash
./scripts/start_vllm_qwen.sh --gpus 0,1,2,3 --port 8000 --background
```

日志
- 后台运行时日志写入项目根目录下的 `vllm_qwen.log`。

注意事项
- `--tensor-parallel-size` 建议与使用的 GPU 数量相匹配。
- 若要使用更多卡（例如 6 卡），请将 `--gpus` 和 `--tensor-parallel-size` 同时调整为相应值。
- 若 vllm 报错或无法分配显存，可尝试减小 `tensor-parallel-size` 或使用更少的卡。

常见操作
- 查看进程：`ps aux | grep vllm`
- 查看实时日志：`tail -f vllm_qwen.log`

如果需要，我可以将此片段合并到项目根 `README.md`，或为你创建一个 git commit。 
