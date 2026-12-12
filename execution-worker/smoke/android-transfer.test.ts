import assert from 'node:assert/strict';
import { mkdir, mkdtemp, stat } from 'node:fs/promises';
import { join, resolve } from 'node:path';
import { test } from 'node:test';
import { remote } from 'webdriverio';

const apk = process.env.TAPTEST_ANDROID_APK;
const serial = process.env.TAPTEST_ANDROID_SERIAL;
assert.ok(apk, 'Set TAPTEST_ANDROID_APK to the path of the Appium-enabled APK.');
assert.ok(serial, 'Set TAPTEST_ANDROID_SERIAL to an emulator ID.');
assert.match(serial, /^emulator-\d+$/, 'Use an Android emulator for the demo.');

const apkPath = resolve(apk);
assert.ok((await stat(apkPath)).isFile(), 'TAPTEST_ANDROID_APK must point to a file.');

const capabilities = {
  platformName: 'Android',
  'appium:automationName': 'FlutterIntegration',
  'appium:app': apkPath,
  'appium:udid': serial,
  'appium:flutterServerLaunchTimeout': 30_000,
};

const artifacts = resolve('artifacts');
await mkdir(artifacts, { recursive: true });
const runDirectory = await mkdtemp(join(artifacts, 'android-transfer-'));

const scenarios = [
  {
    criterion: 'TRANSFER-01',
    title: 'completes a valid transfer',
    amount: '20.50',
    expectedStatus: 'Transfer complete',
    expectedBalance: '$229.50',
  },
  {
    criterion: 'TRANSFER-04',
    title: 'rejects an overdraft',
    amount: '250.01',
    expectedStatus: 'Insufficient funds.',
    expectedBalance: '$250.00',
  },
];

for (const scenario of scenarios) {
  test(`${scenario.criterion} ${scenario.title}`, async (context) => {
    const browser = await remote({
      hostname: '127.0.0.1',
      port: 4723,
      path: '/',
      logLevel: 'error',
      connectionRetryCount: 0,
      connectionRetryTimeout: 90_000,
      capabilities,
    });

    try {
      const amount = await browser.$(await browser.findElement('key', 'transfer_amount'));
      const submit = await browser.$(await browser.findElement('key', 'transfer_submit'));
      await amount.click();
      await amount.addValue(scenario.amount);
      await submit.click();

      const screenshot = join(runDirectory, `${scenario.criterion}.png`);
      await browser.saveScreenshot(screenshot);
      context.diagnostic(`Screenshot: ${screenshot}`);

      const status = await browser.$(await browser.findElement('key', 'transfer_status'));
      const balance = await browser.$(await browser.findElement('key', 'transfer_balance'));
      assert.deepEqual(
        { status: await status.getText(), balance: await balance.getText() },
        { status: scenario.expectedStatus, balance: scenario.expectedBalance },
      );
    } finally {
      await browser.deleteSession();
    }
  });
}
