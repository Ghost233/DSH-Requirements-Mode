# DSH 需求定义

「需求定义」是 DeepSeek Harness 的会话预设。它帮助你和代理一起确定模块职责、交互协议和自动化验收方式。

## 安装与使用

1. 打开 DSH 的 **插件 → 添加插件**，将以下地址填入「包名或地址」。

   ```text
   https://github.com/Ghost233/DSH-Requirements-Mode/releases/latest/download/dsh-requirements-mode.tgz
   ```

2. 安装完成后，打开新会话，在 Agent 预设中选择「需求定义」。
3. 描述场景和已有约束。预设会引导代理使用 `define-module-requirements` 技能，也可在会话中直接调用。

## 需求规格

- 模块清单记录各模块的职责、输入、输出及直接依赖。
- 字段与协议记录交互双方、字段来源、行为和变更影响。
- 测试计划包含模块自测、相邻模块对接测试和依赖变化后的逐级复测。

用户信息可以按职责拆成用户基础信息、用户验证、二次认证和用户扩展信息。每个模块的具体字段和行为由项目需求和现有契约确定。

## 兼容性

预设基于 DSH `0.2.3-alpha.4` 的内置 PTC 预设，沿用其插件配置并加上需求定义提示和技能目录。升级 DSH 时应对照新版 PTC 预设检查并同步适用的配置变化。上游许可见 [LICENSE.upstream](LICENSE.upstream)。
