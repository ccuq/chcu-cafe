import Foundation

/// Une valeur de filtre active, affichée comme pastille effaçable en haut de la liste.
enum FilterValue: Hashable {
    case appreciation(Appreciation)
    case roast(Roast)
    case kind(CoffeeKind)
    case origin(String)
    case decaf(Bool)

    var title: String {
        switch self {
        case .appreciation(let value): String(localized: value.label)
        case .roast(let value): String(localized: value.label)
        case .kind(let value): String(localized: value.label)
        case .origin(let value): value
        case .decaf(let value): value ? String(localized: "Décaféiné") : String(localized: "Non décaféiné")
        }
    }
}

/// Filtres de la liste : appréciation, torréfaction, type, origine et décaféiné.
/// Plusieurs valeurs possibles par filtre (l'une OU l'autre) ; les filtres se combinent (ET).
/// Un café sans valeur pour un filtre actif est écarté.
struct CoffeeFilter: Equatable {
    var appreciations: Set<Appreciation> = []
    var roasts: Set<Roast> = []
    var kinds: Set<CoffeeKind> = []
    var origins: Set<String> = []
    /// `true` : décaféiné ; `false` : non décaféiné.
    var decaf: Set<Bool> = []

    var isActive: Bool {
        !(appreciations.isEmpty && roasts.isEmpty && kinds.isEmpty && origins.isEmpty && decaf.isEmpty)
    }

    func matches(_ coffee: Coffee) -> Bool {
        if !appreciations.isEmpty {
            guard let value = coffee.appreciation, appreciations.contains(value) else { return false }
        }
        if !roasts.isEmpty {
            guard let value = coffee.roast, roasts.contains(value) else { return false }
        }
        if !kinds.isEmpty {
            guard let value = coffee.kind, kinds.contains(value) else { return false }
        }
        if !origins.isEmpty {
            guard let value = coffee.origin, origins.contains(value) else { return false }
        }
        if !decaf.isEmpty && !decaf.contains(coffee.isDecaf) {
            return false
        }
        return true
    }

    /// Valeurs actives, dans un ordre stable.
    var activeValues: [FilterValue] {
        var values: [FilterValue] = []
        values.append(contentsOf: Appreciation.allCases.filter { appreciations.contains($0) }.map { FilterValue.appreciation($0) })
        values.append(contentsOf: Roast.allCases.filter { roasts.contains($0) }.map { FilterValue.roast($0) })
        values.append(contentsOf: CoffeeKind.allCases.filter { kinds.contains($0) }.map { FilterValue.kind($0) })
        values.append(contentsOf: origins.sorted().map { FilterValue.origin($0) })
        values.append(contentsOf: [true, false].filter { decaf.contains($0) }.map { FilterValue.decaf($0) })
        return values
    }

    mutating func remove(_ value: FilterValue) {
        switch value {
        case .appreciation(let item): appreciations.remove(item)
        case .roast(let item): roasts.remove(item)
        case .kind(let item): kinds.remove(item)
        case .origin(let item): origins.remove(item)
        case .decaf(let item): decaf.remove(item)
        }
    }

    mutating func clear() {
        self = CoffeeFilter()
    }
}
