# DSH 需求定义

「需求定义」是 DeepSeek Harness 的会话预设。它把讨论逐级细化成规格、工单、模块变更和验收文件，供其他线程接手开发。

## 安装与使用

1. 在 DSH 的 **插件 → 添加插件** 中填入 GitHub Release 地址。

   ```text
   https://github.com/Ghost233/DSH-Requirements-Mode/releases/latest/download/dsh-requirements-mode.tgz
   ```

2. 打开新会话，选择「需求定义」预设。开始时提供场景或已有规格与工单。已有产物可直接作为下一层的输入。

## 从讨论到交接

| 顺序 | 技能 | 写入或引用的产物 |
| --- | --- | --- |
| 1. 讨论 | `/grill-with-docs` | 已确认的术语、决策和待确认项 |
| 2. 规格 | `/to-spec` | 用户行为、范围和验收条件 |
| 3. 工单 | `/to-tickets` | 可独立验收的垂直切片和开工阻塞 |
| 4. 模块定义 | [`/define-module-requirements`](skills/define-module-requirements/SKILL.md) | 工单涉及的模块增删改、直接上下游、字段和协议差异 |
| 5. 验收定义 | [`/define-module-acceptance`](skills/define-module-acceptance/SKILL.md) | 模块自测、真实相邻对接和受影响依赖的复测方案 |
| 6. 交接检查 | [`/review-requirements-handoff`](skills/review-requirements-handoff/SKILL.md) | 定义文件链接、工单前置和阻塞决定 |

前三项来自 Matt 技能包，由用户显式调用。已有讨论、规格或工单时，可直接进入尚未完成的阶段。插件随包提供后三项，普通会话也可按名称调用。

沿用项目现有文档目录。没有约定时，按 `to-tickets` 的本地约定使用 `.scratch/<feature>/`。在同一 feature 目录保存讨论结论、规格与工单的文件或引用，补上 `modules/README.md`、各模块定义和 `acceptance.md`。开发线程从模块索引找到工单、上下游契约和测试方案。

例如，用户信息可以按职责拆成用户基础信息、用户验证、二次认证和用户扩展信息。各模块的字段和交互由项目需求与现有契约确定。

## 发布

维护者在仓库工作区调用 `/deploy-release`。该技能位于 `.agents/skills/deploy-release/`，覆盖版本递增、打包、GitHub Release 和安装验收。

## 兼容性

预设基于 DSH `0.2.3-alpha.4` 的内置 PTC 预设，沿用其插件配置。技能由 DSH 文件系统技能提供器在当前 profile 注册。升级 DSH 时应对照新版 PTC 预设检查并同步适用的配置变化。上游许可见 [LICENSE.upstream](LICENSE.upstream)。
