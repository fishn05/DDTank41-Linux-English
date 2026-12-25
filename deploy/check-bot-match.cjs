// Run against the disposable local QA stack. Requires Playwright and Chromium.
// Set NODE_PATH if Playwright is installed outside this checkout.
const { chromium } = require('playwright');
const fs = require('node:fs');
const path = require('node:path');

(async () => {
  const base = process.env.DDTANK_QA_BASE || 'http://127.0.0.1:16400';
  const output = process.env.DDTANK_QA_OUTPUT || '/tmp/ddtank-match-check';
  fs.mkdirSync(output, { recursive: true });
  const browser = await chromium.launch({ args: ['--mute-audio', '--enable-unsafe-swiftshader', '--disable-dev-shm-usage', '--use-angle=swiftshader'] });
  try {
    const context = await browser.newContext({ viewport: { width: 1520, height: 960 } });
    const page = await context.newPage();
    // This test fetches visual game resources only. Existing local audio.swf
    // remains part of the supplied client, while external music stays silent.
    await page.route('**/resource/**', route => {
      const resource = new URL(route.request().url()).pathname.toLowerCase();
      if (resource.startsWith('/resource/image/') || resource === '/resource/flash/characterdefine.xml') return route.continue();
      return route.fulfill({ status: 404, body: '' });
    });
    const missing = new Set();
    page.on('response', response => {
      if (response.status() === 404) {
        const file = new URL(response.url()).pathname;
        missing.add(file);
        console.log('MISSING', file);
      }
    });
    page.on('console', message => { if (/Match loading timed out|completed false|LoadBombManager/.test(message.text())) console.log('FLASH', message.text()); });
    page.on('pageerror', error => console.log('BROWSER ERROR', error.message));
    const shot = async name => {
      await page.screenshot({ path: path.join(output, name + '.png'), clip: { x: 260, y: 180, width: 1000, height: 600 } });
    };
    const click = async (x, y, wait = 400) => {
      await page.mouse.click(x, y);
      await page.waitForTimeout(wait);
    };
    const user = process.env.DDTANK_QA_USER || 'qa' + Date.now().toString().slice(-8);
    const password = process.env.DDTANK_QA_PASSWORD || 'LocalQaTest12345';
    const login = async () => {
      await page.goto(base + '/index.htm');
      await page.fill('#username', user);
      await page.fill('#password', password);
      await page.click('#login input[type=submit]');
    };
    if (!process.env.DDTANK_QA_USER) {
      const result = await context.request.post(base + '/auth/register.ashx', { form: { username: user, password } });
      if ((await result.text()).trim() !== 'ok') throw Error('Could not create disposable QA account');
      await login();
      await page.waitForTimeout(15000);
      await click(850, 580);
      await click(810, 647);
      await page.keyboard.press('Control+A');
      await page.keyboard.type('Hero' + user.slice(-7));
      await click(865, 740, 8000);
      // Complete initialization if the legacy registration flow has not done so.
      const registration = await context.request.get(base + '/Request/VisualizeRegister.ashx', {
        params: { Name: user, Pass: password, NickName: 'Hero' + user.slice(-7), Sex: 'false', OldPlayer: 'true' }
      });
      console.log('QA character initialization', registration.status());
    }
    console.log('QA account', user);
    await login();
    await page.waitForTimeout(30000);
    await shot('lobby');
    // Dismiss the Ruffle software-rendering notice and the two game notices.
    await click(1082, 278);
    await click(1210, 202);
    await click(1082, 278);
    await click(1022, 254);
    const scenario = process.env.DDTANK_QA_SCENARIO || 'bot';
    if (scenario === 'bot') {
      await click(745, 415, 5000);
      await shot('room-list');
      await click(970, 680);
      await click(711, 370);
      await page.keyboard.press('Control+A');
      await page.keyboard.type('QA Room');
      await click(640, 656, 5000);
      await shot('room');
      await click(1200, 680, 12000);
      await shot('match-loading');
      await page.waitForTimeout(25000);
      await shot('match');
    } else if (scenario === 'dungeon' || scenario === 'dungeon-selector') {
      await click(1080, 590, 5000);
      await shot('dungeon-list');
      await click(970, 680);
      await click(711, 370);
      await page.keyboard.press('Control+A');
      await page.keyboard.type('QA Dungeon');
      await click(640, 656, 4000);
      await shot('dungeon-room');
      await click(860, 420, 3000);
      await shot('dungeon-selector');
      if (scenario === 'dungeon') {
        await click(545, 535, 1500);
        await click(640, 684);
        await click(752, 742, 2000);
        await click(1200, 680, 2000);
        await shot('dungeon-entry-warning');
        await click(640, 513, 18000);
        await shot('dungeon-loading');
        await page.waitForTimeout(10000);
        await shot('dungeon-battle');
      }
    } else if (scenario !== 'lobby') {
      throw Error('Unknown QA scenario: ' + scenario);
    }
    fs.writeFileSync(path.join(output, 'missing.json'), JSON.stringify([...missing], null, 2));
    console.log('Screenshots saved to', output);
    if (process.env.DDTANK_QA_INTERACTIVE === '1') {
      console.log('READY');
      const readline = require('node:readline');
      for await (const line of readline.createInterface({ input: process.stdin })) {
        if (!line.trim()) continue;
        try {
          const command = JSON.parse(line);
          if (command.login) await login();
          if (command.click) await page.mouse.click(...command.click);
          if (command.key) await page.keyboard.press(command.key);
          if (command.down) await page.keyboard.down(command.down);
          if (command.up) await page.keyboard.up(command.up);
          if (command.text) await page.keyboard.type(command.text);
          if (command.wait) await page.waitForTimeout(command.wait);
          if (command.shot) await shot(path.basename(command.shot));
          if (command.exit) break;
          console.log('DONE');
        } catch (error) { console.log('COMMAND ERROR', error.message); }
      }
    }
  } finally { await browser.close(); }
})().catch(error => { console.error(error.message); process.exitCode = 1; });
