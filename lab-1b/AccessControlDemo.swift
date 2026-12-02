import Foundation

// public: this type and its public members can be used by another module.
public struct PublicAccountSummary {
    public let accountHolder: String
    public let balance: Double

    public init(accountHolder: String, balance: Double) {
        self.accountHolder = accountHolder
        self.balance = balance
    }
}

// internal: available anywhere inside this module; this is also Swift's default.
internal struct InternalAuditLog {
    let message: String
}

// fileprivate: available only inside this source file.
fileprivate func formatAuditMessage(_ message: String) -> String {
    return "[AUDIT] \(message)"
}

// private: this helper is restricted to its enclosing declaration/file scope.
private func cleanName(_ name: String) -> String {
    return name.trimmingCharacters(in: .whitespacesAndNewlines)
}

public func demonstrateAccessControl() {
    let name = cleanName("  Sundram Kumar  ")
    let audit = InternalAuditLog(message: "Access-control demonstration for \(name)")
    print(formatAuditMessage(audit.message))

    let summary = PublicAccountSummary(accountHolder: name, balance: 500)
    print("Public summary: \(summary.accountHolder), balance: \(summary.balance)")
}
