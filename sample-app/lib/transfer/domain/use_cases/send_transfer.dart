import '../entities/transfer_result.dart';
import '../repositories/transfer_repository.dart';

class SendTransfer {
  const SendTransfer(this._repository);

  final TransferRepository _repository;

  static final _amountPattern = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$');

  TransferResult call(String input) {
    final balanceCents = _repository.loadAccount().balanceCents;
    final match = _amountPattern.firstMatch(input.trim());
    final amount = match == null
        ? BigInt.zero
        : BigInt.parse(match[1]!) * BigInt.from(100) +
              BigInt.parse((match[2] ?? '').padRight(2, '0'));

    if (amount <= BigInt.zero) {
      return (
        outcome: TransferOutcome.invalidAmount,
        balanceCents: balanceCents,
      );
    }
    if (amount > BigInt.from(balanceCents)) {
      return (
        outcome: TransferOutcome.insufficientFunds,
        balanceCents: balanceCents,
      );
    }

    final remainingBalance = balanceCents - amount.toInt();
    _repository.saveBalance(remainingBalance);
    return (outcome: TransferOutcome.completed, balanceCents: remainingBalance);
  }
}
