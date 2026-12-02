import Foundation

// Demonstration only: this code contains an intentional data race.

final class UnsafeCounter {
    var value = 0

    func increment() {
        value += 1
    }
}

let counter = UnsafeCounter()

DispatchQueue.concurrentPerform(iterations: 10_000) { _ in
    counter.increment()
}

print("Expected value: 10000")
print("Actual unsafe value: \(counter.value)")
print("The actual value is not guaranteed because of the data race.")
