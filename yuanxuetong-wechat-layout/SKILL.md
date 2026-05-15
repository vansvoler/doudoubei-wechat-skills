---
name: yuanxuetong-wechat-layout
description: Use when creating, editing, or reviewing 渊学通 WeChat Official Account article HTML layouts, 微信公众号排版, 微信图文样式, or copyable inline-style HTML for Yuanxuetong education brand articles.
---

# 渊学通公众号排版

## Overview

为渊学通公众号文章生成可复制到微信编辑器的 HTML 排版。重点是移动端阅读、微信兼容、品牌一致，而不是复杂网页效果。

## When To Use

Use for:

- 渊学通公众号文章 HTML 排版、微信图文样式、长文美化
- 把一篇文章改成可粘贴到公众号编辑器的 HTML
- 生成公众号首屏、分节标题、重点观点卡、案例卡、CTA 咨询区
- 审核公众号 HTML 是否符合渊学通 VIS

Do not use for:

- 独立网页、落地页、小程序页面
- 海报主视觉生图，只需要图片 Prompt 时

## Core Rules

1. 输出结构优先用 `section`、`p`、`span`，样式写成行内 `style`。
2. 不使用 JS、外链字体、复杂 CSS 选择器、浮动布局、固定定位。
3. 正文以白底为主，字号 `15-16px`，行高 `1.75-1.95`。
4. 标题系统使用深蓝 `#1E51A2`，辅助强调用蓝绿 `#26B7BC`。正文一级标题居中，正文二级标题左对齐。
5. 重点卡片用浅蓝 `#F4F8FF` + 细边框 + `KEY POINT` 小标签，正文用深灰，不用深蓝加粗，避免和标题混淆。
6. Logo、二维码、联系方式、精确中文大标题优先后期叠加；HTML 中可放占位提示。
7. 不做促销大字报、低龄培训班风格、霓虹科技风、复杂渐变和过度阴影。
8. 术语澄清、概念解释等备注信息不要做成醒目的彩色卡片；用灰色小字 + 浅灰分隔线即可。
9. 并列选项不要做成像标题的深蓝大字；用蓝绿小标签 + 普通正文说明。
10. 如果文章会嵌入公众号后台已有标题、二维码、固定引导区，可删除 HTML 内的文章主标题和文末 CTA，正文从导语直接开始。
11. 数据、录取成果、师资背景、名校资质等背书信息不要被普通正文淹没；优先在段落内用 `span` 加粗和品牌色轻量强调，不额外做大卡片。

## Brand Tokens

| 用途 | 值 |
|---|---|
| 主蓝 | `#1E51A2` |
| 蓝绿 | `#26B7BC` |
| 浅绿 | `#BEDFC2` |
| 浅蓝卡片 | `#F4F8FF` |
| 浅绿卡片 | `#F2FAF5` |
| 灰正文 | `#333333` |
| 辅助灰 | `#555555` / `#999999` |
| 鼓励红 | `#EA5457` |
| 字体 | `-apple-system,BlinkMacSystemFont,'PingFang SC','Microsoft YaHei','Source Han Sans SC',Arial,sans-serif` |

## Article Pattern

Use this section order unless the user asks otherwise:

1. 文章开头：白底居中主标题，可保留一行英文小字和蓝绿短线；默认不要做深蓝底首屏，除非用户明确要求封面式首屏。
2. 正文导语：1-3 个短段落，可接一张低权重重点句卡。
3. 正文一级标题：对应 Markdown `###`，居中排列，使用 `PART 01` + 中文标题 + 居中蓝绿短线。
4. 正文二级标题：对应 Markdown `####`，左对齐，深蓝标题 + 左侧蓝绿竖线。
5. 正文段落：每段 60-120 中文字为宜。
6. 重点观点卡：浅蓝底 + 细边框 + `KEY POINT` 小标签，正文深灰。
7. 术语说明 / 概念澄清：灰色小字 + 浅灰分隔线，避免抢视觉层级。
8. 方法 / 选项卡：白底细边框，内部选项用蓝绿小标签 + 普通正文说明。
9. 文末 CTA：深蓝底白字 + 白色二维码/咨询占位区。
10. 页脚：品牌英文或服务口径。

