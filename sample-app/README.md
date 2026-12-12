# TapTest Bank

Synthetic Flutter Android app for the TapTest AI transfer demo. See [transfer criteria](REQUIREMENTS.md) and [local Appium setup](../docs/LOCAL_DEVELOPMENT.md#android-transfer-and-appium).

The default session begins with $250.00 and Taylor Reed as the registered beneficiary. The debug build flag `TAPTEST_SEED_OVERDRAFT_DEFECT=true` selects a fixture that shows false success for an overdraft while preserving the balance.
