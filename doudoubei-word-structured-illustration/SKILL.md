---
name: doudoubei-word-structured-illustration
description: Use when creating, editing, or reviewing 豆豆贝·单词 branded structured illustrations and information graphics for WeChat articles, parent-facing English vocabulary content, service flows, memory-method diagrams, learning-path graphics, and reusable HTML/CSS/SVG rendered PNG assets.
metadata:
  short-description: 豆豆贝·单词结构化信息图
---

# 豆豆贝·单词结构化信息图

## Core Rule

结构化内容图优先用 HTML/CSS/SVG 生成，再截图导出 PNG。不要让 AI 直接生成带中文、Logo、二维码、课程名、老师名、联系方式等精确信息的图片。

可用 AI 生成背景、氛围和非文字主视觉，但文字、Logo、二维码必须后期叠加。豆豆贝图形要“科学但不冷，陪伴但不软，高效但不焦虑”。

## Bundled Resources

- `references/brand-visual-guidelines.md`：豆豆贝·单词视觉规范摘要。涉及颜色、Logo、字体、图标语言、禁用项时先读。
- `assets/logos/doudoubei-logo.png`：豆豆贝官方 Logo PNG。输出图中需要 Logo 时从这里使用，不要重绘、变形、加阴影或改色。
- `assets/templates/structured-illustration.html`：公众号竖版结构图模板，适合记忆曲线、陪学流程、学习闭环、家长痛点对照。
- `scripts/render-illustrations.js`：用 Playwright 把模板中带 `data-export` 的画板导出为 PNG。

## Workflow

1. 判断正文中哪些信息适合图示化：科学记忆曲线、句子语境记忆、1 对 1 陪学流程、学习闭环、家长痛点、服务优势对比。
2. 将每张图压缩成一个清晰命题，最多 3-6 个关键节点；正文已经能说明的细节不要全部塞进图里。
3. 复制 `assets/templates/structured-illustration.html` 到项目 `temp/`，按文章内容改写画板。
4. 用豆豆贝品牌色和可控文字排版生成图，不直接调用 AI 生图写中文。
5. 运行渲染脚本导出 PNG，并检查是否存在文字溢出、层级混乱、颜色偏离、Logo 错误或信息过满。
6. 将 PNG 放入项目 `assets/<文章名>/`，在 Markdown 或 HTML 排版稿中插入到对应段落。

## Visual System

优先使用：

- 亮蓝 `#2F6DF6`
- 深海军蓝 `#071F55`
- 活力橙 `#FFA51E`
- 蓝灰 `#647086`
- 浅蓝背景 `#F3F7FF`
- 浅橙背景 `#FFF6E7`
- 浅边框 `#DDE7FF`
- 白底、大留白、清晰网格、圆角卡片、粗线条图标感
- 低透明度圆点、弧线、语音气泡、目标靶心、火箭、记忆曲线等辅助元素

避免：

- 低龄幼儿园卡通、促销大字报、恐吓式焦虑海报、霓虹科技风
- 一张图塞太多段落文字
- Logo 贴边、拉伸、旋转、改色、加阴影
- AI 生成的错误中文、错误 Logo、假二维码
- 绝对承诺，如“永久不忘”“保证提分”“几天必会”

## Recommended Diagram Types

- `memory-loop`：学习、复现、语境、反馈闭环，适合解释为什么背了又忘。
- `service-process`：3-6 步真人陪学流程，适合说明从诊断到复习反馈。
- `method-matrix`：四象限方法图，适合“科学记忆曲线 / 句子语境 / 真人陪学 / 高速高效”。
- `parent-comparison`：家长自己盯 vs 真人陪学，适合痛点对照。
- `learning-path`：阶段路径图，适合单词学习从不会到会用。
- `profile-cards`：3-5 类孩子/家庭画像，适合“适合哪些学生”。

## Render Command

在项目根目录中使用：

```bash
bash /path/to/doudoubei-word-structured-illustration/scripts/render-illustrations.sh temp/your-illustrations.html assets/YourArticle
```

脚本会导出页面中所有带 `data-export` 的元素：

```html
<section class="page" id="memory-loop" data-export data-filename="memory-loop.png">
```

如果是从本仓库验证，可运行 `bash scripts/validate.sh`。

## Acceptance Checklist

- 图像能在 1024px 宽公众号正文中清晰阅读。
- 单图只表达一个核心逻辑，节点数量克制。
- 中文没有溢出、压缩、遮挡或层级混乱。
- 品牌色、留白、圆角、粗线条和图标感符合 `brand-visual-guidelines.md`。
- Logo 来自 `assets/logos/doudoubei-logo.png` 官方文件，且没有被 AI 重绘。
- 文案面向家长，强调减负和方法，不制造焦虑。
- 输出 PNG 已实际打开或截图检查，不只确认脚本运行成功。
