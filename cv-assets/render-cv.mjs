import { spawn } from 'node:child_process';
import fs from 'node:fs/promises';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const assets = path.dirname(fileURLToPath(import.meta.url));
const root = path.dirname(assets);
const stem = 'CV-Sabit-Al-Hasan-Ecommerce-Digital-Marketing';
const pdfOnly = process.argv.includes('--pdf-only');
const browser = process.env.CV_BROWSER || 'C:/Program Files (x86)/Microsoft/Edge/Application/msedge.exe';
const profile = await fs.mkdtemp(path.join(os.tmpdir(), 'cv-export-'));
const port = 9600 + Math.floor(Math.random() * 300);
const processHandle = spawn(browser, [
  '--headless=new', `--remote-debugging-port=${port}`, `--user-data-dir=${profile}`,
  '--no-first-run', '--no-default-browser-check', '--disable-extensions',
  '--disable-background-networking', '--disable-gpu', '--allow-file-access-from-files', 'about:blank',
], { windowsHide: true, stdio: 'ignore' });
const sleep = ms => new Promise(resolve => setTimeout(resolve, ms));
let socket;
let serial = 0;
const pending = new Map();
const report = { viewports: [] };

try {
  console.log(pdfOnly ? 'Exporting updated CV PDF.' : 'Starting local CV export and layout checks.');
  let targets;
  for (let attempt = 0; attempt < 25; attempt++) {
    try {
      const response = await fetch(`http://127.0.0.1:${port}/json`, { signal: AbortSignal.timeout(1000) });
      targets = await response.json();
      if (targets.some(target => target.type === 'page')) break;
    } catch {}
    await sleep(250);
  }
  if (!targets?.some(target => target.type === 'page')) throw new Error('Headless browser did not start.');
  socket = new WebSocket(targets.find(target => target.type === 'page').webSocketDebuggerUrl);
  await new Promise((resolve, reject) => { socket.onopen = resolve; socket.onerror = reject; });
  socket.onmessage = event => {
    const message = JSON.parse(event.data);
    const request = pending.get(message.id);
    if (!request) return;
    pending.delete(message.id);
    clearTimeout(request.timer);
    if (message.error) request.reject(new Error(JSON.stringify(message.error)));
    else request.resolve(message.result);
  };
  const cdp = (method, params = {}) => new Promise((resolve, reject) => {
    const id = ++serial;
    const timer = setTimeout(() => { pending.delete(id); reject(new Error(`Timed out: ${method}`)); }, 20000);
    pending.set(id, { resolve, reject, timer });
    socket.send(JSON.stringify({ id, method, params }));
  });
  const evaluate = async expression => {
    const response = await cdp('Runtime.evaluate', { expression, awaitPromise: true, returnByValue: true });
    if (response.exceptionDetails) throw new Error(JSON.stringify(response.exceptionDetails));
    return response.result.value;
  };
  await cdp('Page.enable');
  await cdp('Runtime.enable');
  await cdp('Emulation.setDeviceMetricsOverride', { width: 1440, height: 1250, deviceScaleFactor: 1, mobile: false });
  await cdp('Page.navigate', { url: pathToFileURL(path.join(root, `${stem}.html`)).href });
  for (let attempt = 0; attempt < 60; attempt++) {
    if (await evaluate('document.readyState === "complete" && document.images.length > 0 && [...document.images].every(image => image.complete && image.naturalWidth > 0)')) break;
    await sleep(100);
  }
  await evaluate('document.fonts.ready.then(() => true)');

  for (const width of pdfOnly ? [] : [1440, 390, 320]) {
    await cdp('Emulation.setDeviceMetricsOverride', { width, height: 1250, deviceScaleFactor: 1, mobile: false });
    await sleep(100);
    const layout = await evaluate(`(() => {
      const outside = [...document.querySelectorAll('aside, main, h1, h2, h3, p, li, img, .contact')]
        .filter(element => { const box = element.getBoundingClientRect(); return box.left < -1 || box.right > innerWidth + 1; })
        .map(element => element.tagName + '.' + element.className);
      return { width: innerWidth, overflow: document.documentElement.scrollWidth > innerWidth, outside,
        photoLoaded: document.querySelector('.photo').naturalWidth > 0, textCharacters: document.body.innerText.length };
    })()`);
    report.viewports.push(layout);
    const metrics = await cdp('Page.getLayoutMetrics');
    const screenshot = await cdp('Page.captureScreenshot', {
      format: 'png', captureBeyondViewport: true,
      clip: { x: 0, y: 0, width, height: Math.ceil(metrics.cssContentSize.height), scale: 1 },
    });
    await fs.writeFile(path.join(assets, `cv-preview-${width}.png`), Buffer.from(screenshot.data, 'base64'));
  }

  await cdp('Emulation.setDeviceMetricsOverride', { width: 1440, height: 1250, deviceScaleFactor: 1, mobile: false });
  await cdp('Emulation.setEmulatedMedia', { media: 'print' });
  report.print = await evaluate(`(() => {
    const box = document.querySelector('.cv').getBoundingClientRect();
    const sections = [...document.querySelectorAll('main section')].map(element => ({
      heading: element.querySelector('h2').innerText, bottom: element.getBoundingClientRect().bottom,
    }));
    return { width: box.width, height: box.height, sections };
  })()`);
  const result = await cdp('Page.printToPDF', { preferCSSPageSize: true, printBackground: true, displayHeaderFooter: false });
  const pdf = Buffer.from(result.data, 'base64');
  report.pdfPages = [...pdf.toString('latin1').matchAll(/\/Type\s*\/Page\b/g)].length;
  report.pdfBytes = pdf.length;
  await fs.writeFile(path.join(assets, 'cv-preview.pdf'), pdf);
  await fs.writeFile(path.join(assets, 'cv-verification.json'), JSON.stringify(report, null, 2) + '\n');
  console.log(JSON.stringify(report, null, 2));
  if (report.pdfPages !== 1) throw new Error(`Expected one A4 page, found ${report.pdfPages}. Original PDF not replaced.`);
  if (report.viewports.some(view => view.overflow || view.outside.length || !view.photoLoaded)) {
    throw new Error('Layout check failed. Original PDF not replaced.');
  }
  await fs.copyFile(path.join(assets, 'cv-preview.pdf'), path.join(root, `${stem}.pdf`));
} finally {
  if (socket?.readyState === 1) {
    socket.send(JSON.stringify({ id: ++serial, method: 'Browser.close' }));
    await sleep(400);
    socket.close();
  }
  processHandle.kill();
  for (const request of pending.values()) clearTimeout(request.timer);
  if (path.dirname(path.resolve(profile)) === path.resolve(os.tmpdir()) && path.basename(profile).startsWith('cv-export-')) {
    await fs.rm(profile, { recursive: true, force: true }).catch(() => {});
  }
}
