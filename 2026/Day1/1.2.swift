import Foundation

let fileURL = URL(fileURLWithPath: "input.txt")

do {
    let contents = try String(contentsOf: fileURL, encoding: .utf8)
    let lines = contents.split(separator: "\n")

    var counts: [String: Int] = [:]

    for line in lines {
        counts[String(line), default: 0] += 1 
    }

    let sorted = counts.sorted { $0.value < $1.value }
    print(sorted.prefix(3))
    let leastCommonIdsMultiplied = sorted.prefix(3)
        .compactMap { Int($0.key) }
        .reduce(1, *)
    print(leastCommonIdsMultiplied)

} catch {
    print("Error reading file: \(error)")
}