# AI 协作方法指南 / AI Collaboration Guide

本目录中的 Markdown 是可供 Agent 检索和审阅的操作指南；同目录 PDF 是由它们生成的排版阅读版。两种语言共享相同的 `guide_version` 和章节数量。

| Language | Markdown | PDF |
| --- | --- | --- |
| 简体中文 | [指南](zh-CN/ai-collaboration-method.md) | [PDF](zh-CN/ai-collaboration-method.pdf) |
| English | [Guide](en/ai-collaboration-method.md) | [PDF](en/ai-collaboration-method.pdf) |

## 维护方式

- 中文是内容变更的首发语言；英文是经审核的同步翻译。
- 修改任意指南后，运行 `npm run build:guides`，提交两种 Markdown、两份 PDF 和 `guide-manifest.json`。PR 校验会拒绝缺少其中任一配对文件的变更。
- 提交前运行 `npm run verify:guides`。该检查验证版本、章节映射、来源摘要和 PDF 文件。
- 当前仓库在版权、引用和商标审查完成前应保持私有。未经审查，不要加入原始 PDF 或未经授权的第三方材料。

## 来源与归属

本指南以公开可用的 AI 协作与代码仓维护实践为基础，并参考了 DeepSeek-Harness 的分类与验证思路。DeepSeek-Harness 是其权利人的产品或项目名称；本仓库与其没有官方关联、认可或背书关系。发布前请核实每项引用的许可与链接。

许可证见根目录 [LICENSE](../../LICENSE)、[LICENSE-DOCUMENTATION.md](../../LICENSE-DOCUMENTATION.md) 与 [NOTICE.md](../../NOTICE.md)。
