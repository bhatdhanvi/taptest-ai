abstract interface class TransferDataSource {
  ({int balanceCents, String recipient}) readAccount();
  void writeBalance(int balanceCents);
}
