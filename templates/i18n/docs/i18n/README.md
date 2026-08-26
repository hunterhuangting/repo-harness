# 中英文文档同步

仅在项目确认有持续中英文读者、维护者和评审责任后启用。纳入范围的每份文档是同级三件套：英文 `foo.md`、中文 `foo.zh.md` 和同步状态记录 `foo.i18n.yaml`。两种语言同等权威；任一语言可先写，另一侧必须在同次变更补齐。

`foo.i18n.yaml` 是同步状态的权威来源，格式为：

```yaml
foo.md: <git-blob-hash>
foo.zh.md: <git-blob-hash>
```

使用 `scripts/verify-i18n-pair.sh --write <foo>` 在人工确认双方含义一致后写入记录；使用 `--check <foo>` 或 `--all` 验证。哈希来自 Git blob，而非提交，因此同一工作区的未提交内容也可以被确认。

每个配对文件在 H1 后提供语言切换链接：英文使用 `English | [中文](foo.zh.md)`，中文使用 `[English](foo.md) | 中文`。排除项必须不拥有 `.zh.md` 或 `.i18n.yaml`，并在本文件列出原因。

日常更新直接同步配对文档、术语表和记录；显式翻译 Skill 只用于全量翻译或大范围重译。
