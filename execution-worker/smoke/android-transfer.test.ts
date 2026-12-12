import assert from 'node:assert/strict';
import { mkdir, mkdtemp, stat, writeFile } from 'node:fs/promises';
import { join, resolve } from 'node:path';
import { test } from 'node:test';
import { remote } from 'webdriverio';

const apk = process.env.TAPTEST_ANDROID_APK;
const serial = process.env.TAPTEST_ANDROID_SERIAL;
const buildMode = process.env.TAPTEST_ANDROID_BUILD_MODE;
assert.ok(apk, 'Set TAPTEST_ANDROID_APK to the path of the Appium-enabled APK.');
assert.ok(serial, 'Set TAPTEST_ANDROID_SERIAL to an emulator ID.');
assert.match(serial, /^emulator-\d+$/, 'Use an Android emulator for the demo.');
assert.ok(
  buildMode === 'standard' || buildMode === 'seeded',
  'Set TAPTEST_ANDROID_BUILD_MODE to standard or seeded to match the APK.',
);

const apkPath = resolve(apk);
assert.ok((await stat(apkPath)).isFile(), 'TAPTEST_ANDROID_APK must point to a file.');

const capabilities = {
  platformName: 'Android',
  'appium:automationName': 'FlutterIntegration',
  'appium:app': apkPath,
  'appium:udid': serial,
  'appium:noReset': false,
  // Both fixtures share the same package and version. Install the selected APK every time.
  'appium:enforceAppInstall': true,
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
      const initialBalance = await browser.$(await browser.findElement('key', 'transfer_balance'));
      assert.equal(await initialBalance.getText(), '$250.00', 'Each scenario starts with the reset balance.');
      const recipient = await browser.$(await browser.findElement('key', 'transfer_recipient'));
      assert.equal(await recipient.getText(), 'Taylor Reed');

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
      const actual = { status: await status.getText(), balance: await balance.getText() };
      const expected = { status: scenario.expectedStatus, balance: scenario.expectedBalance };
      const passed = actual.status === expected.status && actual.balance === expected.balance;
      const evidence = join(runDirectory, `${scenario.criterion}.json`);
      await writeFile(evidence, JSON.stringify({
        criterion: scenario.criterion,
        buildMode,
        androidSerial: serial,
        amount: scenario.amount,
        expected,
        actual,
        outcome: passed ? 'passed' : 'failed',
        screenshot: `${scenario.criterion}.png`,
      }, null, 2) + '\n');
      context.diagnostic(`Observations: ${evidence}`);
      assert.deepEqual(actual, expected);
    } finally {
      await browser.deleteSession();
    }
  });
}
