---
name: hotspot-scan
description: 找热点：代码体量、变更频率、复杂度、作者集中度，输出 hotspot 清单并可导出 CodeCharta。
---

# hotspot-scan

## 步骤

1. `python scripts/hotspots.py --since 180 --top 40 --out research/03_hotspots.md --csv research/03_hotspots.csv`
   （churn × 行数 × 作者数 综合评分）。
2. 可选 CodeCharta：`npm i -g codecharta-analysis`，`ccsh gitlogparser`/`sonarimport` 等导出 cc.json，
   在 codecharta.com 网页可视化；结果截图放 research/03_hotspots/。
3. 对 Top 15 热点各写一行：为什么热（功能迭代/重构/缺陷）、关联 PR/issue、是否有测试。
   用 `git log --follow -n 20 <file>` 与 `git log -S"<symbol>"` 取证。
4. 产出“应深读清单”（≤5 个）与“可忽略清单”，写入 03_hotspots.md 末尾。
