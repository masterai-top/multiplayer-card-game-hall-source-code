# 多人棋牌游戏大厅源码｜斗地主、金花、牛牛、龙虎斗与红黑

本仓库聚焦多人在线休闲棋牌游戏大厅工程，包含客户端、Erlang/OTP 服务端、PHP 运营后台和 MySQL 相关资料。项目文档与产品截图可在 [`docs/`](docs/) 查看。

![多人棋牌游戏大厅产品界面](docs/assets/Screenshots/1111.png)

## 项目概览

仓库代码按 `client/`、`server/`、`admin/` 分层，适合开发者评估多玩法大厅的客户端组织、实时服务端模块和运营后台结构。当前项目资料提及斗地主、金花/拼三张、牛牛、百人牛牛、龙虎斗、红黑大战等玩法；具体实现范围请以代码和截图为准。

## 产品截图

以下图片来自仓库 `docs/assets/Screenshots/`，用于展示项目已有界面。

![多人棋牌游戏项目界面截图 01](docs/assets/Screenshots/1111.png)

![多人棋牌游戏项目界面截图 02](docs/assets/Screenshots/2323.png)

![多人棋牌游戏项目界面截图 03](docs/assets/Screenshots/3333.png)

![多人棋牌游戏项目界面截图 04](docs/assets/Screenshots/444444.png)

![多人棋牌游戏项目界面截图 05](docs/assets/Screenshots/55555.png)

![多人棋牌游戏项目界面截图 06](docs/assets/Screenshots/66666.png)

![多人棋牌游戏项目界面截图 07](docs/assets/Screenshots/77777.png)



![多人棋牌游戏项目界面截图 09](docs/assets/Screenshots/9001.png)

![多人棋牌游戏项目界面截图 10](docs/assets/Screenshots/9999.png)


## 技术组成

| 层级 | 仓库资料涉及的技术 |
|---|---|
| 客户端 | Cocos2d-x、Lua |
| 游戏服务端 | Erlang/OTP |
| 运营后台 | PHP / Kohana |
| 数据库 | MySQL |
| 通信 | 项目自定义 TCP 消息协议 |

## 目录导航

- [`client/`](client/)：客户端工程
- [`server/`](server/)：游戏服务端代码
- [`admin/`](admin/)：运营管理后台
- [`docs/`](docs/)：截图、项目说明和技术资料

## 玩法与大厅模块

项目资料包含多玩法大厅、房间与游戏流程相关内容，并提及斗地主、金花/拼三张、牛牛、百人牛牛、龙虎斗、红黑大战等。请在评估时按具体模块核实代码状态，不要仅根据玩法名称推断完整度或可直接部署性。

## 开发者评估建议

1. 先浏览 `docs/` 中的产品截图及已有说明。
2. 结合 `client/`、`server/` 和 `admin/` 代码核验模块职责与玩法实现。
3. 根据仓库文件确认依赖版本、构建方式、数据库初始化和部署条件。
4. 商业使用前逐项核对代码、SDK、字体、图片、音频与其他第三方资源授权。

## 授权与合规

代码与资源可能适用不同许可。商业使用、再分发和部署权限以仓库许可证及第三方条款为准。部署者应自行核实适用法律、平台规则、隐私和用户保护要求。

## 语言版本

- [繁體中文](README.zh-TW.md) · [English](README.en.md)


## 联系方式
Telegram： @xuzongbin001
邮箱： masterai918@gmail.com
如果该项目对您有参考价值，欢迎星并关注后续更新。
