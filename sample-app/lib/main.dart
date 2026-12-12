import 'package:material_ui/material_ui.dart';

import 'transfer/data/data_sources/in_memory_transfer_data_source.dart';
import 'transfer/data/repositories/transfer_repository_impl.dart';
import 'transfer/domain/entities/transfer_result.dart';
import 'transfer/domain/use_cases/load_transfer_account.dart';
import 'transfer/domain/use_cases/send_transfer.dart';
import 'transfer/presentation/transfer_page.dart';
import 'transfer/presentation/transfer_view_model.dart';

void main() => runApp(
  createBankApp(
    seedOverdraftDefect: const bool.fromEnvironment(
      'TAPTEST_SEED_OVERDRAFT_DEFECT',
    ),
  ),
);

TapTestBankApp createBankApp({bool seedOverdraftDefect = false}) {
  final repository = TransferRepositoryImpl(InMemoryTransferDataSource());
  final sendTransfer = SendTransfer(repository);
  return TapTestBankApp(
    viewModel: TransferViewModel(
      LoadTransferAccount(repository),
      seedOverdraftDefect
          ? (amount) => _seedOverdraftConfirmation(sendTransfer(amount))
          : sendTransfer.call,
    ),
  );
}

TransferResult _seedOverdraftConfirmation(TransferResult result) {
  // Change the demo confirmation after the real transfer rules have run.
  return result.outcome == TransferOutcome.insufficientFunds
      ? (outcome: TransferOutcome.completed, balanceCents: result.balanceCents)
      : result;
}

class TapTestBankApp extends StatelessWidget {
  const TapTestBankApp({super.key, required this.viewModel});

  final TransferViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF047857);
    return MaterialApp(
      title: 'TapTest Bank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: accent),
      darkTheme: ThemeData(
        colorSchemeSeed: accent,
        brightness: Brightness.dark,
      ),
      home: TransferPage(viewModel: viewModel),
    );
  }
}
