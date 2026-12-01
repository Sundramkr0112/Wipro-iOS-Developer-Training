import Foundation

print("=== Lab 1B: Access Control and Encapsulation ===")

do {
    let account = try BankAccount(accountHolder: "Sundram Kumar", initialBalance: 1000)

    print("Account holder: \(account.accountHolder)")
    print("Opening balance: \(account.currentBalance)")

    try account.deposit(500)
    print("After deposit: \(account.currentBalance)")

    try account.withdraw(200)
    print("After withdrawal: \(account.currentBalance)")

    print("\nTransaction history:")
    for transaction in account.transactionHistory {
        print("- \(transaction)")
    }

    print("\nTesting invalid operations:")

    do {
        try account.deposit(0)
    } catch {
        print("Zero deposit rejected: \(error)")
    }

    do {
        try account.withdraw(-50)
    } catch {
        print("Negative withdrawal rejected: \(error)")
    }

    do {
        try account.withdraw(5000)
    } catch {
        print("Over-withdrawal rejected: \(error)")
    }

    do {
        _ = try BankAccount(accountHolder: "Invalid Account", initialBalance: -100)
    } catch {
        print("Invalid account setup rejected: \(error)")
    }

    print("\nFinal balance: \(account.currentBalance)")
    demonstrateAccessControl()

} catch {
    print("Could not create account: \(error)")
}