## Spacing And Width Rules

- 外层容器默认 `padding:26px 8px 40px`，适配公众号后台二次包裹后的实际宽度。
- 正文、标题、卡片、CTA 默认放在内层版心：`padding:0 16px; box-sizing:border-box;`，形成约 24px 的实际左右阅读边距。
- 图片区默认不跟正文等宽，使用外层通栏：`margin:20px 0 18px;`。课程图、喜报、校区图等含信息图片应优先保证可读性。
- 正文段落行高优先 `1.9`；短说明或卡片内文字可用 `1.75-1.85`。
- 正文段后默认 `12-16px`；连续短段用 `12px`，段落组结束或接标题/图片前用 `16-18px`。
- 一级标题默认 `margin:34px 0 18px`；二级标题默认 `margin:26px 0 14px`。
- 重点卡片默认 `margin:22px 0; padding:16px 18px`；图片区默认上 `20px` 下 `18px`。

## Image Layout Rules

- 单张信息图、教师团队图、校区图：通栏展示，`width:100%`，必要时 `border-radius:6px`。
- 多张同类图片不要机械竖排；先数图片数量，再按内容关系选择网格。
- 6 张同类喜报：优先 `3 列 × 2 行`。
- 8 张同类喜报：优先 `4 列 × 2 行`，不要写成 `4 列 × 4 行` 空网格。
- 公众号兼容优先用 `table` 做多图网格：`border-collapse:separate; border-spacing:6px; table-layout:fixed; margin:0 0 12px;`。
- 多图表格不要使用负边距补偿，避免左右边距不一致；外层图片区负责控制通栏，表格自身保持 `margin:0 0 12px`。
- 如果图片文字过小，减少列数优先于缩小间距；信息可读性优先于网格整齐。

## Evidence Emphasis Rules

- 适用对象：录取率、面邀率、录取总数、教师名校背景、授课年限、竞赛/加试/面试导师身份、奖项与成果等。
- 强调方式：保留在正文段落中，用 `span` 包裹关键词；不默认新增醒目彩色卡片。
- 数字型强背书可用鼓励红：`color:#EA5457; font-weight:800;`，如 `95%`、`45%`、`突破 300 名`。
- 机构资质、名校范围、师资背景可用主蓝：`color:#1E51A2; font-weight:800;`。
- 同一段内强调点控制在 2-4 个，避免整段都变色导致重点失效。
- 不用深蓝加粗替代标题层级；强调只服务于扫读识别，不改变段落结构。

## Component Recipes

### Body Wrapper

```html
<section style="max-width:680px; margin:0 auto; padding:26px 8px 40px; background:#ffffff; box-sizing:border-box; font-family:-apple-system,BlinkMacSystemFont,'PingFang SC','Microsoft YaHei','Source Han Sans SC',Arial,sans-serif; color:#333333;">
  <section style="padding:0 16px; box-sizing:border-box;">
    <!-- text / headings / cards -->
  </section>
</section>
```

### Full Width Image

用于课程图、成果图、校区图等需要保证可读性的图片。放在正文内层版心之外。

```html
<section style="margin:20px 0 18px;">
  <img src="IMAGE_URL" alt="图片说明" style="display:block; width:100%; max-width:100%; height:auto; margin:0 auto; border:0; border-radius:6px;">
</section>
```

### Multi Image Grid

用于喜报、案例截图、环境图等同类多图。根据数量调整列数，以下为 8 张图的 `4 × 2` 示例。

```html
<section style="margin:20px 0 18px;">
  <table style="width:100%; border-collapse:separate; border-spacing:6px; table-layout:fixed; margin:0 0 12px;">
    <tr>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_1" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_2" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_3" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_4" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
    </tr>
    <tr>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_5" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_6" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_7" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
      <td style="width:25%; padding:0; vertical-align:top;"><img src="IMAGE_8" alt="喜报" style="display:block; width:100%; max-width:100%; height:auto; margin:0; border:0; border-radius:6px;"></td>
    </tr>
  </table>
</section>
```

### Article Title

