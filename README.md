# 圣兽之王全局震动模组

给圣兽之王（PC 重编译版）添加手柄震动。游戏原本没有任何震动支持；安装这个模组后，攻击命中时手柄会给出震动反馈，在菜单里按键或移动光标时也会有一记轻震。

请注意，这个重编译版没有插件系统，因此本模组不是插件，而是一个改动过的运行时文件 `vwport`。安装时只需替换这一个文件，卸载时把原版放回去即可，不会留下其他文件。

## English — Global Vibration

This is the global vibration mod for Unicorn Overlord (the PC recomp version). The game has no vibration of its own at all. With this mod, every part of the game gives feedback: your controller rumbles when an attack lands, and gives a light buzz when you press buttons or move the cursor in menus.

Since the recomp has no plugin system, this mod is not a plugin; it is a patched runtime file named `vwport`. To install, replace that one file. To uninstall, put the original back. Nothing else is touched.

### What you will feel

In combat, every hit segment of an attack produces its own rumble: a three-hit combo gives three distinct rumbles, including the last one. Each hit starts strong, eases slightly, rises to a second peak, then fades out. That shaped response is what gives the feedback weight, rather than feeling like a flat, one-note pulse.

In menus, confirming, cancelling, or pressing a shoulder button gives a short, light buzz. Moving the cursor with the D-pad or left stick does the same. Menus no longer feel silent.

Nothing else in the game changes: graphics, gameplay and save data are untouched. Rumble is driven only by actual hits in combat, never by button presses during battle.

### This version

v0.8. Tested on Steam Deck with the built-in controller, using recomp version v1.9.2 and game build HK0105. Not tested on Windows. Full change list (v1.9.2 adaptation, timing-compensation knob, carried-over features): see the v0.8 release notes.

### Before you install

This mod depends on the upstream recomp [v1.9.2](https://github.com/hachi23/unicorn_overlord_pc/releases/tag/v1.9.2). Install that first.

The recomp does not include the game itself. You need your own dump of the PS4 game: CUSA36381 v01.04, or the Hong Kong 1.05 package.

This is not a data mod for the recomp's Mod Manager. It replaces the runtime file `vwport` directly, so it works no matter how you launch the game.

### Rumble timing on upstream v1.9.0 and later

v1.9.0 rewrote the frame scheduling (logic ticks decoupled from presentation, vblank-aligned). The rumble still fires at the exact strike moment, but the picture now reaches the screen closer to it, so the pulse can feel slightly early. The mod ships a knob for this: set the environment variable `VW_RUMBLE_DELAY_MS` to delay the combat pulse. **60 is the recommended value** (tested on Steam Deck). Examples on Linux/Deck:

- prefix the launch: `VW_RUMBLE_DELAY_MS=60 ./AppRun`
- or put `VW_RUMBLE_DELAY_MS=60` in the game's Steam launch options
- or keep a small wrapper script that exports it (what our Deck setup uses)

Without the variable the mod still works; the pulses just land at the raw strike moment.

### How to install

1. Close the game.
2. Download this release and copy the included `vwport` over the game's runtime file:

`.../UnicornOverlord/squashfs-root/usr/bin/_internal/runtime/bin/vwport`

3. Overwrite the old `vwport`, then launch the game from Steam as usual.

To verify the installed file, its SHA-256 should be:

`74ecffcb089cb5df5391b0e6bc196fba31569ace02843f3a8fcaf715346adc5e`

### How to uninstall

From the release folder, run `./uninstall.sh`. It restores the original v1.9.2 file and restarts Steam for you.

Alternatively, copy `vwport-original` over the same path manually. Either way, the game returns to its original state.

The original file's SHA-256 is:

`7870d5e1f641ca89649b0e104a07973003a5fc22d36be9bd6336193e597323e8`

### Requirements

Recomp version v1.9.2, game build HK0105, and a controller with rumble motors. Linux and Steam Deck are supported; Windows is untested.

If the game or the recomp is updated, this mod will stop working, and you will need to wait for an updated release.

---

## 中文

### 会有什么手感

战斗中，攻击的每一段命中都会单独震动：三段连击会有三次清楚的震动，包括最后一下。每一下先强震，随后略微减弱，再回升到第二个峰值，最后淡出。这样的起伏让反馈更有质感，而不是一下就结束的平直震动。

在菜单中，确认、取消或按下肩键会触发一记短促的轻震；用十字键或左摇杆移动光标时同样会有轻震，让菜单操作不再毫无反馈。

游戏的其他内容均不作改动：画面、玩法与存档都不受影响。震动只由战斗中的真实命中触发，战斗中按键不会引起震动。

### 这个版本

v0.8。已在 Steam Deck 上使用内置手柄测试通过，对应重编译版 v1.9.2、游戏版本 HK0105。Windows 未测试。完整变更清单（v1.9.2 适配、时机补偿旋钮、沿承功能）见 v0.8 发布说明。

### 安装前

这个模组依赖上游重编译版 [v1.9.2](https://github.com/hachi23/unicorn_overlord_pc/releases/tag/v1.9.2)，请先安装它。

重编译版不包含游戏本体，你需要自己准备 PS4 版游戏的 dump：CUSA36381 v01.04，或者香港 1.05 包。

这不是重编译版 Mod Manager 里的数据模组，而是直接替换运行时文件 `vwport`，所以不管你用什么方式启动游戏都能生效。

### 上游 v1.9.0+ 的震动时机

v1.9.0 重写了帧调度（逻辑 tick 与画面呈现解耦、对齐 vblank）。震动的触发时刻没有变——仍然精确落在打击发生的那一瞬——但画面离这个时刻更近了，所以脉冲可能感觉略早。模组为此内置了旋钮：设置环境变量 `VW_RUMBLE_DELAY_MS` 可以给战斗震动加延迟，**推荐值 60**（Steam Deck 实测）。Linux/Deck 上的做法：

- 启动时加前缀：`VW_RUMBLE_DELAY_MS=60 ./AppRun`
- 或在游戏的 Steam 启动选项里填 `VW_RUMBLE_DELAY_MS=60`
- 或保留一个导出该变量的小 wrapper 脚本（我们的 Deck 安装用的就是这种）

不设这个变量模组也能正常工作，只是脉冲落在未经补偿的原始时刻。

### 安装方法

1. 先关闭游戏。
2. 下载发布包，将包内的 `vwport` 复制并覆盖到游戏的运行时路径：

`.../UnicornOverlord/squashfs-root/usr/bin/_internal/runtime/bin/vwport`

3. 覆盖旧的 `vwport` 后，照常从 Steam 启动游戏即可。

安装后可核对 `vwport` 的 SHA-256：

`74ecffcb089cb5df5391b0e6bc196fba31569ace02843f3a8fcaf715346adc5e`

### 卸载方法

打开发布包所在文件夹，运行 `./uninstall.sh`。脚本会恢复原版 v1.9.2 文件，并自动重启 Steam。

也可以手动将 `vwport-original` 覆盖到同一路径。两种方式都会让游戏恢复到原始状态。

原版文件的 SHA-256：

`7870d5e1f641ca89649b0e104a07973003a5fc22d36be9bd6336193e597323e8`

### 运行要求

需要重编译版 v1.9.2、游戏版本 HK0105，以及带震动马达的手柄。支持 Linux 与 Steam Deck；Windows 未测试。

如果游戏或重编译版更新，本模组将停止工作，需等待适配新版本的发布。