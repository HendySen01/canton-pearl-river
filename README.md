# Canton Pearl River — 广州塔 · 珠江四时段主题插件

一套专为 **Google Antigravity App（v2.42.0+）** 与 **Antigravity CLI（v1.6.1+）** 打包的原生主题插件，包含广州塔（小蛮腰）、海心桥、猎德大桥与珠江新城东西塔在 **清晨 / 晴日 / 蓝调 / 夜色** 四个时段的高清实景壁纸，以及全套通过 WCAG AA 对比度校验的晴蓝 / 静谧夜蓝界面与代码高亮配色。

## 目录结构

```text
canton-pearl-river/
├── plugin.json                         # Antigravity 官方插件清单
├── README.md                           # 安装与使用说明
├── LICENSE                             # MIT 协议
├── assets/
│   ├── logo.svg                        # 1:1 插件图标（深/浅模式皆清晰）
│   ├── canton-pearl-day-home.webp      # 晴日 Home 全景壁纸 (1344×756)
│   ├── canton-pearl-day-chat.webp      # 晴日 Chat 柔化阅读区壁纸
│   ├── canton-pearl-night-home.webp    # 夜色 Home 全景壁纸 (1344×756)
│   ├── canton-pearl-night-chat.webp    # 夜色 Chat 柔化阅读区壁纸
│   ├── canton-pearl-dawn-home.webp     # 清晨 Home 全景壁纸 (1344×756)
│   ├── canton-pearl-dawn-chat.webp     # 清晨 Chat 柔化阅读区壁纸
│   ├── canton-pearl-dusk-home.webp     # 蓝调 Home 全景壁纸 (1344×756)
│   └── canton-pearl-dusk-chat.webp     # 蓝调 Chat 柔化阅读区壁纸
├── themes/                             # Antigravity App 原生主题 (4 套，分 2 组浅/深配对)
│   ├── canton-pearl-day.json           # label: "Canton Pearl" (Light · 晴日)
│   ├── canton-pearl-night.json         # label: "Canton Pearl" (Dark  · 夜色)
│   ├── canton-pearl-dawn.json          # label: "Canton Pearl Twilight" (Light · 清晨)
│   └── canton-pearl-dusk.json          # label: "Canton Pearl Twilight" (Dark  · 蓝调)
├── cli-themes/                         # Antigravity CLI 原生配色 (4 套)
│   ├── canton-pearl-dawn.json
│   ├── canton-pearl-day.json
│   ├── canton-pearl-dusk.json
│   └── canton-pearl-night.json
└── scripts/
    └── sync-solar-theme.sh             # 可选：按本地时钟自动切换 CLI 主题脚本
```

## 快速安装（Antigravity App v2.42.0+）

### 方式一：通过 `agy` CLI 一键从 GitHub 安装（最推荐）

```bash
agy plugin install https://github.com/HendySen01/canton-pearl-river
```

也可以本地目录或离线 ZIP 安装：

```bash
agy plugin install ./canton-pearl-river
# 或
agy plugin install ./canton-pearl-river-v1.0.0.zip

# 可选：严格校验插件格式
agy plugin validate --strict ./canton-pearl-river
```

### 方式二：手动复制到全局插件目录

- **macOS / Linux**：
  ```bash
  mkdir -p ~/.gemini/config/plugins
  cp -R ./canton-pearl-river ~/.gemini/config/plugins/canton-pearl-river
  ```
- **Windows (PowerShell)**：
  ```powershell
  New-Item -ItemType Directory -Force "$HOME\.gemini\config\plugins"
  Copy-Item -Recurse -Force .\canton-pearl-river "$HOME\.gemini\config\plugins\canton-pearl-river"
  ```

### 在 App 中启用主题

1. 打开本地桌面版 **Antigravity App**，进入 **Plugins > Installed**，找到 **Canton Pearl River** 并点击对应主题卡片上的 **Apply**。
2. 之后可随时在 **Settings > Appearance > Preset** 中切换：
   - **Canton Pearl**（推荐主套装）：跟随系统浅色/深色自动在 **晴日天青蓝（Light）** 与 **珠江静谧夜（Dark）** 之间切换。
   - **Canton Pearl Twilight**（晨昏套装）：跟随系统浅色/深色自动在 **珠江晨曦（Light）** 与 **珠江蓝调（Dark）** 之间切换。

## 安装配套 CLI 主题（Antigravity CLI v1.6.1+）

在 `agy` 终端中直接输入 `/theme import` 即可在线导入任意时段方案：

```text
/theme import https://github.com/HendySen01/canton-pearl-river/blob/main/cli-themes/canton-pearl-day.json
/theme import https://github.com/HendySen01/canton-pearl-river/blob/main/cli-themes/canton-pearl-night.json
/theme import https://github.com/HendySen01/canton-pearl-river/blob/main/cli-themes/canton-pearl-dawn.json
/theme import https://github.com/HendySen01/canton-pearl-river/blob/main/cli-themes/canton-pearl-dusk.json
```

或将本地 4 套终端主题一次性复制到 CLI 主题目录（自动热重载，无需重启）：

```bash
mkdir -p ~/.gemini/antigravity-cli/themes
cp ~/.gemini/config/plugins/canton-pearl-river/cli-themes/*.json ~/.gemini/antigravity-cli/themes/
```

然后在 `agy` 终端中输入 `/theme` 即可选择：
- `Canton Pearl Day`
- `Canton Pearl Night`
- `Canton Pearl Dawn`
- `Canton Pearl Dusk`

### 可选：按本地时间自动随光线切换 CLI 主题

运行一次同步脚本即可生成实时热重载方案 `Canton Pearl Solar`：

```bash
chmod +x ~/.gemini/config/plugins/canton-pearl-river/scripts/sync-solar-theme.sh
~/.gemini/config/plugins/canton-pearl-river/scripts/sync-solar-theme.sh
```

在 CLI 中选择 `/theme "Canton Pearl Solar"`，配合 `crontab -e` 每 30 分钟执行一次上述脚本即可随清晨 / 晴日 / 蓝调 / 夜色自动切换。
