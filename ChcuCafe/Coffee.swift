import Foundation
import SwiftData

/// Torréfaction (facultative).
enum Roast: String, CaseIterable, Codable {
    case light, medium, dark

    var label: LocalizedStringResource {
        switch self {
        case .light: "Claire"
        case .medium: "Moyenne"
        case .dark: "Foncée"
        }
    }
}

/// Type de café (facultatif).
enum CoffeeKind: String, CaseIterable, Codable {
    case arabica, robusta, blend

    var label: LocalizedStringResource {
        switch self {
        case .arabica: "Arabica"
        case .robusta: "Robusta"
        case .blend: "Mélange"
        }
    }
}

/// Appréciation : trois visages, un seul actif (facultative).
enum Appreciation: String, CaseIterable, Codable {
    case good, neutral, bad

    var label: LocalizedStringResource {
        switch self {
        case .good: "À racheter"
        case .neutral: "Bof"
        case .bad: "À éviter"
        }
    }
}

/// Fiche d'un café en grain.
/// Modèle compatible CloudKit : toutes les propriétés ont une valeur par défaut ou sont facultatives,
/// aucune contrainte d'unicité, pas de relation obligatoire.
@Model
final class Coffee {
    var name: String = ""
    var roaster: String?
    var origin: String?
    var roastRaw: String?
    var kindRaw: String?
    /// Décaféiné ou non (non par défaut).
    var isDecaf: Bool = false
    /// Intensité inscrite sur le paquet, et échelle du paquet (par exemple 8 sur 12).
    var intensity: Int?
    var intensityScale: Int?
    @Attribute(.externalStorage) var frontPhoto: Data?
    @Attribute(.externalStorage) var backPhoto: Data?
    /// Petite vignette du recto (environ 240 px), pour la liste.
    var frontThumbnail: Data?
    var appreciationRaw: String?
    /// Note en demi-étoiles : de 1 (½ étoile) à 10 (5 étoiles), nil si non noté.
    var rating: Int?
    var comment: String = ""
    var createdAt: Date = Date()

    init(name: String) {
        self.name = name
    }

    var roast: Roast? {
        get { roastRaw.flatMap(Roast.init(rawValue:)) }
        set { roastRaw = newValue?.rawValue }
    }

    var kind: CoffeeKind? {
        get { kindRaw.flatMap(CoffeeKind.init(rawValue:)) }
        set { kindRaw = newValue?.rawValue }
    }

    var appreciation: Appreciation? {
        get { appreciationRaw.flatMap(Appreciation.init(rawValue:)) }
        set { appreciationRaw = newValue?.rawValue }
    }
}
