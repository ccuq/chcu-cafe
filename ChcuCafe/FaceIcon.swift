import SwiftUI

extension Appreciation {
    var color: Color {
        switch self {
        case .good: .green
        case .neutral: .orange
        case .bad: .red
        }
    }

    /// Courbure de la bouche : sourire, ligne droite, moue.
    fileprivate var mouthCurve: CGFloat {
        switch self {
        case .good: 1
        case .neutral: 0
        case .bad: -1
        }
    }
}

/// Bouche tracée d'un bord à l'autre ; `curve` de 1 (sourire) à -1 (moue).
private struct Mouth: Shape {
    var curve: CGFloat

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.midY))
        path.addQuadCurve(
            to: CGPoint(x: rect.maxX, y: rect.midY),
            control: CGPoint(x: rect.midX, y: rect.midY + curve * rect.height)
        )
        return path
    }
}

/// Visage dessiné pour l'appli (pas d'émoji), plein ou en contour.
struct FaceIcon: View {
    let appreciation: Appreciation
    var size: CGFloat = 32
    var filled = true
    /// Couleur imposée (visage grisé d'un café sans appréciation) ; par défaut, celle de l'appréciation.
    var tint: Color?

    var body: some View {
        let color = tint ?? appreciation.color
        ZStack {
            Circle()
                .fill(color.opacity(filled ? 0.18 : 0))
            Circle()
                .stroke(color, lineWidth: size * 0.07)
            HStack(spacing: size * 0.22) {
                Circle().fill(color).frame(width: size * 0.1, height: size * 0.1)
                Circle().fill(color).frame(width: size * 0.1, height: size * 0.1)
            }
            .offset(y: -size * 0.14)
            Mouth(curve: appreciation.mouthCurve)
                .stroke(color, style: StrokeStyle(lineWidth: size * 0.07, lineCap: .round))
                .frame(width: size * 0.4, height: size * 0.2)
                .offset(y: size * 0.2)
        }
        .frame(width: size, height: size)
        .accessibilityLabel(Text(appreciation.label))
    }
}
