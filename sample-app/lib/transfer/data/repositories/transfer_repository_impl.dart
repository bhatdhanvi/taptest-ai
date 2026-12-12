import '../../domain/data_sources/transfer_data_source.dart';
import '../../domain/entities/transfer_account.dart';
import '../../domain/repositories/transfer_repository.dart';
import '../models/transfer_account_model.dart';

class TransferRepositoryImpl implements TransferRepository {
  const TransferRepositoryImpl(this._dataSource);

  final TransferDataSource _dataSource;

  @override
  TransferAccount loadAccount() {
    final data = _dataSource.readAccount();
    return TransferAccountModel(
      balanceCents: data.balanceCents,
      recipient: data.recipient,
    ).toEntity();
  }

  @override
  void saveBalance(int balanceCents) => _dataSource.writeBalance(balanceCents);
}
