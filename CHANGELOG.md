# CHANGELOG

格式参照 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)。

## [Unreleased]
- chore(gen-shared regen 码表批② tenantId 摘键波·2026-12-13)：shared 4d42191 四码表
  （InspectionBrand/Model/Spec/Grade）required tenantId 摘除（平台级全局共享，DB 无 tenant_id 列）
  → harmonyos-api-gen regen shared/ 190 文件，diff 形状=四码表模型各去 1 行 tenantId 键，零手写修。
  gate exit 0。兄弟仓同步：react/android/swift 二遍 regen 随本波各自批提交。
- chore(gen-shared regen 镜像波浪·2026-12-12 + 手写区退役字段跟随)：shared tsp/models 中文 @doc 补齐
  （shared 8546aa6+d44bfed）→ harmonyos-api-gen regen entry/src/main/ets/shared/ 193 文件
  （28 新增 calc/print 域+3 删 ext_field_def 族+162 修改 description/字段退役增量）。随批手写区
  两处 ADR-0056 退役字段跟随（W3 批 L3 真红定性：非重负载假红——Index.ets 引用
  CalculationMethod.specimenCount/ParamInterface.componentPath 已不存在）：calc 列表行去
  「试件 N」段；param-interface 行 componentPath→name??code。L0-L5 全门绿（首次 L1 秒红=
  PATH 未带 POSIX 形 codelinter 环境指纹复验在册；L3 修复后 14s 缓存构建）。兄弟仓同步：
  react-native 同族退役字段命中另批停人裁（W3 在案）。
- chore(rename): 系统显示名统一（suite 全家族批）——「实验室管理系统」→「建筑工程实验室管理系统」；「身份平台」名称位（标题/品牌/包描述/UI 标签）→「SaaS 多租户多应用身份平台」，行文短称保留。同批兄弟仓同节奏提交。
