# Lab 1B: Access Control and Encapsulation

## Objective
Use Swift access control to protect model data and expose only the operations that callers need.

## Files
- `BankAccount.swift`: bank account model, validation, deposit, withdrawal, and transaction history.
- `AccessControlDemo.swift`: examples of `private`, `fileprivate`, `internal`, and `public`.
- `main.swift`: runs valid and invalid operation examples.

## Access modifiers used

| Modifier | Example in this project | Meaning |
|---|---|---|
| `private` | `BankAccount.balance`, `recordTransaction`, `cleanName` | Restricted to the enclosing declaration or file scope as defined by Swift. |
| `fileprivate` | `formatAuditMessage` | Accessible only within `AccessControlDemo.swift`. |
| `internal` | `InternalAuditLog` | Accessible throughout this module. This is Swift's default access level. |
| `public` | `BankAccount`, its public methods, `PublicAccountSummary` | Part of the module's public API and accessible to clients that import the module. |

## Encapsulation
The account's stored `balance` is private. Callers cannot assign to it directly. They can only use `deposit` and `withdraw`, which validate the amount before changing the balance. `currentBalance` provides read-only access.

`transactionHistory` uses `public private(set)`: callers can read the history, but only code inside `BankAccount` can change it.

## Validation
- Negative opening balance is rejected.
- Empty account-holder name is rejected.
- Zero or negative deposits are rejected.
- Zero or negative withdrawals are rejected.
- Withdrawals greater than the available balance are rejected.
- Valid deposits and withdrawals update the balance and transaction history.

## Expected sample output
```text
=== Lab 1B: Access Control and Encapsulation ===
Account holder: Sundram Kumar
Opening balance: 1000.0
After deposit: 1500.0
After withdrawal: 1300.0

Transaction history:
- Account opened with balance: 1000.0
- Deposited: 500.0
- Withdrawn: 200.0

Testing invalid operations:
Zero deposit rejected: Amount must be greater than zero.
Negative withdrawal rejected: Amount must be greater than zero.
Over-withdrawal rejected: Insufficient funds.
Invalid account setup rejected: Initial balance cannot be negative.

Final balance: 1300.0
[AUDIT] Access-control demonstration for Sundram Kumar
Public summary: Sundram Kumar, balance: 500.0
```

## Notes
This is a command-line Swift example. All three Swift source files belong to the same module when compiled together. The `public` declarations demonstrate API visibility; a separate package/module would be needed to test importing this API from another module.
