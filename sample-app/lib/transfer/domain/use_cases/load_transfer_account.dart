import '../entities/transfer_account.dart';
import '../repositories/transfer_repository.dart';

class LoadTransferAccount {
  const LoadTransferAccount(this._repository);

  final TransferRepository _repository;

  TransferAccount call() => _repository.loadAccount();
}
