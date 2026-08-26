# 协作说明

## 任务开始前

1. 阅读根目录 README、本文件和与任务相关的 `docs/`。
2. 查找更近目录的 `AGENTS.md`；只有确有不同局部规则时才新增。
3. 确认项目真实存在的构建、检查和测试命令；不得猜测工具链。

## 安全与边界

- 不读取、输出或提交密钥、令牌、真实环境配置、生产数据或被忽略 Harness 的内容。
- 不进行未授权的提交、推送、发布、删除或大规模迁移。
- 不改业务代码、依赖、部署配置或 CI，除非任务明确扩大范围。
- 保留已有改动；发现不相关工作区变更时不覆盖。

## 变更与交付

- 先做最小、可回退的改动；每个事实只保留一个权威来源。
- 非平凡变更必须创建或更新 `.agents/notes/` 中的 Note。
- 交付时报告改动、关联 Note、实际运行命令和结果、未运行项及残余风险。

## 入口

- 架构事实：[docs/architecture.md](docs/architecture.md)
- 开发与验证：[docs/development.md](docs/development.md)
- 文档格式：[docs/document-format.md](docs/document-format.md)
- 决策记录：[.agents/notes/README.md](.agents/notes/README.md)
- 基础 Skills：[.agents/skills/](.agents/skills/)
