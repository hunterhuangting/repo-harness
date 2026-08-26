# Agent Notes：重要决策记录

这里保存已经发生、维护者未来可能需要重访的决定；它们是历史证据，不替代当前规则或架构事实。

## 何时创建

当一次变更改变行为、架构、跨文件或跨包共享约定、开发流程/工具、测试策略、配置格式或数据格式时，创建或更新一份 Note。纯机械调整、局部编辑且不改变这些事项时可以豁免。

## 生命周期与分类

按 `proposed/`、`implemented/`、`rejected/`、`archived/` 区分阶段，再以 `architecture`、`feature`、`bug-fix`、`simplification`、`process`、`testing` 分类。只在产生真实内容时创建目录。

文件名采用 `YYYY-MM-DD-简短主题.md`。已归档的 Note 不应被改写来伪造历史；当前规则变化请更新权威文档并新建 Note。

## 必填内容

每份 Note 至少说明：背景与问题、决定及影响范围、考虑过的替代方案、验证结果/后续工作、关联代码或文档。

参见：[示例：建立协作样板](implemented/process/2026-08-26-ai-collaboration-template.md)。
