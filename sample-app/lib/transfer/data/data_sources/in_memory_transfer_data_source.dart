import '../../domain/data_sources/transfer_data_source.dart';

class InMemoryTransferDataSource implements TransferDataSource {
  int _balanceCents = 25000;

  @override
  ({int balanceCents, String recipient}) readAccount() =>
      (balanceCents: _balanceCents, recipient: 'Taylor Reed');

  @override
  void writeBalance(int balanceCents) => _balanceCents = balanceCents;
}
