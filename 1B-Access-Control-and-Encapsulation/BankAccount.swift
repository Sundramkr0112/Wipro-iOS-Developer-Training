import Foundation

public enum BankAccountError: Error, CustomStringConvertible {
    case invalidInitialBalance
    case invalidAmount
    case insufficientFunds

    public var description: String {
        switch self {
        case .invalidInitialBalance:
            return "Initial balance cannot be negative."
        case .invalidAmount:
            return "Amount must be greater than zero."
        case .insufficientFunds:
            return "Insufficient funds."
        }
    }
}

public final class BankAccount {
    public let accountHolder: String

    // private: only BankAccount can directly access or change the balance.
    private var balance: Double

    // Publicly readable, but only BankAccount can modify the history.
    public private(set) var transactionHistory: [String] = []

    public var currentBalance: Double {
        return balance
    }

    public init(accountHolder: String, initialBalance: Double) throws {
        guard !accountHolder.trimmingCharacters(in: .whitespaces).isEmpty else {
            throw BankAccountError.invalidInitialBalance
        }
        guard initialBalance >= 0 else {
            throw BankAccountError.invalidInitialBalance
        }

        self.accountHolder = accountHolder
        self.balance = initialBalance
        transactionHistory.append("Account opened with balance: \(initialBalance)")
    }

    public func deposit(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankAccountError.invalidAmount
        }

        balance += amount
        recordTransaction("Deposited: \(amount)")
    }

    public func withdraw(_ amount: Double) throws {
        guard amount > 0 else {
            throw BankAccountError.invalidAmount
        }
        guard amount <= balance else {
            throw BankAccountError.insufficientFunds
        }

        balance -= amount
        recordTransaction("Withdrawn: \(amount)")
    }

    private func recordTransaction(_ message: String) {
        transactionHistory.append(message)
    }
}
