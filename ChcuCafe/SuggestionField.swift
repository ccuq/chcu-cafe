import SwiftUI

/// Champ texte qui propose les valeurs déjà saisies (torréfacteur, origine), pour garder des noms homogènes.
struct SuggestionField: View {
    let title: LocalizedStringKey
    @Binding var text: String
    let suggestions: [String]

    @FocusState private var focused: Bool

    private var matches: [String] {
        guard focused else { return [] }
        let typed = text.trimmingCharacters(in: .whitespaces)
        return suggestions
            .filter { typed.isEmpty || $0.localizedCaseInsensitiveContains(typed) }
            .filter { $0.caseInsensitiveCompare(typed) != .orderedSame }
            .prefix(5)
            .map { $0 }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            TextField(title, text: $text)
                .focused($focused)
            ForEach(matches, id: \.self) { suggestion in
                Button(suggestion) { text = suggestion }
                    .buttonStyle(.borderless)
                    .font(.callout)
            }
        }
    }
}
