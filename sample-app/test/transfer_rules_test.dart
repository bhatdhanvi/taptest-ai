import 'package:flutter_test/flutter_test.dart';
import 'package:taptest_sample_bank/transfer/domain/entities/transfer_account.dart';
import 'package:taptest_sample_bank/transfer/domain/entities/transfer_result.dart';
import 'package:taptest_sample_bank/transfer/domain/repositories/transfer_repository.dart';
import 'package:taptest_sample_bank/transfer/domain/use_cases/send_transfer.dart';

class _TestTransferRepository implements TransferRepository {
  int _balanceCents = 25000;
  int writes = 0;

  @override
  TransferAccount loadAccount() =>
      TransferAccount(balanceCents: _balanceCents, recipient: 'Taylor Reed');

  @override
  void saveBalance(int balanceCents) {
    _balanceCents = balanceCents;
    writes++;
  }
}

void main() {
  late _TestTransferRepository repository;
  late SendTransfer sendTransfer;

  setUp(() {
    repository = _TestTransferRepository();
    sendTransfer = SendTransfer(repository);
  });

  test('submits decimal amounts in cents and saves the remaining balance', () {
    expect(sendTransfer('20.50'), (
      outcome: TransferOutcome.completed,
      balanceCents: 22950,
    ));
    expect(repository.loadAccount().balanceCents, 22950);
    expect(repository.writes, 1);
  });

  test('allows spending the full balance', () {
    expect(sendTransfer('250'), (
      outcome: TransferOutcome.completed,
      balanceCents: 0,
    ));
    expect(repository.loadAccount().balanceCents, 0);
  });

  for (final input in ['', '-1', '0.00', '1.234', '1e2']) {
    test('rejects invalid amount "$input" and preserves the balance', () {
      expect(sendTransfer(input), (
        outcome: TransferOutcome.invalidAmount,
        balanceCents: 25000,
      ));
      expect(repository.writes, 0);
    });
  }

  for (final input in ['250.01', '9999999999999999999999999']) {
    test('rejects overdraft "$input" and preserves the balance', () {
      expect(sendTransfer(input), (
        outcome: TransferOutcome.insufficientFunds,
        balanceCents: 25000,
      ));
      expect(repository.writes, 0);
    });
  }

  test('uses the stored balance from the previous transfer', () {
    sendTransfer('20.50');

    expect(sendTransfer('229.51'), (
      outcome: TransferOutcome.insufficientFunds,
      balanceCents: 22950,
    ));
    expect(repository.writes, 1);
  });
}
