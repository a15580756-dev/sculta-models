# 大风江沙嘴形成过程 · 动态 3D 可视化

**高三地理第19题(2)大风江沙嘴形成过程动态3D可视化** —— 把一道 6 分地理大题，做成可拖时间轴、可旋转观察、带粒子与流向箭头的连续地形沙盘。

**在线演示**：[v2 动态版](https://37qunkymf2n3bu5k80u.traesite.cn) · [v1 Sculta Mode 静态版](https://37qum4p2g1xaxkavw33.traesite.cn) · [GitHub Pages 占位链接](https://a15580756-dev.github.io/sculta-models/)

![v2 沙嘴生长时间轴动画](assets/screenshots/v2-timeline.gif)

## 在线演示

| 版本 | 链接 | 说明 |
|---|---|---|
| **v2 动态版（主展示版）** | https://37qunkymf2n3bu5k80u.traesite.cn | 连续地形 + 时间轴 + 四阶段 + 可选萎缩对比；任何人可访问 |
| v1 · Sculta Mode | https://37qum4p2g1xaxkavw33.traesite.cn | 静态 CAD 柱体 / 图 6b 采样分区原型，原样归档保留 |
| **GitHub Pages**（占位） | https://a15580756-dev.github.io/sculta-models/ | 仓库设为公开后，在 **Settings → Pages** 选择 `master`（默认分支）`/ (root)` 即可生效；入口即根目录 `index.html`（v2） |

> 仓库地址：https://github.com/a15580756-dev/sculta-models

## 项目背景与问题

- **v1 · Sculta Mode 的局限**：第一版用 Sculta 0.4.7 生成静态 GLB / CAD 式柱体与分区，虽然能验证图 6b 的 A1—A6、B1—B6 采样点以及沙脊线、冲越纹、尾部 / 中部 / 顶部的空间关系，但**无法表达“沙嘴从无到有”的时间演化**，海浪、沿岸流和潮流也只能是静态箭头。
- **v2 的改动**：改用 Three.js **连续地形网格**（`PlaneGeometry` 顶点位移）+ **时间轴动态生长** + **粒子 / 流向箭头连续动画** + **四阶段交互**；另加选看的“⑤ 萎缩 / 保护对比”。沙嘴从河口顶部（东南端、近河口）起步，沿西岸向尾部（西北）逐步延伸、加宽、增高，与答案“沙嘴向岸（西北）延伸”和图 6b 方位一致。
- **v1 保留**：原始 HTML、管道脚本、GLB 产物和截图均未删除，归档在 [`versions/v1-sculta-mode/`](versions/v1-sculta-mode/)。

## 迭代对比

| | v1 · Sculta Mode（静态原型） | v2 · Dynamic Three.js（主展示版） |
|---|---|---|
| 入口 | `versions/v1-sculta-mode/dafengjiang-spit-3D.html` | 根目录 `index.html`（与 `models/dafengjiang-spit-3D.html` 同内容） |
| 几何 | Sculta 生成的静态 CAD 柱体 / 分区 GLB | 200×144 段连续高度场（29,145 顶点） |
| 时间演化 | 无：5 个静态阶段标签切换 | 有：时间轴 `p ∈ [0,1]` 连续生长，4 阶段按钮 + 播放 / 暂停 / 重置 |
| 动态元素 | 静态箭头 | 河流泥沙粒子、西南浪波峰 / 向岸箭头、沿岸流曲线箭头、涨潮 / 落潮箭头、海面波动 |
| 图 6b 采样点 | 静态几何标记 + 固定位置 | 动态贴合地形的 A/B 点，可开关，悬停显示沉积物信息 |
| 适用 | 验证采样点 / 分区空间关系 | 课堂讲解、答题得分点演示、作品集展示 |

**v1 静态截图（Sculta Mode 三力合一带箭头模型）**

![v1 Sculta Mode 静态截图](assets/screenshots/v1-sculta-mode.png)

**v2 动态截图（阶段 4 成熟沙嘴，开启图 6b 采样点并悬停 A4）**

![v2 采样点悬停截图](assets/screenshots/v2-stage4-hover-A4.png)

**v2 四阶段一览**

| 阶段 1 · 河流供沙 | 阶段 2 · 波浪+沿岸流塑形 |
|---|---|
| ![阶段1](assets/screenshots/v2-stage1-river.png) | ![阶段2](assets/screenshots/v2-stage2-wave.png) |

| 阶段 3 · 潮流顶托延伸 | 阶段 4 · 成熟沙嘴 |
|---|---|
| ![阶段3](assets/screenshots/v2-stage3-tide.png) | ![阶段4](assets/screenshots/v2-stage4-mature.png) |

## 地理逻辑映射表

| 阶段 | 材料依据 | 地理机制（动力 → 过程 → 结果） | 标准答案得分点（每点 2 分） |
|---|---|---|---|
| **阶段 1 · 河流供沙** | 洪季径流占全年约 **80%**；年均输沙约 **36 万吨** | 洪季洪水携带大量泥沙出河口 → 入海后流速减缓 → 在**入海口处沉积** | ① 河流供沙：大风江洪季径流量大，携带大量泥沙出河口，在入海口处沉积，为沙嘴形成提供**物质基础**。 |
| **阶段 2 · 波浪+沿岸流塑形** | 洪季西南浪平均波高 **0.775 m**、能量强；主流向为西南 | 西南浪能量强 → **沿岸流**将入海口泥沙向**东北**搬运 → **岸线转折处堆积**并**顺岸延伸** | ② 波浪塑形：洪季西南浪波高，能量强，沿岸流将入海口处泥沙向东北搬运，在岸线转折处堆积并顺岸延伸，形成**嘴状体**。 |
| **阶段 3 · 潮流顶托延伸** | 属中—强潮河口；**涨潮流速 > 落潮流速** | 涨潮**顶托** → 河口入海处**流速减缓**、泥沙堆积 → 沙嘴向**西北**延伸 | ③ 潮流延伸：该入海口处为中—强潮，涨潮流速大于落潮，涨潮顶托使河口入海处流速减缓、泥沙堆积，沙嘴向岸（**西北**）延伸。 |
| **阶段 4 · 成熟沙嘴** | 图 6b / 图 7：A 海侧粗砂、中砂；B 陆侧细砂 | 海侧波浪越顶冲刷形成**冲越纹**（深黄褐）；陆侧堆积形成**沙脊线**（浅黄、略高）；走向西北—东南 | 对应第（1）问：海侧沉积物粗于陆侧；输移方向海侧→陆侧（西南→东北）、顶部→尾部（东南→西北）。沙嘴削弱波浪、保护湿地与港口。 |
| （选看）**阶段 5 · 萎缩 / 保护对比** | 1995—2000 年面积缩小、重心东南移；2000 年后禁止采砂 | 采砂 + 来沙减少 + 枯季波浪 / 潮流侵蚀 → 尾部后退、面积缩小；2000 年后保护措施 | 第（3）问背景拓展，不计入第（2）问必答 6 分。 |

更完整的题目、答案与术语见 [`docs/question-19.md`](docs/question-19.md)；界面控件 / 标注与得分点的逐项对应见 [`docs/geomorphology-mapping.md`](docs/geomorphology-mapping.md)。

## 技术实现

- **Three.js + WebGL**：Three.js r128 与 `OrbitControls` 已**内联**进单文件 HTML，**无 CDN、无 importmap、无外部模型加载**，`file://` 双击、Python 静态服务器、GitHub Pages 均可运行（因此无需额外 `assets/three/` 本地库）。
- **连续地形**：`PlaneGeometry(15, 11, 200, 144)` 共 29,145 个顶点，逐顶点调用 `heightAt(x, z, t)` 写入高度、顶点颜色并重算 `computeVertexNormals()`。
- **核心函数**：
  - `growthAt(p)`：时间 → 沙嘴生长长度（分段平滑插值）。
  - `heightAt(x, z, t)`：任意位置与进度 → 连续高度；内部由 `spitSample(u, lRel, x, z, p, decline)` 生成非对称沙脊、海侧冲越纹沟槽、潮滩、河口沙坝。
  - `updateTerrain(p)`：批量更新顶点高度 / 颜色 / 法线 / 采样点贴合。
  - `updateStageForProgress()` / `setProgress()`：时间轴与阶段状态机（`state.progress`、`state.playing`、`state.decline`）。
- **动态元素**：
  - 河流泥沙：`THREE.InstancedMesh` 180 个粒子实例，沿河道逐帧更新矩阵（思路等价于 Points 粒子流，但可逐粒控制尺寸与淡出）；
  - 西南浪：`QuadraticBezierCurve3` + `TubeGeometry` 波峰弧线，配合青色向岸箭头做循环推进与透明度变化；
  - 沿岸流：`CatmullRomCurve3` 路径上的 6 支绿青色小箭头，沿“向东北 → 岸线转折 → 顺岸向西北”流动；
  - 潮流：橙金色涨潮箭头（河口内向北 + 沙嘴向西北）与浅橙细箭头（弱落潮）；
  - 海面：`PlaneGeometry(72×52)` 顶点正弦波动 + 半透明蓝色材质；
  - 标注：Canvas 纹理 `Sprite` 中文标签（始终面向相机）；采样点悬停使用 `Raycaster`。
- **交互**：`OrbitControls` 旋转 / 缩放 / 平移；时间轴滑块、播放 / 暂停 / 重置；四阶段按钮 + 选看阶段 5；图层开关（河流泥沙、波浪、沿岸流 / 潮流、地貌标注、图6b采样点、自动旋转、重置视角）。
- **性能**：地形每 30 ms 最多更新一次；无头测试 `updateTerrain` 平均约 12 ms；单页 HTML 约 0.66 MB；另提供深链 `?stage=1…5`、`?p=0.42` 便于测试与分享。

## 运行方式

### 1. GitHub Pages 在线访问

1. 确保仓库为**公开（Public）**；
2. 打开仓库 **Settings → Pages**；
3. Source 选择 `master` 分支（本仓库默认分支），目录选择 `/ (root)`；
4. 保存后访问 `https://a15580756-dev.github.io/sculta-models/`（根目录 `index.html` 即 v2 主展示页）。

### 2. 本地静态服务器

```bash
cd sculta-workshop
python -m http.server 8000
# 打开 http://localhost:8000/            （v2 主入口）
# 或   http://localhost:8000/models/dafengjiang-spit-3D.html
# v1：http://localhost:8000/versions/v1-sculta-mode/dafengjiang-spit-3D.html
```

### 3. 直接打开

直接双击根目录 `index.html` 或 `models/dafengjiang-spit-3D.html` 即可。页面已内联全部依赖、无 CDN、无本地绝对路径；`file://` 下实测可运行（无头 Edge 验证，控制台 0 报错）。

> Windows 可选：运行 `sculta-workshop.ps1` 打开本地 Sculta 工作台菜单；它只是本地建模入口，网页本身不依赖它。

## 目录结构

```text
.
├─ index.html                          # GitHub Pages 默认入口（v2 动态版）
├─ models/
│  ├─ dafengjiang-spit-3D.html         # v2 单文件演示（与根 index.html 同内容）
│  └─ dafengjiang-*.glb / .png         # v1 Sculta 生成的阶段模型与渲染图（保留）
├─ assets/
│  └─ screenshots/                     # v1/v2 演示截图与时间轴 GIF
├─ docs/
│  ├─ question-19.md                   # 题目整理、参考答案、四阶段得分点
│  └─ geomorphology-mapping.md         # 界面阶段/开关/标注 ↔ 地理得分点映射
├─ scripts/                            # v1 Sculta-Pipe 管道脚本（原始产物保留）
├─ versions/
│  └─ v1-sculta-mode/                  # v1 · Sculta Mode 静态几何原型归档
│     ├─ dafengjiang-spit-3D.html
│     ├─ dafengjiang-4-fig6b.pipe
│     ├─ screenshot-dafengjiang-spit.png
│     ├─ screenshot-dafengjiang-4-fig6b.png
│     └─ README.md
└─ README.md
```

## AI 辅助声明

- **本人（作者）负责**：拆解第 19 题设问与得分点；核对图 6b / 图 7 的海陆侧差异与冲越纹、沙脊线证据；校准“河流供沙 → 波浪塑形 → 潮流延伸”的地理逻辑；确定四阶段时间轴与选看的萎缩对比；逐轮验收模型、交互与视觉效果并做取舍。
- **LLM / Agent 辅助**：生成与修改 HTML / CSS / JavaScript 代码、连续高度场与粒子 / 箭头函数、演示截图与文档草稿。
- 地理结论与答题表述以题目材料和参考答案为准；本项目仅用于学习与教学展示。

## 版本标签建议

| 标签 | 建议指向 | 说明 |
|---|---|---|
| `v1.0-sculta-mode` | v1 Sculta Mode 归档提交 | 第一版静态几何原型（保留原始 HTML、pipe、截图） |
| `v2.0-dynamic-threejs` | v2 动态版 + 文档整理的最终提交 | 连续高度场、粒子系统、四阶段时间轴、可选萎缩对比 |

```bash
# 在对应提交上创建并推送标签（示例）
git tag -a v1.0-sculta-mode <v1 归档提交哈希> -m "v1.0 Sculta Mode: static CAD prototype"
git tag -a v2.0-dynamic-threejs HEAD -m "v2.0 Dynamic Three.js: continuous heightfield sand spit demo"
git push origin --tags
```
