#!/usr/bin/env node

const fs = require("fs");
const path = require("path");
const os = require("os");
const { execFileSync } = require("child_process");
const { pathToFileURL } = require("url");

function readGlobalNodeModuleRoots() {
  const roots = [
    path.join(os.homedir(), ".npm-global/lib/node_modules"),
    "/opt/homebrew/lib/node_modules",
    "/usr/local/lib/node_modules",
  ];

  try {
    roots.unshift(execFileSync("npm", ["root", "-g"], { encoding: "utf8" }).trim());
  } catch (error) {
    // 无 npm 全局目录时继续尝试本地依赖与常见路径。
  }

  return [...new Set(roots.filter(Boolean))];
}

function loadPlaywright() {
  const configuredPath = process.env.PLAYWRIGHT_NODE_PATH;
  const globalCandidates = readGlobalNodeModuleRoots().flatMap((root) => [
    path.join(root, "playwright"),
    path.join(root, "@playwright/cli/node_modules/playwright"),
  ]);

  const candidates = [
    "playwright",
    ...(configuredPath ? [configuredPath] : []),
    ...globalCandidates,
  ];

  const errors = [];
  try {
    return require(candidates[0]);
  } catch (error) {
    errors.push(`${candidates[0]}: ${error.message}`);
  }

  for (const candidate of candidates.slice(1)) {
    if (!fs.existsSync(candidate)) continue;
    try {
      return require(candidate);
    } catch (error) {
      errors.push(`${candidate}: ${error.message}`);
    }
  }

  throw new Error(`Unable to load Playwright.\n${errors.join("\n")}`);
}

function usage() {
  console.error("Usage: node render-illustrations.js <html-file> <output-dir> [width=1200] [height=1700] [scale=2]");
  process.exit(1);
}

function readPositiveNumber(value, fallback, label) {
  const number = Number(value || fallback);
  if (Number.isFinite(number) && number > 0) return number;
  throw new Error(`${label} must be a positive number.`);
}

async function launchBrowser(chromium) {
  try {
    return await chromium.launch({ headless: true });
  } catch (error) {
    const chromePath = "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome";
    if (!fs.existsSync(chromePath)) throw error;
    return chromium.launch({
      headless: true,
      executablePath: chromePath,
    });
  }
}

const [htmlFile, outputDir, widthArg, heightArg, scaleArg] = process.argv.slice(2);
if (!htmlFile || !outputDir) usage();

const htmlPath = path.resolve(process.cwd(), htmlFile);
const outPath = path.resolve(process.cwd(), outputDir);
const width = readPositiveNumber(widthArg, 1200, "width");
const height = readPositiveNumber(heightArg, 1700, "height");
const scale = readPositiveNumber(scaleArg, 2, "scale");

if (!fs.existsSync(htmlPath)) {
  console.error(`HTML file not found: ${htmlPath}`);
  process.exit(1);
}

fs.mkdirSync(outPath, { recursive: true });

(async () => {
  const { chromium } = loadPlaywright();
  const browser = await launchBrowser(chromium);
  const page = await browser.newPage({
    viewport: { width, height },
    deviceScaleFactor: scale,
  });

  await page.goto(pathToFileURL(htmlPath).href);
  await page.evaluate(() => document.fonts && document.fonts.ready);

  const exports = page.locator("[data-export]");
  const count = await exports.count();

  if (count === 0) {
    await browser.close();
    console.error("No [data-export] elements found.");
    process.exit(1);
  }

  for (let index = 0; index < count; index += 1) {
    const element = exports.nth(index);
    const filename = await element.evaluate((node, fallbackIndex) => {
      const explicitName = node.getAttribute("data-filename");
      if (explicitName) return explicitName;
      if (node.id) return `${node.id}.png`;
      return `illustration-${String(fallbackIndex + 1).padStart(2, "0")}.png`;
    }, index);

    const target = path.join(outPath, filename);
    await element.screenshot({
      path: target,
      animations: "disabled",
    });
    console.log(target);
  }

  await browser.close();
})().catch((error) => {
  console.error(error);
  process.exit(1);
});
