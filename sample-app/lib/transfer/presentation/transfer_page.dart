import 'package:material_ui/material_ui.dart';

import '../domain/entities/transfer_result.dart';
import 'transfer_view_model.dart';

class TransferPage extends StatefulWidget {
  const TransferPage({super.key, required this.viewModel});

  final TransferViewModel viewModel;

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _submit() {
    FocusScope.of(context).unfocus();
    setState(() {
      if (widget.viewModel.submit(_amountController.text)) {
        _amountController.clear();
      }
    });
  }

  String _formattedBalance(int balance) {
    final cents = (balance % 100).toString().padLeft(2, '0');
    return '\$${balance ~/ 100}.$cents';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final account = widget.viewModel.account;
    final outcome = widget.viewModel.outcome;
    final status = switch (outcome) {
      TransferOutcome.completed => 'Transfer complete',
      TransferOutcome.invalidAmount =>
        r'Enter a valid amount greater than $0.00.',
      TransferOutcome.insufficientFunds => 'Insufficient funds.',
      null => null,
    };
    return Scaffold(
      appBar: AppBar(title: const Text('TapTest Bank')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              children: [
                Text('Send money', style: theme.textTheme.headlineMedium),
                const SizedBox(height: 24),
                Card(
                  margin: EdgeInsets.zero,
                  color: theme.colorScheme.primaryContainer,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Available balance',
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _formattedBalance(account.balanceCents),
                          key: const ValueKey('transfer_balance'),
                          style: theme.textTheme.headlineMedium?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const CircleAvatar(child: Text('TR')),
                  title: Text(
                    account.recipient,
                    key: const ValueKey('transfer_recipient'),
                  ),
                  subtitle: const Text('Registered beneficiary'),
                ),
                const SizedBox(height: 20),
                TextField(
                  key: const ValueKey('transfer_amount'),
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  textInputAction: TextInputAction.done,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Amount',
                    prefixText: '\$ ',
                  ),
                  onSubmitted: (_) => _submit(),
                  onChanged: (_) {
                    if (widget.viewModel.outcome != null) {
                      setState(widget.viewModel.clearOutcome);
                    }
                  },
                ),
                const SizedBox(height: 16),
                FilledButton(
                  key: const ValueKey('transfer_submit'),
                  onPressed: _submit,
                  child: const Text('Send transfer'),
                ),
                if (status != null) ...[
                  const SizedBox(height: 12),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      status,
                      key: const ValueKey('transfer_status'),
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: outcome == TransferOutcome.completed
                            ? theme.colorScheme.primary
                            : theme.colorScheme.error,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
