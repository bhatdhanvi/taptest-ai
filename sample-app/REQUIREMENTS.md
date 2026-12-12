# Fund transfer requirement

A customer can send money to their registered beneficiary, Taylor Reed. The demo starts each fresh app session with a synthetic checking balance of $250.00. Amounts are entered in US dollars with up to two decimal places.

| ID | Acceptance criterion |
|---|---|
| TRANSFER-01 | When a customer submits a positive amount below the available balance, show “Transfer complete” and subtract the amount from the balance. |
| TRANSFER-02 | When a customer sends exactly the available balance, show “Transfer complete” and display a balance of $0.00. |
| TRANSFER-03 | When the amount is missing, malformed, zero or negative, show “Enter a valid amount greater than $0.00.” and preserve the balance. |
| TRANSFER-04 | When a valid amount exceeds the available balance, show “Insufficient funds.”, preserve the balance and show no success confirmation. |

The form shows the registered beneficiary and the available balance before submission. Starting a new app session resets the balance to $250.00.
