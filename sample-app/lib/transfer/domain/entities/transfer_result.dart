enum TransferOutcome { completed, invalidAmount, insufficientFunds }

typedef TransferResult = ({TransferOutcome outcome, int balanceCents});
