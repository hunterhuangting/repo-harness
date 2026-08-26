# 内源开源项目 AI 协作改造 Playbook

本文件是 Agent 执行内源化协作改造时的权威说明。目标是在不改变业务行为的前提下，为既有开源仓建立长期可维护的 AI 协作层。

## 授权与模式

开始前要求开发者选择一种模式：

| 模式 | 允许行为 | 禁止行为 |
| --- | --- | --- |
| 诊断 | 只读发现并输出改造设计 | 写文件、提交、推送 |
| 工作区改造 | 创建或更新协作层文件 | 提交、推送、改业务代码、依赖、CI |
| 分支 PR | 新分支中的协作层改动 | 没有明确授权时提交、推送、创建 PR |

不要把用户选择的模式扩大为其他权限。没有远端、凭据或明确授权时，停止在本地并报告缺口。

## 只读发现

先阅读现有 `AGENTS.md`、README、贡献说明、架构/开发文档、构建配置、测试、CI 与 Git 状态。识别项目目标、模块边界、真实构建测试命令、已有文档职责和长期决策。

检查 `.gitignore` 与现有 `.agents`、`.claude`、`.codex` 等目录时，只报告路径、追踪/忽略状态和风险。不要读取可能含密钥的文件，不解除 ignore，不覆盖或自动纳入版本控制。

输出供开发者评审的诊断包：发现事实、未知项、最小文件清单、每项原因、不会触碰的内容、验证计划和风险。

## 工作区或分支改造

仅在开发者选择工作区或分支 PR 模式后执行。先使用 `templates/target-root/` 的起始文件，并根据真实发现合并到目标仓；不得将模板中的“待填写”当作项目事实。

目标仓必须包含：

1. 短小的根 `AGENTS.md`，链接到事实文档和技能入口。
2. `docs/architecture.md`、`docs/development.md` 与 `docs/document-format.md`，记录真实架构、命令和文档规则。
3. `.agents/notes/` 的决策记录约定。
4. 下列四个目录及其中的英文主文件和中文配对文件：

```text
.agents/skills/documentation-standards/
.agents/skills/pre-change-check/
.agents/skills/code-review/
.agents/skills/decision-archival/
```

5. `scripts/verify-ai-harness.sh`，用于检查协作层完整性。

不要创建无职责的业务目录、语言工具链、CI 工作流或自动化。

## 文档、翻译与决策

默认用中文维护项目事实。开发者确认存在持续中英文读者、维护者和评审责任时，启用中英文文档同步：从 `templates/i18n/` 复制 `docs/i18n/`、`scripts/verify-i18n-pair.sh` 与 `translate-docs` Skill，并将纳入范围的每份文档改为同级三件套：英文 `foo.md`、中文 `foo.zh.md`、同步记录 `foo.i18n.yaml`。

两种语言同等权威；任一语言均可先写，另一种语言在同次变更补齐。`foo.i18n.yaml` 记录两侧最后一次人工确认同步时的 Git blob hash，是同步状态的权威来源。日常改动直接更新配对语言、`docs/i18n/terminology.md` 与 YAML；仅全量翻译或大范围重译时显式调用 `translate-docs` Skill。未启用双语时，不创建上述文件、Skill 或检查。

不可翻译元素必须保持原样：命令、参数、路径、标识符、API/事件名、配置键、协议值、版本号、代码块（包括注释）、文件名和链接目标。链接只翻译文字。具体格式见 [docs/document-format.md](docs/document-format.md)。

非平凡变更是会改变行为、架构、跨模块约定、共享配置、工具流程、测试策略、数据/配置格式或决策理由的变更。它必须在 `.agents/notes/` 中创建或更新 Note：阶段为 `proposed`、`implemented`、`rejected` 或 `archived`；类型为 `architecture`、`feature`、`bug-fix`、`simplification`、`process` 或 `testing`。

## 交付

交付时给开发者一份评审包：已发现的事实、已改文件及原因、未触碰内容、关联 Note、实际运行的验证与结果、未运行项及其原因和残余风险。不得把未运行的检查写成通过。
