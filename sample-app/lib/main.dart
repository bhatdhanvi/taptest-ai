import 'package:material_ui/material_ui.dart';

void main() => runApp(
  const TapTestBankApp(
    seedOverdraftDefect: bool.fromEnvironment('TAPTEST_SEED_OVERDRAFT_DEFECT'),
  ),
);

class TapTestBankApp extends StatelessWidget {
  const TapTestBankApp({super.key, this.seedOverdraftDefect = false});

  final bool seedOverdraftDefect;

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFF047857);
    return MaterialApp(
      title: 'TapTest Bank',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: accent),
      darkTheme: ThemeData(
        colorSchemeSeed: accent,
        brightness: Brightness.dark,
      ),
      home: TransferPage(seedOverdraftDefect: seedOverdraftDefect),
    );
  }
}

class TransferPage extends StatefulWidget {
  const TransferPage({super.key, required this.seedOverdraftDefect});

  final bool seedOverdraftDefect;

  @override
  State<TransferPage> createState() => _TransferPageState();
}

class _TransferPageState extends State<TransferPage> {
  static final _amountPattern = RegExp(r'^(\d+)(?:\.(\d{1,2}))?$');

  final _amountController = TextEditingController();
  int _balanceCents = 25000;
  String? _status;
  bool _success = false;

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  BigInt? _parseAmount(String text) {
    final match = _amountPattern.firstMatch(text.trim());
    if (match == null) return null;

    final dollars = BigInt.parse(match[1]!);
    final cents = BigInt.parse((match[2] ?? '').padRight(2, '0'));
    return dollars * BigInt.from(100) + cents;
  }

  void _submit() {
    final amount = _parseAmount(_amountController.text);
    FocusScope.of(context).unfocus();
    setState(() {
      _success = false;
      if (amount == null || amount <= BigInt.zero) {
        _status = r'Enter a valid amount greater than $0.00.';
        return;
      }
      if (amount > BigInt.from(_balanceCents)) {
        // This build-time fixture deliberately shows a false success message.
        _success = widget.seedOverdraftDefect;
        _status = _success ? 'Transfer complete' : 'Insufficient funds.';
        return;
      }

      _balanceCents -= amount.toInt();
      _amountController.clear();
      _success = true;
      _status = 'Transfer complete';
    });
  }

  String get _formattedBalance {
    final cents = (_balanceCents % 100).toString().padLeft(2, '0');
    return '\$${_balanceCents ~/ 100}.$cents';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final status = _status;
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
                          _formattedBalance,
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
                const ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(child: Text('TR')),
                  title: Text(
                    'Taylor Reed',
                    key: ValueKey('transfer_recipient'),
                  ),
                  subtitle: Text('Registered beneficiary'),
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
                    if (_status != null) setState(() => _status = null);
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
                        color: _success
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
