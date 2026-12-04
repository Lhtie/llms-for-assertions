# Fun2Spec 在本仓库 Java 数据上的适配（v2）

本实现保留 Fun2Spec 的核心闭环：代码/任务抽取 → 生成 `POST(predicate)` → 解析转换 → 编译 → 测试验证 → 错误反馈修正。论文 PDF 位于 [`../fun2spec.pdf`](../fun2spec.pdf)。原方法面向 C++；这里使用 Java 和仓库现有的 Randoop 工具链，是面向本数据集的适配，不是原论文实现的逐行复刻。

## 任务与提示

每个 `// @@@` 是一个独立 NL 断言任务，其相邻 `// assert` 是 ground truth。`utils/dispatch.py` 生成每个任务的上下文；`.java.0` 辅助输入不参与模型调用。模型输入会删除目标 ground truth，只保留 NL、目标方法和 API 上下文。

v2 明确要求表达**指定 NL**，而不是扩写整个方法的完整规格。提示保留 POST 包装、前后状态、量词和迭代验证的思想，但按实际 checker 能力约束语法：

- 显式使用 `this.size()` 等公开 API；运行器也会为已知的隐式接收对象方法调用补 `this.`。
- 多行表达式在保留字符串/字符字面量的情况下转换为单行，避免现有 checker 的跨行匹配限制。
- 蕴含优先使用 `!condition || consequence`；量词限于有界 `int`，不支持 Object/E 量词。
- 不允许在 `\old` 中使用 `\result`；不把 `\old(this)` 当作可变对象的深拷贝。
- 明显常量真（如 `true`、`1 == 1`）被拒绝并触发修正。这是简单检测，不是完备的恒真判定。

两个通用语法例子由本适配提供，不是论文的 few-shot 示例。没有使用目标 ground truth 来生成、选择或修正候选。

## 验证与选择

`run_java.py` 使用 `codehelper/javahelper.py` 转换公式、`checkers/compilechecker.py` 检查编译、`checkers/fuzzchecker.py` 运行 Randoop。解析错误消息、javac 诊断、测试工具错误和可获取的 `ErrorTest` 测试代码会反馈给模型。每轮修正重新提供原任务和上一轮候选/错误。

默认选择第一个非平凡、通过编译和测试的候选，并在成功时停止。`--max-retries 5` 表示首次生成后最多再修正五次。测试通过只表示在当前生成测试中未发现错误，不等于 NL 正确或与 GT 等价，也不保证测试覆盖充分。

对于 `buggycodes`，NL 可能描述正确意图，而实现故意有 bug。因此提供 `--keep-compile-fallback`：**只有所有修正次数耗尽且没有 test-valid 候选时**，保留首个能编译的非平凡候选。首个候选用于尽量减少后续反馈迎合错误实现的影响；这个策略并不保证选中了语义最佳候选。

- `selection_status: test-valid`：通过当前测试。
- `selection_status: compile-only`：回退选择，测试未通过；不能计入 test-valid。
- `selection_status: no-candidate`：没有可选候选，或任务尚未完成。

这是针对缺陷实现的显式适配选项；不启用时保持严格测试筛选。批量脚本仅对 `buggycodes` 默认启用。统计分别报告这两类，并在 GT 等价性评估中评估实际选中的候选。

## 运行

在已有模型环境中运行（API 模型需要 `requirements.txt` 中的 `openai` 和现有 `keysecrets.py` 或环境变量配置）。命令从仓库根目录执行。

```bash
# 推荐先做少量任务
bash baseline/fun2spec/run.sh naturalness --codelist 1 7 --max-retries 2

# 四组数据；逐个源文件补齐 dispatch 输入，默认支持断点恢复
bash baseline/fun2spec/run.sh all

# 切换模型，或覆盖生成/测试预算
MODEL=gpt4 bash baseline/fun2spec/run.sh naturalness --max-tokens 4096 --time-limit 30
```

旧的 `run_naturalness.sh` 入口继续可用。批量脚本输出到 `results/fun2spec-v2/<数据集>/<模型名>/fun2spec-<温度>/`，默认温度 0.6。可用 `RESULT_ROOT` 和 `TEMP` 环境变量调整。旧的 `results/fun2spec/` 不会被覆盖。

也可以直接调用运行器：

```bash
python3 baseline/fun2spec/run_java.py \
  --codedir javacodes/fun2spec/buggycodes \
  --datasets datasets \
  --resultdir results/fun2spec-v2/buggycodes \
  --modellist gpt-oss-api --temp 0.6 \
  --max-retries 5 --max-tokens 4096 --api-retries 3 \
  --keep-compile-fallback --write --resume
```

临时 API 错误（连接、超时、429、5xx 等）有独立退避重试，不消耗规格修正次数。最终仍失败时保存 `generation_error`；再次 `--resume` 会重试同一轮，不会永久标记 skipped。成功或用完规格修正预算的任务会跳过。`--resume` 拒绝混用旧版检查点；请为 v2 使用新目录。恢复时应保持相同实验参数。

JSON 保存版本、运行参数、每轮原始回答、规范化断言、编译/测试状态和最终选择。`.extract` 保留所有尝试；要评估最终选中候选，请使用下面的报告器，而不是直接把整个 `.extract` 当作一个候选。

## 统计和评估

```bash
# 仅汇总，不调用模型、不运行等价性测试
python3 baseline/fun2spec/report_results.py --summary-only

# 对最终候选运行仓库的 Randoop GT 等价性检查
python3 baseline/fun2spec/report_results.py

# 对照旧版
python3 baseline/fun2spec/report_results.py --result-root results/fun2spec --summary-only
```

报告包括 `tasks`、`selected`、`test_valid`、`compile_only`、`trivial`、`equiv` 和 `acc`。从输入目录补齐分母，尚未生成结果的任务也计入任务总数。`--summary-only` 的 equiv/acc 显示 `-`，不会把未评估误报为准确率零。其他模型可通过 `--model <模型输出目录名>` 和 `--temp` 选择。

GT 等价性检查同样基于生成测试，是经验指标；不要把 test-valid 或 compile-only 数量当作语义准确率。

## 本地回归检查

```bash
python3 -m unittest baseline.fun2spec.test_run_java -v
```

覆盖目标 NL/GT 隔离、多行和字面量处理、API 重试、断点恢复、compile-only 标记与报告分母，以及真实 javac/Randoop 正反例。检查不调用外部模型。

清单可用 `python3 baseline/fun2spec/prepare_dataset.py` 更新。默认保存到 `baseline/fun2spec/dataset_manifest.jsonl`，仅用于索引，不参与生成候选的答案选择。
