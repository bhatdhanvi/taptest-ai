import 'package:appium_flutter_server/appium_flutter_server.dart';
import 'package:taptest_sample_bank/main.dart';

void main() => initializeTest(
  app: const TapTestBankApp(
    seedOverdraftDefect: bool.fromEnvironment('TAPTEST_SEED_OVERDRAFT_DEFECT'),
  ),
);
