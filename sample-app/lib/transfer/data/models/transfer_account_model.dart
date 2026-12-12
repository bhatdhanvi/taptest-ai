import '../../domain/entities/transfer_account.dart';

class TransferAccountModel {
  const TransferAccountModel({
    required this.balanceCents,
    required this.recipient,
  });

  final int balanceCents;
  final String recipient;

  TransferAccount toEntity() =>
      TransferAccount(balanceCents: balanceCents, recipient: recipient);
}
