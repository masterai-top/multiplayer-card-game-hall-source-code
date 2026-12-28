# 多人棋牌大廳源碼｜斗地主、金花、牛牛、龍虎鬥與紅黑

本倉庫聚焦多人線上休閒棋牌大廳工程，包含用戶端、Erlang/OTP 伺服器、PHP 營運後台與 MySQL 相關資料。專案文件及產品截圖可於 [`docs/`](docs/) 查看。

![多人棋牌大廳產品介面](docs/assets/Screenshots/1111.png)

## 專案概覽

倉庫程式碼依 `client/`、`server/`、`admin/` 分層，適合開發者評估多玩法大廳的用戶端組織、即時伺服器模組及營運後台結構。專案資料提及斗地主、金花／拼三張、牛牛、百人牛牛、龍虎鬥、紅黑大戰等玩法；實際實作範圍請以程式碼與截圖為準。

## 產品截圖

以下圖片取自倉庫 `docs/assets/Screenshots/`，用於呈現專案現有介面。

![多人棋牌專案介面截圖 01](docs/assets/Screenshots/1111.png)

![多人棋牌專案介面截圖 02](docs/assets/Screenshots/2323.png)

![多人棋牌專案介面截圖 03](docs/assets/Screenshots/3333.png)

![多人棋牌專案介面截圖 04](docs/assets/Screenshots/444444.png)

![多人棋牌專案介面截圖 05](docs/assets/Screenshots/55555.png)

![多人棋牌專案介面截圖 06](docs/assets/Screenshots/66666.png)

![多人棋牌專案介面截圖 07](docs/assets/Screenshots/77777.png)

![多人棋牌專案介面截圖 08](docs/assets/Screenshots/88888.png)

![多人棋牌專案介面截圖 09](docs/assets/Screenshots/9001.png)

![多人棋牌專案介面截圖 10](docs/assets/Screenshots/9999.png)

## 技術組成

| 層級 | 倉庫資料涉及的技術 |
|---|---|
| 用戶端 | Cocos2d-x、Lua |
| 遊戲伺服器 | Erlang/OTP |
| 營運後台 | PHP / Kohana |
| 資料庫 | MySQL |
| 通訊 | 專案自訂 TCP 訊息協定 |

## 目錄導覽

- [`client/`](client/)：用戶端工程
- [`server/`](server/)：遊戲伺服器程式碼
- [`admin/`](admin/)：營運管理後台
- [`docs/`](docs/)：截圖、專案說明與技術資料

## 玩法與大廳模組

專案資料涵蓋多玩法大廳、房間與遊戲流程，並提及斗地主、金花／拼三張、牛牛、百人牛牛、龍虎鬥、紅黑大戰等。評估時請依實際模組核對程式碼狀態，不要只根據玩法名稱推斷完整度或可直接部署性。

## 開發者評估建議

1. 先檢視 `docs/` 中的產品截圖與既有說明。
2. 對照 `client/`、`server/`、`admin/` 程式碼核實模組職責與玩法實作。
3. 依倉庫檔案確認相依版本、建置方式、資料庫初始化及部署條件。
4. 商業使用前逐項核對程式碼、SDK、字型、圖片、音訊及其他第三方資源授權。

## 授權與合規

程式碼與資源可能適用不同授權。商業使用、再散布及部署權限以倉庫授權文件與第三方條款為準。部署者應自行確認適用法律、平台規範、隱私與使用者保護要求。

## 語言版本

- [简体中文](README.md) · [English](README.en.md)

  
## 联系方式
Telegram： @xuzongbin001
邮箱： masterai918@gmail.com
如果该项目对您有参考价值，欢迎星并关注后续更新。
