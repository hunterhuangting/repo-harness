# 协作说明

## 任务开始前

1. 先阅读根目录 `README.md`、本文件和与改动有关的 `docs/` 文档。
2. 查找更近目录中的 `AGENTS.md`；只有该子域存在不同且必要的规则时才新增它。
3. 先确认项目实际可用的构建、检查和测试命令；不要凭空假设工具链。

## 安全与边界

- 不读取、输出或提交密钥、令牌、真实 `.env`、生产数据或其他敏感信息。
- 不进行未明确授权的推送、发布、删除或大规模迁移。
- 保留用户已有改动；发现不相关的工作区变更时不覆盖它。
- 没有可用凭据或环境时，明确记录未运行的集成检查及原因，不伪造成功结果。

## 变更规则

- 用最小、可回退的改动满足需求；不要为尚无真实需求的目录、文档或自动化预留空壳。
- 修改行为、公共接口、架构约定、跨模块共享配置、流程工具或验证策略时，在同一次变更中新增或更新 `.agents/notes/` 中的决策记录。
- 修改本仓 Playbook、基础 Skill 或目标仓起始文件时，保持 [PLAYBOOK.md](PLAYBOOK.md)、[文档格式](docs/document-format.md) 和 [启动提示词](prompts/bootstrap.md) 一致。
- 只做机械或局部编辑，且不改变行为、约定、结构、流程或决策理由时，可不写 Note；请在交付说明中说明豁免依据。
- 文档事实的唯一来源是 `docs/`；`AGENTS.md` 只保留入口和每次任务都必须知道的规则。

## 交付前

1. 运行与改动最相关的真实验证命令。
2. 运行 `bash scripts/verify-playbook.sh`（若改动了 Playbook、Skill 或模板）。
3. 运行 `npm run verify:guides`（若改动了保留的双语阅读指南）。
4. 报告：改了什么、对应文档或 Note、实际运行的命令和结果、未运行项及原因。

## 文档入口

- Playbook：[PLAYBOOK.md](PLAYBOOK.md)
- 启动提示词：[prompts/bootstrap.md](prompts/bootstrap.md)
- 文档格式：[docs/document-format.md](docs/document-format.md)
- 决策记录约定：[.agents/notes/README.md](.agents/notes/README.md)
- 基础 Skills：[.agents/skills/](.agents/skills/)
