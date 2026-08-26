# 内源开源项目 AI 协作改造 Playbook

这是一个公开、工具无关的改造方案仓。将本仓链接和[启动提示词](prompts/bootstrap.md)交给公司内源 Code Agent，它会先诊断已有开源项目，再按你选择的安全模式建立可长期维护的 AI 协作 Harness。

它不读取或上传内源代码，不绑定 Codex、Claude Code、Cursor 或特定语言工具链。公开仓可手动镜像到公司内网使用。

## 给同事的使用方式

1. 在目标内源项目中启动公司 Code Agent。
2. 复制 [prompts/bootstrap.md](prompts/bootstrap.md) 的提示词，并将其中的方案仓链接替换为内网镜像或本仓 URL。
3. 选择模式：诊断、工作区改造或分支 PR。
4. 审阅 Agent 输出的诊断、最小设计、文件清单、验证证据和残余风险。

工作区或分支 PR 模式完成后，目标仓必须具备 `AGENTS.md`、真实项目文档、决策记录、结构校验脚本以及四项基础 Skills。

当目标项目确认有持续的中英文读者、维护者和评审责任时，Agent 还必须启用 [中英文文档同步](docs/document-format.md#中英文文档同步)：同级文档三件套、术语表、同步校验和显式翻译 Skill。

## 权威入口

- [中文 Playbook](PLAYBOOK.md)
- [English Playbook](PLAYBOOK.en.md)
- [文档与双语格式规范](docs/document-format.md)
- [目标仓起始文件](templates/target-root/)
- [基础 Skills](.agents/skills/)

## 四项基础 Skills

| Skill | 用途 |
| --- | --- |
| `documentation-standards` | 维护权威文档、链接、术语与双语边界。 |
| `pre-change-check` | 在写入前进行只读发现并给出最小设计。 |
| `code-review` | 以评审者视角检查范围、风险、证据和遗留事项。 |
| `decision-archival` | 创建、更新和归档非平凡变更的决策记录。 |

启用中英文文档同步后，额外复制 `translate-docs` Skill。它只用于全量翻译或大范围重译；日常文档改动直接在同一变更更新配对语言、术语表和同步记录。

每项 Skill 均有英文 `SKILL.md` 与中文 `SKILL.zh-CN.md`。命令、路径、标识符、API/事件名、配置键、协议值、版本号和代码块不得翻译。

## 验证

```sh
bash scripts/verify-playbook.sh
```

该命令只检查方案仓的结构与基础 Skill 格式。目标仓改造完成后，应运行复制进去的 `scripts/verify-ai-harness.sh`，再运行项目真实存在的构建、检查和测试命令。
