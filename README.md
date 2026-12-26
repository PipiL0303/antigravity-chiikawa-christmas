# Chiikawa Christmas Theme for Google Antigravity 🎄✨

一个基于 **Google Antigravity 官方原生 `/theme` 插件机制** 的可爱圣诞动态主题（零改程序文件、常规更新不会被覆盖、一键切回默认）。

- **侧边栏展开 / 隐藏都完整可见、0px 挡字**：三小只精准落在 `1332×900`（`1.48:1`）黄金安全双廊，中间阅读区保持纯净温暖的 `#FBF6F5` 浅粉雪白（正文对比度 `14.97:1`）。
- **9 种圣诞动态动作循环**：Chiikawa、Hachiware、Usagi 每只角色都有 3 种不同圣诞动态动作交错弹出切换，伴随音符、星光、灯串与飘雪。
- **附赠 3 张独立透明动态角色 WebP 贴纸**（位于 `assets/*-xmas-anim.webp`）。

## 预览效果

| 侧边栏展开 | 侧边栏隐藏 |
| :---: | :---: |
| ![Sidebar Open](./docs/preview_sidebar_open.png) | ![Sidebar Closed](./docs/preview_sidebar_closed.png) |

![9 Christmas Poses](./docs/preview_poses.png)

![Home Wallpaper](./docs/preview_home.png)

## 一键安装

### 方式一：让 Antigravity 自动安装（最简单）
直接把下面这句话（把 `<YOUR_GITHUB_URL>` 换成你的仓库链接）发给你的 Antigravity：

```text
请帮我下载并安装这个 Antigravity 原生主题插件到 ~/.gemini/config/plugins/chiikawa-christmas，并给我打开它的链接：https://github.com/PipiL0303/antigravity-chiikawa-christmas
```

### 方式二：命令行安装（无需 Git）

**Windows (PowerShell)：**
```powershell
irm https://raw.githubusercontent.com/PipiL0303/antigravity-chiikawa-christmas/main/install.ps1 | iex
```

**macOS / Linux：**
```bash
curl -fsSL https://raw.githubusercontent.com/PipiL0303/antigravity-chiikawa-christmas/main/install.sh | bash
```

### 方式三：解压本地 ZIP 手动安装
1. 将解压后的 `chiikawa-christmas` 文件夹整个复制到：
   - Windows：`%USERPROFILE%\.gemini\config\plugins\chiikawa-christmas`
   - macOS / Linux：`~/.gemini/config/plugins/chiikawa-christmas`
2. 打开 Antigravity 的 **Customizations / Plugins → Chiikawa Christmas**，点击 **Themes** 下的 **`Chiikawa Christmas` → Apply**。

### 如何应用 / 还原
1. 应用主题：打开 **Customizations / Plugins → Chiikawa Christmas**，在 **Themes** 下点击 **`Chiikawa Christmas` → Apply**（新建对话可看 Home 飘雪夜景）。
2. 还原默认：**Settings → Appearance → Preset → `Default`**。

## 版权与免责声明（重要）
- 本项目为非盈利个人学习与粉丝二创分享主题，仅供个人交流欣赏，请勿用于任何商业用途。
- **Chiikawa（吉伊卡哇）** 相关角色版权归原作者 Nagano（ナガノ）及版权方所有；首页参考图中的便利店标识版权归 Seven & i Holdings Co., Ltd. 所有。
- 如版权方提出异议，请联系删除相关素材。
