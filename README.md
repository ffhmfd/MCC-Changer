# MCC Changer

Magisk 模块，用于修改 SIM 卡运营商国家码 (MCC/MNC)，开机自动生效。支持 KsuWebUI 可视化管理。

## 功能

- 修改 SIM 卡的 MCC（移动国家码）和 MNC（移动网络码）
- 开机自动应用，无需手动操作
- 支持 KsuWebUI 可视化界面配置
- 双卡支持（同时修改 slot 0/1/2）
- 支持手动刷新（无需重启）

## 支持的环境

- Magisk 23.0+ / KernelSU / APatch
- **KsuWebUI** 或 [KsuWebUIStandalone](https://github.com/5ec1cff/KsuWebUIStandalone) 用于可视化配置

## 安装

1. 在 [Releases](https://github.com/ffhmfd/MCC-Changer/releases) 下载 `MCC-Changer.zip`
2. 在 Magisk / KernelSU / APatch 中刷入模块
3. 重启手机

## 使用方法

### 方式一：KsuWebUI 可视化界面（推荐）

1. 安装 [KsuWebUIStandalone](https://github.com/5ec1cff/KsuWebUIStandalone)
2. 打开 KsuWebUI App → 点击 **MCC Changer**
3. 选择目标国家或手动输入配置
4. 保存配置后重启手机

### 方式二：手动修改配置文件

编辑 `/data/local/tmp/mcc_changer.conf`：

```
ISO_COUNTRY=us
MCC=310
MNC=260
OPERATOR_NAME=T-Mobile
```

保存后重启手机生效。

### 方式三：Magisk Manager 手动触发

在 Magisk Manager → 模块 → 点击 **MCC Changer** 图标，会立即应用当前配置（无需重启，但重启后更稳定）。

## 常用国家码

| 国家/地区 | ISO | MCC  | MNC(示例)   |
| --------- | --- | ---- | ----------- |
| 美国      | us  | 310  | 260         |
| 日本      | jp  | 440  | 10          |
| 韩国      | kr  | 450  | 05          |
| 英国      | gb  | 234  | 30          |
| 台湾      | tw  | 466  | 92          |
| 新加坡    | sg  | 525  | 01          |
| 香港      | hk  | 454  | 00          |
| 加拿大    | ca  | 302  | 220         |
| 澳大利亚  | au  | 505  | 01          |
| 德国      | de  | 262  | 01          |
| 法国      | fr  | 208  | 01          |
| 巴西      | br  | 724  | 05          |

更多 MCC/MNC 可查询：[mcc-mnc.com](https://www.mcc-mnc.com/)

## 验证效果

在拨号盘输入 `*#*#4636#*#*` → 手机信息 → 查看 MCC/MNC 是否已改变。

## 注意事项

- 部分应用除 SIM 卡信息外还会检测 IP 地址，需要配合代理使用
- 少数机型的 RIL 层保护较强，resetprop 可能无效，需要 LSPosed 模块在 Java 层 Hook
- 配置文件中的修改需要**重启手机**才能完全生效

## 许可

GPL-3.0 License
