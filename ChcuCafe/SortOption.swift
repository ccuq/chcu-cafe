import Foundation

/// Tri de la liste : par nom, par origine (puis nom) ou par note (meilleure en premier, non notés à la fin).
enum SortOption: String, CaseIterable, Identifiable {
    case name, origin, rating

    var id: String { rawValue }

    var label: LocalizedStringResource {
        switch self {
        case .name: "Nom"
        case .origin: "Origine"
        case .rating: "Note"
        }
    }

    func sorted(_ coffees: [Coffee]) -> [Coffee] {
        switch self {
        case .name:
            return coffees.sorted(by: Self.byName)
        case .origin:
            return coffees.sorted { a, b in
                switch (a.origin, b.origin) {
                case let (x?, y?):
                    let order = x.localizedStandardCompare(y)
                    if order != .orderedSame { return order == .orderedAscending }
                    return Self.byName(a, b)
                case (_?, nil):
                    return true
                case (nil, _?):
                    return false
                case (nil, nil):
                    return Self.byName(a, b)
                }
            }
        case .rating:
            return coffees.sorted { a, b in
                switch (a.rating, b.rating) {
                case let (x?, y?):
                    if x != y { return x > y }
                    return Self.byName(a, b)
                case (_?, nil):
                    return true
                case (nil, _?):
                    return false
                case (nil, nil):
                    return Self.byName(a, b)
                }
            }
        }
    }

    private static func byName(_ a: Coffee, _ b: Coffee) -> Bool {
        a.name.localizedStandardCompare(b.name) == .orderedAscending
    }
}
