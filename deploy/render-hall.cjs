// Run from the repository root with Playwright and Chromium installed.
// Replace only the twelve label resources in the 4.1 lobby. Preserve sprite
// bounds, hit targets, visibility logic, and every unrelated SWF tag.
const { chromium } = require('playwright');
const fs = require('node:fs');
const zlib = require('node:zlib');
const assert = require('node:assert/strict');

const file = 'Source Flash/FlashSV1/ui/vietnam/swf/hall.swf';
const labels = new Map([
  [18, 'Guild'], [21, 'Hot Springs'], [24, 'Rankings'],
  [27, 'Training'], [30, 'Forge'], [33, 'Friends'],
  [36, 'Mentor Hall'], [39, 'Expedition'], [42, 'Auction'],
  [45, 'Shop'], [48, 'Game Room'], [51, 'Wedding Chapel']
]);

function typeset({ width, height, label }) {
  const canvas = document.createElement('canvas');
  canvas.width = width;
  canvas.height = height;
  const ctx = canvas.getContext('2d');
  ctx.textAlign = 'center';
  ctx.textBaseline = 'middle';
  ctx.lineJoin = 'round';
  let size = 24;
  do {
    ctx.font = 'bold ' + size-- + 'px "DejaVu Sans", sans-serif';
  } while (ctx.measureText(label).width > width - 14);
  // Leave room for the first-purchase and farm buttons on the right.
  const x = label === "Expedition" ? 7 + ctx.measureText(label).width / 2 : width / 2;
  const y = height / 2 + (label === "Mentor Hall" ? 7 : 1);
  for (const [color, thickness] of [['#fff0c1', 10], ['#593204', 7]]) {
    ctx.strokeStyle = color;
    ctx.lineWidth = thickness;
    ctx.strokeText(label, x, y);
  }
  ctx.fillStyle = '#fffdf1';
  ctx.fillText(label, x, y);
  // Lossless2 format 5 stores premultiplied ARGB.
  const pixels = ctx.getImageData(0, 0, width, height).data;
  for (let i = 0; i < pixels.length; i += 4) {
    const a = pixels[i + 3];
    for (let j = 3; j > 0; j--) pixels[i+j] = pixels[i+j-1] * a / 255;
    pixels[i] = a;
  }
  return btoa(String.fromCharCode(...pixels));
}

async function render(page) {
  const input = fs.readFileSync(file);
  assert.equal(input.toString('ascii', 0, 3), 'CWS');
  const body = zlib.inflateSync(input.subarray(8));
  let pos = Math.ceil((5 + 4 * (body[0] >> 3)) / 8) + 4;
  const parts = [body.subarray(0, pos)];
  while (pos < body.length) {
    const tag = body.readUInt16LE(pos);
    const long = (tag & 63) === 63;
    const start = pos + (long ? 6 : 2);
    const end = start + (long ? body.readUInt32LE(pos + 2) : tag & 63);
    assert(end <= body.length);
    const id = tag >> 6 === 36 && body.readUInt16LE(start);
    if (labels.has(id)) {
      assert(long && body[start + 2] === 5);
      const width = body.readUInt16LE(start + 3);
      const height = body.readUInt16LE(start + 5);
      const data = await page.evaluate(typeset, { width, height, label: labels.get(id) });
      const packed = zlib.deflateSync(Buffer.from(data, 'base64'));
      body.writeUInt32LE(7 + packed.length, pos + 2);
      parts.push(body.subarray(pos, start + 7), packed);
      labels.delete(id);
    } else {
      parts.push(body.subarray(pos, end));
    }
    pos = end;
  }
  assert.equal(labels.size, 0);
  const output = Buffer.concat(parts);
  input.writeUInt32LE(output.length + 8, 4);
  fs.writeFileSync(file, Buffer.concat([input.subarray(0, 8), zlib.deflateSync(output)]));
}

(async () => {
  const browser = await chromium.launch();
  try {
    await render(await browser.newPage());
  } finally {
    await browser.close();
  }
})();
