# 污水速算器 · HarmonyOS App

污水处理计算公式速算器，收录 200 个公式。基于 HarmonyOS ArkWeb 组件内嵌单文件 HTML，全部功能离线可用。

## 功能

- 200 个污水处理计算公式，按 8 个模块分类
- 关键词搜索、公式展开/收起、输入即时计算
- 纯前端、离线运行，无网络依赖

## 工程结构

- `AppScope/` — 应用级配置与图标
- `entry/src/main/ets/` — ArkTS 页面与 EntryAbility
- `entry/src/main/resources/rawfile/wastewater-calc.html` — 核心 HTML
- `wastewater-calc-signed.hap` — 已签名安装包（OpenHarmony 官方调试证书）
- `wastewater-calc-unsigned.hap` — 未签名安装包

## 构建

要求 DevEco Studio 5.0+（HarmonyOS API 26 / 26.0.1）：

1. 用 DevEco Studio 打开工程根目录
2. 等待依赖同步完成
3. `Build > Build HAP(s)/APP(s) > Build HAP(s)`
4. 产物位于 `entry/build/default/outputs/default/`

命令行构建（需配置 DevEco SDK 与 JDK）：

```bash
export DEVECO_SDK_HOME="<DevEco Studio>/sdk"
node "<DevEco Studio>/tools/hvigor/bin/hvigorw.js" assembleHap \
  --mode module -p product=default -p buildMode=release --no-daemon
```

## 安装

将 `wastewater-calc-signed.hap` 传到设备，开启开发者模式后安装。若设备要求华为账号签名，请在 DevEco Studio 中登录华为账号自动签名后重新构建。

## 签名说明

已签名包使用 OpenHarmony SDK 自带的开源调试证书（`OpenHarmony.p12`，密码 `123456`），仅供开发调试使用，不可用于正式发布。
