import '../domain/entities/transfer_account.dart';
import '../domain/entities/transfer_result.dart';
import '../domain/use_cases/load_transfer_account.dart';

class TransferViewModel {
  TransferViewModel(this._loadAccount, this._sendTransfer);

  final LoadTransferAccount _loadAccount;
  final TransferResult Function(String amount) _sendTransfer;
  TransferOutcome? _outcome;

  TransferAccount get account => _loadAccount();
  TransferOutcome? get outcome => _outcome;

  bool submit(String amount) {
    final previousBalance = account.balanceCents;
    final result = _sendTransfer(amount);
    _outcome = result.outcome;
    return result.balanceCents != previousBalance;
  }

  void clearOutcome() => _outcome = null;
}
