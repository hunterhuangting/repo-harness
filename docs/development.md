# 开发与质量检查

本方案仓的核心 Playbook、模板和 Skills 不需要特定语言运行时。

| 目的 | 命令 | 说明 |
| --- | --- | --- |
| 校验方案仓 | `bash scripts/verify-playbook.sh` | 检查入口、模板与四项双语基础 Skills。 |
| 校验保留的阅读指南 | `npm run verify:guides` | 仅在修改 `docs/guide/` 时需要 Node.js。 |
| 生成阅读版 PDF | `npm run build:guides` | 仅在修改 `docs/guide/` 时需要 Node.js 与 Chromium。 |

目标项目的构建、格式化、测试和部署命令必须由 Agent 从目标项目真实配置中发现，并写入目标项目自己的 `docs/development.md`。无法运行的检查必须记录命令、原因和残余风险。
