# DSH 需求定义技能

在普通 DSH 会话中使用这些技能，把讨论逐级细化成规格、工单、模块变更、上下游协议和验收文件，供其他线程接手开发。

## 安装与使用

1. 在 DSH 的 **插件 → 添加插件** 中填入 GitHub Release 地址。

   ```text
   https://github.com/Ghost233/DSH-Requirements-Mode/releases/latest/download/dsh-requirements-mode.tgz
   ```

2. 在普通会话中调用 [`/requirements-definition`](skills/requirements-definition/SKILL.md)，提供场景或已有的讨论、规格与工单。已有产物可直接作为下一层的输入。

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

`/requirements-definition` 是本流程的统一入口，会根据已有材料衔接后续定义技能。

沿用项目现有文档目录。没有约定时，按 `to-tickets` 的本地约定使用 `.scratch/<feature>/`。在同一 feature 目录保存讨论结论、规格与工单的文件或引用，补上 `modules/README.md`、各模块定义和 `acceptance.md`。开发线程从模块索引找到工单、上下游契约和测试方案。

例如，用户信息可以按职责拆成用户基础信息、用户验证、二次认证和用户扩展信息。各模块的字段和交互由项目需求与现有契约确定。

## 在 Antigravity 中使用

仓库根目录的 `plugin.json` 使其可作为 Antigravity 插件安装，4 个技能与 DSH 版相同：

```sh
./scripts/install-antigravity.sh
```

安装后在会话中调用 `requirements-definition`。脚本只打包 `plugin.json`、图标、许可、README 和技能，不会把 `.git`、`.agents`、`.ghswitch` 或 DSH 配置文件带入插件目录；加 `--check-only` 只校验不安装。`grill-with-docs`、`to-spec`、`to-tickets` 来自 `mattpocock-skills-zh` 插件，需一并安装。

## 发布

维护者在仓库工作区调用 `/deploy-release`。该技能位于 `.agents/skills/deploy-release/`，覆盖版本递增、打包、GitHub Release 和安装验收。

## 兼容性

技能由 DSH 文件系统技能提供器在当前 profile 注册，适用于普通会话。安装本版本后，之前选择过「需求定义」预设的历史会话可能无法在重新启动后继续；若需要恢复，可暂时安装旧版 `v0.1.1` 以访问该会话。

上游许可见 [LICENSE.upstream](LICENSE.upstream)。