```html
<section style="margin:0 0 28px; padding:0; text-align:center; box-sizing:border-box;">
  <p style="margin:0 0 10px; font-size:12px; line-height:1.4; color:#26B7BC; font-weight:700; letter-spacing:1.5px;">YUANXUETONG · ARTICLE TYPE</p>
  <h1 style="margin:0; padding:0; font-size:25px; line-height:1.45; color:#1E51A2; font-weight:800; letter-spacing:0;">文章主标题</h1>
  <section style="width:48px; height:3px; margin:16px auto 0; background:#26B7BC;"></section>
</section>
```

### Primary Section Heading

用于 Markdown `###` 标题。

```html
<section style="margin:34px 0 18px;">
  <p style="margin:0 0 8px; font-size:13px; line-height:1.3; color:#26B7BC; font-weight:700; letter-spacing:1px; text-align:center;">PART 01</p>
  <h2 style="margin:0; padding:0; font-size:21px; line-height:1.45; color:#1E51A2; font-weight:800; letter-spacing:0; text-align:center;">正文一级标题</h2>
  <section style="width:42px; height:3px; margin:12px auto 0; background:#26B7BC;"></section>
</section>
```

### Secondary Section Heading

用于 Markdown `####` 标题。

```html
<section style="margin:26px 0 14px; padding:0 0 0 12px; border-left:4px solid #26B7BC; box-sizing:border-box;">
  <h3 style="margin:0; padding:0; font-size:18px; line-height:1.55; color:#1E51A2; font-weight:800; text-align:left; letter-spacing:0;">正文二级标题</h3>
</section>
```

### Key Point Card

```html
<section style="margin:22px 0; padding:16px 18px; background:#F4F8FF; border:1px solid #DDE7F5; border-radius:6px; box-sizing:border-box;">
  <p style="margin:0 0 6px; font-size:12px; line-height:1.3; color:#26B7BC; font-weight:700; letter-spacing:1px;">KEY POINT</p>
  <p style="margin:0; font-size:15px; line-height:1.85; color:#333333; font-weight:500;">重点观点正文。</p>
</section>
```

### Note Text

用于 IA / CAS 关系、术语定义、口径说明等低权重信息。

```html
<section style="margin:14px 0 18px; padding:10px 0 0; border-top:1px solid #DCDDDD; box-sizing:border-box;">
  <p style="margin:0; font-size:13px; line-height:1.75; color:#727171;">说明：这里放术语澄清或概念解释。</p>
</section>
```

### Option Tag Card

用于一对一 / 小班、线上 / 线下等并列选项。

```html
<section style="margin:0 0 12px; padding:14px 16px; border:1px solid #DDE7F5; background:#ffffff; border-radius:6px; box-sizing:border-box;">
  <p style="margin:0; font-size:15px; line-height:1.85; color:#333333;">
    <span style="display:inline-block; margin:0 8px 0 0; padding:2px 8px; background:#EAF8F8; color:#26B7BC; font-size:13px; line-height:1.6; font-weight:700; border-radius:3px;">选项标签</span>
    选项说明文字。
  </p>
</section>
```

### CTA Block

```html
<section style="margin:34px 0 0; padding:22px 20px; background:#1E51A2; color:#ffffff; box-sizing:border-box;">
  <p style="margin:0 0 8px; font-size:18px; line-height:1.5; font-weight:800; color:#ffffff;">行动引导标题</p>
  <p style="margin:0 0 16px; font-size:15px; line-height:1.8; color:#EAF2FF;">行动引导说明。</p>
  <section style="margin:0; padding:14px 16px; background:#ffffff; color:#1E51A2; box-sizing:border-box;">
    <p style="margin:0; font-size:15px; line-height:1.75; font-weight:700;">此处放置咨询二维码 / 顾问微信 / 官方账号信息</p>
  </section>
</section>
```

## Template

For a full working demo, copy or adapt `assets/wechat-article-demo.html`. If the user asks to create a reusable article, save it as `.html` near the relevant project/resource note.

## Delivery Checklist

- HTML can be copied without external CSS/JS.
- Mobile reading width and spacing are comfortable.
- Brand colors match 渊学通 VIS.
- No AI-generated Logo, QR code, or乱码中文.
- Paragraphs are short enough for WeChat mobile reading.
- CTA area is clear but not salesy.
