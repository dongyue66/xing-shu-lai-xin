# 星树来信 · Star Tree Letter

> 一封可以互动、可以定制的冬日电子贺卡：拆开来信，星尘聚成一棵圣诞树，写下祝福、放进照片、换上自己的背景，还能用手势和它互动。
>
> An interactive winter e-card you can make your own: open the letter, watch stardust gather into a Christmas tree, write your wishes, add photos, swap in your own background — and drive it with simple hand gestures.

## 📸 预览 · Preview

![星树来信 · Star Tree Letter](screenshots/01-cover.jpg)

| 星树 · Tree | 散开成星盘 · Scatter | 读信 · Focus | 烟花 · Fireworks |
| --- | --- | --- | --- |
| ![星树](screenshots/03-tree.jpg) | ![散开](screenshots/04-star-chart.jpg) | ![读信](screenshots/05-letter.jpg) | ![烟花](screenshots/06-fireworks.jpg) |

| 换布景：动态背景 / 自定义背景 · Backdrop & tree shape | 编辑贺卡：祝福与放映照片 · Card editor |
| --- | --- |
| ![布景与树形](screenshots/07-backdrop.jpg) | ![编辑贺卡](screenshots/08-editor.jpg) |

---

## ✨ 功能亮点 · Highlights

### 中文

| 能力 | 说明 |
| --- | --- |
| **自定义背景** | 在「换布景」里上传本地图片作为动态背景，可随时替换或移除；另有多组内置动态背景可选 |
| **添加图片** | 「放映照片」支持一次添加多张照片，在树下放映、点击放大、左右翻页，随贺卡一起寄出 |
| **贺卡与祝福编辑** | 封面标题、封面短句、收件人、署名、正文标题、祝福正文全部可编辑，实时预览 |
| **简单手势控制** | 打开摄像头后：**握拳 = 星树**、**张掌 = 散开成星盘**、**拇指食指捏合 = 读信**，不需要学习复杂手势 |

还有：圣诞树形与配色切换、拖拽旋转、滚轮/双指缩放、点击任意处放烟花、「下载专属网页」把定制好的贺卡导出成一个可直接分享的 HTML。

### English

| Feature | Details |
| --- | --- |
| **Custom background** | Upload your own photo as the animated backdrop in «Backdrop» (replace or remove anytime), or pick from built-in scenes |
| **Add photos** | «Photo show» accepts multiple images; they play beneath the tree, click to enlarge, page left/right, and travel with the card |
| **Editable card & wishes** | Cover title, cover line, recipient, signature, body title and wish text are all editable with live preview |
| **Simple gesture control** | Turn the camera on: **fist = tree**, **open palm = scatter into star chart**, **thumb-index pinch = read the letter** — no complex gestures to learn |

Also included: tree shapes and palettes, drag to rotate, wheel/pinch to zoom, tap anywhere for fireworks, and «Download your own page» exports the finished card as a single shareable HTML file.

---

## 🚀 运行 · Run

- **直接打开**：双击 `星树来信.html` 即可欣赏动画与交互。
- **推荐方式**：双击 `run.bat`（需要本机安装 Python），会在本机起一个临时服务并自动打开浏览器。手势识别与配乐在这样的本地服务下体验最好。
- 摄像头手势需要浏览器授权摄像头，并需要 WebAssembly 支持。

```text
直接打开 / open directly : 星树来信.html
本地服务 / local server  : run.bat
```

## 🎮 操作 · Controls

- 打开来信后：拖动旋转，滚轮或双指缩放；轻点画面在该处放烟花，「放烟花」按钮把烟花送上夜空。
- 「星树」「散开」「读信」随时切换；键盘 `1` `2` `3` 切换，`H` 隐藏界面，`Esc` 跳过开场。
- 右上角手掌按钮开启摄像头：握拳聚成树，张掌散开成星盘，拇指与食指捏合聚焦信件；再次点击关闭。
- 「编辑贺卡」里改封面/贺卡信息、添加放映照片；「换布景」里更换动态背景、上传自定义背景、选择树形和配色；「下载专属网页」导出成品。

## 📁 文件结构 · Files

| 文件 | 说明 |
| --- | --- |
| `星树来信.html` | 单文件贺卡：内嵌 Three.js 场景、极光背景、配乐与压缩的手势模型 |
| `hand_landmarker.task` | MediaPipe 手势模型（本地服务/兼容路径使用） |
| `vendor/` | Three.js 与 MediaPipe 运行库（本地服务加载） |
| `screenshots/` | README 预览截图 |
| `run.bat` | 一键本地预览脚本 |
| `HANDOFF.md` | 实现说明与交互细节 |
| `README.md` | 本文件 |

## 🛠 技术 · Tech

- **Three.js / WebGL**：针叶树、缎带、挂饰、星尘与烟花全部程序化生成，带着色器动效。
- **MediaPipe Hand Landmarker**：手势识别在 Worker 中运行，GPU 优先、CPU 回退；握拳/张掌/捏合映射到三种形态。
- **零外部依赖**：不依赖 CDN，导出后的贺卡可直接发给朋友离线打开。
