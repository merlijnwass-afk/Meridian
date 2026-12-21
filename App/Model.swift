import Foundation

struct Point: Equatable {
    let lat: Double
    let lon: Double
    static let start = Point(lat: 52.3676, lon: 4.9041)

    static func parse(_ a: String, _ b: String) -> Point? {
        func number(_ s: String) -> Double? {
            Double(s.trimmingCharacters(in: .whitespacesAndNewlines)
                .replacingOccurrences(of: ",", with: "."))
        }
        guard let x = number(a), let y = number(b),
              (-90...90).contains(x), (-180...180).contains(y) else { return nil }
        return Point(lat: x, lon: y)
    }

    var label: String { String(format: "%.5f, %.5f", lat, lon) }
}

struct Simulation {
    var selected = Point.start
    private(set) var active: Point?
    mutating func apply() { active = selected }
    mutating func reset() { self = Simulation() }
}
