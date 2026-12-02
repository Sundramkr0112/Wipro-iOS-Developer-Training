import Foundation

actor SafeCounter {
    private var value = 0

    func increment() {
        value += 1
    }

    func getValue() -> Int {
        return value
    }
}

@main
struct SafeCounterDemo {
    static func main() async {
        let counter = SafeCounter()

        await withTaskGroup(of: Void.self) { group in
            for _ in 0..<10_000 {
                group.addTask {
                    await counter.increment()
                }
            }
        }

        let finalValue = await counter.getValue()

        print("Expected value: 10000")
        print("Actual safe value: \(finalValue)")
        print("All increments completed safely.")
    }
}
