---
name: deploy-release
description: 发布 DSH「需求定义」插件的 GitHub Release。
disable-model-invocation: true
---

# 发布需求定义插件

用中文记录结果。用户明确要求正式发布时执行。进入 `Ghost233/DSH-Requirements-Mode` 工作区，以下步骤只处理 `dsh-requirements-mode`。

1. **锁定发布基线。** 核对 `origin` 和 `main`，比较远端 HEAD 与本地历史，检查本次提交范围。检查仓库的 `.ghswitch`、`gh api user --jq .login` 和 `git var GIT_AUTHOR_IDENT`，确认使用 Ghost233 账号和 `Ghost233 <only.yesc@gmail.com>` 提交。通过 `gh release view --repo Ghost233/DSH-Requirements-Mode --json tagName,isDraft,isPrerelease` 查最近一次正式发布，同时核对远端标签。
2. **递增版本并验证。** 以上一次正式发布为基准，将 patch 加一，按十进制从右向左进位，minor 和 patch 各保留一位。例如 `0.4.9 → 0.5.0`、`0.9.9 → 1.0.0`。`package.json` 已写成该版本的候选时直接使用。运行 `git diff --check` 和受影响的 DSH 组合、技能加载检查。用 `npm pack --ignore-scripts --pack-destination <临时目录>`，检查归档中的版本、补丁、技能目录、图标、双语资源和许可。
3. **提交和发布。** 提交本次变更，从发布提交重新打包并复核归档。推送到 `main`，打 `vX.Y.Z` 标签并推送。将同一个归档作为 `dsh-requirements-mode-X.Y.Z.tgz` 和 `dsh-requirements-mode.tgz` 两个资产上传。前者供 Station 更新识别，后者保留 `releases/latest/download/dsh-requirements-mode.tgz` 安装入口。使用 `gh release create --verify-tag --notes-file <说明文件>` 创建正式发布。在网络失败后，先确认远端提交、标签、发布和已有资产状态，再补跑缺失步骤。
4. **核验发布和更新。** 核对 Release 为正式版本，确认两个下载地址能下载，且远端资产与本地归档一致。仅在用户要求更新安装时，用版本化资产地址通过目标 profile 的原生插件更新入口升级。核对已安装版本、启用状态和普通会话中的 `/requirements-definition` 及三项模块定义技能。记录未完成的验证和具体原因。
