# CHANGELOG

格式参照 [Keep a Changelog](https://keepachangelog.com/zh-CN/1.1.0/)。

## [Unreleased]

- **shared 5.147 分页 @doc 校准镜像（2027-01-01，shared 0888649）**：gen-shared regen
  生成物（op/model 描述注释面漂移，纯描述零线格式）；shared 侧通用 `Page<T>` 中性化 +
  切片域 8 op 语义落定见 shared CHANGELOG 正典条。

- feat(i18n): 参考数据展示层五语接线（refdata-i18n Task 13 移动栈镜像波，react pickI18n 正典回退语义同构）——新增 `entry/src/main/ets/i18n/PickI18n.ets` 纯函数（`i18n?.get(locale) ?? value`，不跨语言回退）+ `entry/src/test/PickI18n.test.ets` 4 测（TDD red-first，接入 List.test.ets）；`@State localeCode` 既有通道接线 I08 只读区七展示面：品牌/报告名称列表、专业/对象、参数（name+unit 双接，android/flutter 同款）、标准、参数界面；切语言即重渲染。gate L0-L5 全绿。
- feat(i18n): 六语 UI 界面语言（zh-CN / zh-TW / en / ja / de / es，2026-12-27 多语言镜像波）——新增零依赖 `entry/src/main/ets/i18n/Messages.ets`（Locale 六语/LOCALES 顺序与原生名/DEFAULT_LOCALE/translate 缺失回退 zh-CN 再回键名 + `{param}` 占位符替换）、`LocaleStore.ets`（存储键 `lab.locale`，非法存量值自愈删除、空值回退默认不写入，MemoryKeyValueStorage 供单测）、`LocalePrefs.ets`（ArkData Preferences 适配器）；Index.ets 登录区用户名/密码/登录按钮/登录中全量翻译，登录按钮下方新增紧凑 Row（标签 ellipsis + Select 六语下拉），aboutToAppear 读取并持久化语言偏好；新增 `entry/src/test/I18n.test.ets` 9 测（空 `// fn:` 工程设施测试，接入 List.test.ets）。无新增依赖，gate L0-L5 全绿。
- feat(M06/M04 直连 rules 接线·REQ-2026-044 批④)：SSOT 回归 shared（ADR-0062）后 M06/M04 client 调用地址补 rules 分流——
  AppConfig 增 RULES_API_BASE_URL fail-fast 解析（红→绿三测在册：非 JSON/缺失空/trim 回显，Fn.test.ets 21 绿）、
  Session.configure 第二 ApiClient（M06/M04 六 API：Catalog/ReportNames/CalculationMethods/
  TechnicalRequirements/InspectionDictionary/ParamInterfaces 挂 rules；auth/contracts/receipts/
  samples/test-records/summary 留 lab）、rawfile config.json 补 `RULES_API_BASE_URL: http://127.0.0.1:5214`
  （dev 真值，prod 随包另配）。生成面零改动（shared 全量 spec regen 零 diff，全量 client 形状保持）。
  gate L0-L5 全绿。兄弟仓同批：android（批③ 已分流）/flutter（批③ 已分流）/react/vue/angular/
  react-native/nextjs（transport 层 rules-dispatch 已分流，本批只换生成源）。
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
