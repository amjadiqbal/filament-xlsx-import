// node shot.cjs <variant> <out.png> <width> <height>   (CSS size; rendered at 2x unless SCALE is set)
const { chromium } = require(process.env.PLAYWRIGHT_CORE);
const path = require('path');
const [, , v, out, w, h] = process.argv;
(async () => {
  const b = await chromium.launch({ channel: 'chrome', headless: true });
  const p = await b.newPage({ viewport: { width: +w, height: +h }, deviceScaleFactor: +(process.env.SCALE || 2) });
  await p.goto('file://' + path.resolve(__dirname, 'art.html') + '?v=' + v);
  await p.waitForFunction(() => document.body.dataset.ready === '1');
  await p.evaluate(() => document.fonts.ready);
  await p.waitForTimeout(300);
  await p.screenshot({ path: out });
  await b.close();
})();
