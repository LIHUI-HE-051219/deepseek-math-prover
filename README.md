# DeepSeek Math Prover

> 让 DeepSeek V4 Pro 像**研究型数学家**一样思考，而不只是"更用力地推理"。
> A [DeepSeek Harness](https://github.com/deepseek-ai) agent preset + skill for **hard and open mathematics**.

这不是又一套"提示词模板"（对推理模型而言，堆提示词是噪音）。它是一套**研究协议**：先观测后证明、结构化研究笔记做持久记忆、机器核验承重步、卡住时拆分/联想/换视角，并对"已证 / 机器验证 / 猜想"做硬分离。

## 它解决什么

- **困难与未解的数学问题**（竞赛级、研究级、开放问题），不是"有标准答案的刷题"。
- 开放问题没有裁判告诉你"对"——所以本模式不靠"投票猜答案"，而靠**可信的进展**：锐化的猜想、已验证的特例、明确的障碍。

## 目录结构

```
skills/math-proof-protocol/          # 技能（协议 + 按需参考）
  SKILL.md                            # 核心协议
  reference/
    lenses.md                         # 跨领域透镜目录（视角/对偶）
    heuristics.md                     # 顶级数学家的认知习惯（10 条）

agent-presets/math-pro/               # Agent 预设（完整模式）
  preset.yml                           # 显示名/描述
  agent.cordis.yml                     # 组合：persona + 工具 + 验证
```

## 安装

把文件复制到 DeepSeek Harness 的用户根目录（`$DSH_HOME`，默认 `~/.dsh`）：

**自动（推荐）**

```powershell
# Windows PowerShell
.\install.ps1
```

```bash
# macOS / Linux
bash install.sh
```

**手动**

```bash
# 技能
cp -R skills/math-proof-protocol   "$DSH_HOME/skills/"
# 预设
cp -R agent-presets/math-pro       "$DSH_HOME/.agent-presets/"
```

安装后在 Harness 里新建会话，选择预设 **数学深空模式（math-pro）**；模型可随时用 `skill` 加载 `math-proof-protocol`。

## 前置依赖（可选项，按需安装）

| 依赖 | 用途 | 必需 |
|---|---|---|
| Python 3 + `sympy mpmath scipy networkx` | 符号/数值/图论 | 强烈建议 |
| `z3-solver`（`pip install z3-solver`） | SAT/SMT：组合、丢番图、约束搜索 | 强烈建议 |
| Lean 4（elan，`lean`/`lake` 在 PATH） | 最终证明的承重步内核核验 | 可选 |
| `DEEPSEEK_API_KEY`（Harness 凭据） | 模型调用 | 必需 |

## 设计理念（为什么这么做）

1. **不打扰原生推理**：V4 Pro 是推理模型，内部思考就是最强能力。persona 极短、低噪音，不塞"逐步思考/列策略"这类元指令。
2. **先观测、后证明**：算小情形 → 找规律 → 形成猜想 → 再证明。多数进展来自"注意到规律"，不是凭空硬证。
3. **持久外部记忆**：`research/<slug>/` 下的结构化笔记（子问题树、猜想与检验状态、类比、引理、失败尝试、下一步）。1M 上下文也装不下一个研究项目的全貌。
4. **机器只核承重步**：用 sympy/z3 核验真正容易错的局部恒等式/约束；Lean 只用于最终证明，不把算力耗在类型系统上。
5. **卡住时像数学家那样想**：拆分 → 联想（跨领域）→ 换视角（几何↔代数、组合↔谱、离散↔连续…）→ 换更弱目标。配套 `reference/` 目录按需查阅。
6. **诚实**：宁要诚实的部分结果，不要假的证明。

## 明确不做的事（反模式）

- ❌ best-of-N 多数投票（开放题没有可投的正确答案，同模型采样失败强相关）
- ❌ 子代理扇出当主方法（有损摘要切断长链推理）
- ❌ 一上来就整证明形式化（对开放题是瓶颈）
- ❌ 自我反思代替验证（对自己错误的证明"反思"只会更自信地错）

## License

[MIT](LICENSE)
