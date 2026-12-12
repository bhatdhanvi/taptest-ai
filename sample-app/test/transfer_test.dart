import 'package:flutter/foundation.dart' show ValueKey;
import 'package:flutter_test/flutter_test.dart';
import 'package:taptest_sample_bank/main.dart';

Future<void> submitTransfer(WidgetTester tester, String amount) async {
  await tester.enterText(find.byKey(const ValueKey('transfer_amount')), amount);
  await tester.tap(find.byKey(const ValueKey('transfer_submit')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the beneficiary and subtracts the sent amount', (
    tester,
  ) async {
    await tester.pumpWidget(const TapTestBankApp());
    expect(find.text('Taylor Reed'), findsOneWidget);
    expect(find.text(r'$250.00'), findsOneWidget);

    await submitTransfer(tester, '20.50');

    expect(find.text('Transfer complete'), findsOneWidget);
    expect(find.text(r'$229.50'), findsOneWidget);
  });

  testWidgets('allows the exact available balance', (tester) async {
    await tester.pumpWidget(const TapTestBankApp());

    await submitTransfer(tester, '250');

    expect(find.text('Transfer complete'), findsOneWidget);
    expect(find.text(r'$0.00'), findsOneWidget);
  });

  for (final input in ['', '12.345', '0', '-1']) {
    testWidgets('preserves the balance for invalid input "$input"', (
      tester,
    ) async {
      await tester.pumpWidget(const TapTestBankApp());

      await submitTransfer(tester, input);

      expect(
        find.text(r'Enter a valid amount greater than $0.00.'),
        findsOneWidget,
      );
      expect(find.text(r'$250.00'), findsOneWidget);
      expect(find.text('Transfer complete'), findsNothing);
    });
  }

  testWidgets('rejects a transfer one cent over the balance', (tester) async {
    await tester.pumpWidget(const TapTestBankApp());

    await submitTransfer(tester, '250.01');

    expect(find.text('Insufficient funds.'), findsOneWidget);
    expect(find.text(r'$250.00'), findsOneWidget);
    expect(find.text('Transfer complete'), findsNothing);
  });

  testWidgets('the seeded fixture displays false success on an overdraft', (
    tester,
  ) async {
    await tester.pumpWidget(const TapTestBankApp(seedOverdraftDefect: true));

    await submitTransfer(tester, '250.01');

    expect(find.text('Transfer complete'), findsOneWidget);
    expect(find.text(r'$250.00'), findsOneWidget);
    expect(find.text('Insufficient funds.'), findsNothing);
  });
}
