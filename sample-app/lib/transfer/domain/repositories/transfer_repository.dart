import '../entities/transfer_account.dart';

abstract interface class TransferRepository {
  TransferAccount loadAccount();
  void saveBalance(int balanceCents);
}
