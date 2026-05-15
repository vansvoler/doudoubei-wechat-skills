# 豆豆贝 / 渊学通微信内容 Skills

这是一个可安装的 AI Agent skills 仓库，用于公众号内容生产：

- 豆豆贝·单词结构化信息图
- 渊学通公众号 HTML 排版
- 渊学通结构化信息图

把这个仓库链接交给 AI Agent 时，请让它按下面的 **Agent Install Instructions** 执行。

## Agent Install Instructions

你是负责安装和验证本仓库 skills 的 AI Agent。目标是把 3 个 skill 安装到当前运行环境的 skill root，并确认渲染脚本可用。

### 1. Clone

```bash
git clone <REPO_URL> doudoubei-wechat-skills
cd doudoubei-wechat-skills
```

如果仓库已经存在，进入仓库目录即可。

### 2. Choose Skill Root

优先使用当前 Agent 运行时的默认 skill 目录：

| Runtime | 默认目录 |
|---|---|
| Codex | `$HOME/.codex/skills` |
| Claude Code | `$HOME/.claude/skills` |
| 其他 Agent | 使用该 Agent 文档指定的 skills 目录 |

如果目标不是 Codex，请显式传入：

```bash
SKILL_ROOT="$HOME/.claude/skills" bash scripts/install.sh
```

Codex 默认安装：

```bash
bash scripts/install.sh
```

### 3. What The Installer Does

`scripts/install.sh` 会执行：

- 安装 Node 依赖，包括 Playwright。
- 创建目标 skill root。
- 安装以下 3 个 skill 目录：
  - `doudoubei-word-structured-illustration`
  - `yuanxuetong-wechat-layout`
  - `yuanxuetong-structured-illustration`
- 若目标目录已有同名 skill，会先重命名为 `*.backup.YYYYMMDDHHMMSS`，再安装新版。
- 写入日志：`logs/install.log`

注意：`yuanxuetong-structured-illustration` 在源码中位于 `yuanxuetong-wechat-layout/yuanxuetong-structured-illustration/`，安装时会被复制到 skill root 顶层，保证 Agent 可以独立发现。

### 4. Validate

安装后必须运行：

```bash
bash scripts/validate.sh
```

验证通过时应看到类似输出：

```text
Validation passed: doudoubei=3 yuanxuetong=3
```

验证会实际导出 PNG 到：

```text
temp/validation/
```

日志写入：

```text
logs/validate.log
```

### 5. Browser Permission

验证脚本需要 Playwright 启动本机 Chrome/Chromium。若运行环境限制浏览器启动，请请求权限后重跑：

```bash
bash scripts/validate.sh
```

### 6. Use The Skills

安装完成并重启或刷新 Agent 后，可以这样调用：

```text
Use $doudoubei-word-structured-illustration to create structured illustration PNGs for this 豆豆贝 article.
```

```text
Use $yuanxuetong-wechat-layout to turn this draft into WeChat-compatible inline HTML.
```

```text
Use $yuanxuetong-structured-illustration to create VIS-compliant structured illustrations for this 渊学通 article.
```

## Repository Structure

```text
doudoubei-wechat-skills/
├── doudoubei-word-structured-illustration/
│   ├── SKILL.md
│   ├── agents/openai.yaml
│   ├── assets/
│   ├── references/
│   └── scripts/
├── yuanxuetong-wechat-layout/
│   ├── SKILL.md
│   ├── agents/openai.yaml
│   ├── assets/
│   └── yuanxuetong-structured-illustration/
│       ├── SKILL.md
│       ├── agents/openai.yaml
│       ├── assets/
│       ├── references/
│       └── scripts/
├── scripts/install.sh
├── scripts/validate.sh
└── package.json
```

## Requirements

- Node.js 18+
- npm
- Chrome / Chromium 可被 Playwright 启动

所有安装和验证入口都通过 `scripts/*.sh` 执行。
