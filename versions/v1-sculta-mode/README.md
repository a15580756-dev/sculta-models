# v1 · Sculta Mode（静态 CAD 柱体原型）

> 第一版大风江沙嘴 3D 演示，正式命名为 **Sculta Mode**，作为静态几何原型原样归档保留，不覆盖、不删除。

## 定位

**v1 是 Sculta Mode 静态几何原型，用于验证图 6b 的采样点 / 分区空间关系，但无法表达时间演化。**

- 几何由 Sculta 0.4.7 生成的 **静态 CAD 式柱体 / 分区** 模型拼合而成（5 个 GLB 内嵌在 HTML 中）。
- 用于验证图 6b 的采样点 A1–A6 / B1–B6、沙脊线、冲越纹（波浪越顶冲刷沟槽）、河口与尾部 / 中部 / 顶部分区。
- 交互仅支持：切换 5 个静态阶段、旋转 / 缩放观察、显示对应答案句。
- **局限**：没有连续高度场，也没有“从河口沉积到成熟沙嘴”的连续时间演化；海浪、沿岸流、潮流与泥沙为静态箭头 / 几何，不是连续动画。

## 文件清单

| 文件 | 说明 |
|---|---|
| `dafengjiang-spit-3D.html` | v1 单文件互动页（内嵌 5 个 Sculta GLB，自包含，可双击直接打开） |
| `dafengjiang-4-fig6b.pipe` | v1 第 4 阶段“图 6b 精读”的 Sculta-Pipe 管道脚本（原始产物） |
| `screenshot-dafengjiang-spit.png` | v1 主模型（三力合一带箭头）渲染截图 |
| `screenshot-dafengjiang-4-fig6b.png` | v1 成熟沙嘴（A/B 采样点、冲越纹、沙脊线）渲染截图 |

## 与 v2 的关系

| | v1 · Sculta Mode（本目录） | v2 · Dynamic Three.js（主展示版） |
|---|---|---|
| 入口 | `versions/v1-sculta-mode/dafengjiang-spit-3D.html` | 仓库根目录 `index.html` |
| 几何 | Sculta 静态 GLB / CAD 分区 | Three.js `PlaneGeometry` 连续高度场 |
| 时间演化 | 无（5 个静态阶段切换） | 有（`heightAt(x,z,t)` + 时间轴连续生长） |
| 动态元素 | 静态箭头 | 河流泥沙粒子、西南浪、沿岸流、涨潮 / 落潮箭头、海面波动 |

## 如何打开

- 直接双击 `dafengjiang-spit-3D.html`（不依赖网络、无 CDN、无本地绝对路径）。
- 或从 v2 页面右上角“查看 v1 · Sculta Mode 归档”进入。
- v2 主展示版位于仓库根目录 `index.html` 与 `models/dafengjiang-spit-3D.html`。
