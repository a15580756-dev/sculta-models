# v1 · Sculta Mode（静态 CAD 柱体原型）

这是大风江沙嘴 3D 演示的第一版，已按“Sculta Mode”命名归档保留，请勿覆盖。

## 文件清单

| 文件 | 说明 |
|---|---|
| `dafengjiang-spit-3D.html` | v1 单文件互动页（内嵌 5 个 Sculta GLB，自包含，可双击直接打开） |
| `dafengjiang-4-fig6b.pipe` | v1 第 4 阶段“图6b 精读”的 Sculta-Pipe 管道脚本 |
| `screenshot-dafengjiang-spit.png` | v1 主模型（三力合一带箭头）渲染截图 |
| `screenshot-dafengjiang-4-fig6b.png` | v1 成熟沙嘴（A/B 采样点、冲蚀纹、沙脊线）渲染截图 |

## 特点与定位

- 几何由 Sculta 0.4.7 生成的 **静态 CAD 式柱体 / 分区** 模型拼合而成（GLB 嵌入页面）。
- 能准确表达图 6b 的采样点 A1–A6 / B1–B6、沙脊线、冲蚀纹、河口与分区空间分布。
- 交互为：切换 5 个静态阶段、旋转 / 缩放观察、显示对应答案句。
- **局限**：没有连续高度场，也没有“从河口到成熟沙嘴”的连续时间演化，海浪、潮流与泥沙是静态箭头/贴图，不是连续动画。

## 如何打开

双击 `dafengjiang-spit-3D.html` 即可（不依赖网络、无 CDN）。

v2 动态演化版位于工作区主目录：`models/dafengjiang-spit-3D.html`（或根目录 `index.html`）。
