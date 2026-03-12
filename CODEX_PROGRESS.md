# 游戏进展记录

最后更新分支: `codex/night-pass-world-fixes`
最后更新提交: `bc68114`
当前工作区状态: 有未提交改动，主要在 `scripts/world/WorldLayout.gd` 和本文件

## 项目概要

这是一个 Godot 4.5.1 前端 + Python FastAPI 后端的 2D 社会经济模拟 Demo。

- 前端入口: `project.godot`, `scenes/Main.tscn`, `scripts/Main.gd`
- 后端入口: `services/app.py`
- 世界核心逻辑: `services/engine.py`
- 世界布局与交互点: `scripts/world/WorldLayout.gd`
- 室内场景: `scripts/world/HouseInterior.gd`

## 当前已经完成的工作

### 1. 室内资源接入

已经加入并接通以下室内贴图资源:

- `assets/interiors/bar.png`
- `assets/interiors/bookstore.png`
- `assets/interiors/capitalist_mansion.png`
- `assets/interiors/factory.png`
- `assets/interiors/food_market.png`
- `assets/interiors/news_center.png`
- `assets/interiors/slum.png`
- `assets/interiors/stock_exchange.png`

### 2. 房屋进入交互改造

房屋交互已经改成:

- 靠近房屋时显示入屋提示
- 按 `F` 进入房间
- `E` 继续优先用于普通交互和 NPC 搭话
- 已关闭“自由走动时自动吸入房屋”的旧逻辑

相关文件:

- `project.godot`
- `scripts/Main.gd`

### 3. 房屋入口点与位置微调

最近重点调整过这些房屋:

- 山坡租屋 `slum_house`
- 食品市场 `food_market_3`
- 酒吧 `bar_8`
- 书店 `bookstore_5`

处理方式:

- 房屋入口锚点改成使用 `snap_to_walkable(door)`，避免门点落在不可走区域
- 重新调过部分房屋在大地图上的交互位置
- 单独加大了 `bookstore_5` 的提示/进入判定半径
- 新增按图调点:
  - 山坡租屋继续上移
  - 食品市场继续左移
  - 酒吧 8 上移
  - 书店 5 按玩家圈出的区域重设交互位置，并最终贴到最近的可走区

相关文件:

- `scripts/world/WorldLayout.gd`
- `scripts/Main.gd`

## 这轮明确验证过的事情

- 后端仍然使用 `127.0.0.1:8765`
- 现有 Python 测试通过过一次
- Godot 可以启动
- 用探针脚本确认过以下门点已经落在可走区域:
  - `slum_house`
  - `food_market_3`
  - `bar_8`
  - `bookstore_5`
- 玩家最新反馈:
  - 书店位置修正后已可用
  - 当前版本整体可以继续用，不需要立即重做布局

## 当前重点状态

这一轮结束后的房屋交互规则:

- 靠近房屋会弹出入屋提示
- 按 `F` 进入房间
- `E` 不再承担房屋进入，主要保留给 NPC 和普通交互

当前已经修到可继续开发的重点区域:

- `书店 5`
- `山坡租屋`
- `食品市场`
- `酒吧 8`

如果后续还要继续改地图，优先原则是:

- 先按视觉图层给出目标区域
- 再用 `WorldLayout` 的可走层去贴交互点
- 不要直接凭感觉改门点

## 运行方式

后端:

```powershell
python -m uvicorn services.app:app --host 127.0.0.1 --port 8765
```

客户端:

```powershell
Godot_v4.5.1-stable_win64.exe --path .
```

当前本机 Godot 路径不是仓库内置，使用的是系统安装版本。

## 当前 Git 状态说明

- 本地分支: `codex/night-pass-world-fixes`
- 当前已保存提交: `bc68114`
- 当前未提交改动:
  - `scripts/world/WorldLayout.gd`
  - `CODEX_PROGRESS.md`
- 远程目标仓库: `https://github.com/lichuanxin12/game.git`
- 之前尝试过 `git push -u origin HEAD`，但因为网络无法连接 GitHub 443 端口而失败

## 新线程里的 Codex 应该先看什么

按顺序先读:

1. `CODEX_PROGRESS.md`
2. `scripts/world/WorldLayout.gd`
3. `scripts/Main.gd`
4. `scripts/world/HouseInterior.gd`

然后直接围绕“房屋提示、F 入屋、门位坐标”继续修，不要先去动后端。
