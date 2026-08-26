# 方案仓架构

本仓是一个静态、工具无关的改造 Playbook。它不连接目标内源代码仓，不保存任何客户或生产数据，也不依赖 GitHub API。

## 组件

| 组件 | 职责 |
| --- | --- |
| `PLAYBOOK.md` | Agent 的改造模式、安全边界、目标产物和交付规则。 |
| `prompts/bootstrap.md` | 同事交给公司内源 Code Agent 的统一入口。 |
| `.agents/skills/` | 四项必须复制到目标仓的双语基础流程。 |
| `templates/target-root/` | 目标仓应合并的最小文档、Note 与校验脚本。 |
| `scripts/verify-playbook.sh` | 对本方案仓基础结构的零依赖检查。 |

## 数据流与边界

同事将方案仓链接或内网镜像交给公司 Code Agent。Agent 在目标仓做本地只读发现，输出评审包；仅在所选模式授权时写入目标仓。方案仓不接收目标仓内容，也不会自动读取被忽略 Harness。
