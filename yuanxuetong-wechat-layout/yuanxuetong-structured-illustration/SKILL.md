---
name: yuanxuetong-structured-illustration
description: Use when creating, editing, or reviewing 渊学通 branded structured illustrations and information graphics for WeChat articles, product pages, presentations, posters, or social content. Covers VIS-compliant course maps, service flows, timelines, matrices, student profiles, product system diagrams, and reusable HTML/CSS/SVG rendered PNG assets with official logos and brand visual rules.
metadata:
  short-description: 渊学通 VIS 合规结构化插图
---

# 渊学通结构化插图

## Core Rule

结构化内容图优先用 HTML/CSS/SVG 生成，再截图导出 PNG。不要让 AI 直接生成带中文、Logo、二维码、课程名、教师名、联系方式等精确信息的图片。

可用 AI 生成背景、氛围和非文字主视觉，但文字、Logo、二维码必须后期叠加。

## Bundled Resources

- `references/brand-visual-guidelines.md`：渊学通 VI / AI 设计规范摘要。涉及颜色、Logo、字体、辅助图形、禁用项时先读。
- `assets/logos/`：官方 Logo PNG。输出图中需要 Logo 时从这里使用，不要重绘、变形、加阴影或改色。
- `assets/templates/structured-illustration.html`：公众号竖版结构图模板，适合课程体系、服务流程、路径图、画像图。
- `scripts/render-illustrations.js`：用 Playwright 把模板中带 `data-export` 的画板导出为 PNG。

## Workflow

1. 判断正文中哪些信息适合图示化：课程体系、服务流程、学习路径、产品矩阵、适合人群、优势对比、方法框架。
2. 将每张图压缩成一个清晰命题，最多 3-7 个关键节点；正文已经能说明的细节不要全部塞进图里。
3. 复制 `assets/templates/structured-illustration.html` 到项目 `temp/`，按文章内容改写画板。
4. 用官方品牌色和可控文字排版生成图，不直接调用 AI 生图写中文。
5. 运行渲染脚本导出 PNG，并检查是否存在文字溢出、层级混乱、颜色偏离、Logo 错误或信息过满。
6. 将 PNG 放入项目 `assets/<文章名>/`，在 Markdown 或 HTML 排版稿中插入到对应段落。

## Visual System

优先使用：

- 主蓝 `#1E51A2`
- 蓝绿 `#26B7BC`
- 浅绿 `#BEDFC2`
- 辅助蓝 `#6F94CD`
- 浅蓝 `#C7D9F0`
- 深灰 `#727171`
- 浅灰 `#DCDDDD`
- 鼓励红 `#EA5457` 仅作少量情绪点
- 白底、大留白、清晰网格、现代无衬线字体
- 低透明度 `Yes!` / 手写字母纹样作为辅助底纹

避免：

- 卡通低龄插画、促销大字报、霓虹赛博朋克、暗黑科技、彩虹渐变
- 一张图塞太多段落文字
- Logo 贴边、拉伸、旋转、改色、加阴影
- AI 生成的错误中文、错误 Logo、假二维码

## Recommended Diagram Types

- `course-map`：中心课程 + 周围模块，适合“六大学科组 + 核心要求”。
- `timeline`：横向或纵向阶段路径，适合“学习规划 / 备考阶段 / 服务推进”。
- `process`：3-7 步流程，适合“一对一服务流程 / 咨询到反馈闭环”。
- `matrix`：二维分组，适合“产品体系 / 服务模块 / 学生需求匹配”。
- `profile-cards`：3-5 类人群画像，适合“适合哪些学生”。
- `comparison`：少量对比项，适合“我们如何不同 / 方法优势”。

## Render Command

在项目根目录中使用：

```bash
bash /path/to/yuanxuetong-structured-illustration/scripts/render-illustrations.sh temp/your-illustrations.html assets/YourArticle
```

脚本会导出页面中所有带 `data-export` 的元素：

```html
<section class="page" id="course-map" data-export data-filename="course-map.png">
```

如果本机 Playwright 只能通过 Codex 全局路径加载，脚本会自动 fallback 到常见全局 Playwright 路径。
如果是从本仓库验证，可运行 `bash scripts/validate.sh`。

## Acceptance Checklist

- 图像能在 1024px 宽公众号正文中清晰阅读。
- 单图只表达一个核心逻辑，节点数量克制。
- 中文没有溢出、压缩、遮挡或层级混乱。
- 品牌色、留白、网格、辅助纹样符合 `brand-visual-guidelines.md`。
- Logo 来自 `assets/logos/` 官方文件，且没有被 AI 重绘。
- 输出 PNG 已实际打开或截图检查，不只确认脚本运行成功。
