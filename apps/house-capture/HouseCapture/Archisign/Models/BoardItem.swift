import Foundation
import SwiftData

enum BoardItemKind: String, CaseIterable, Identifiable, Codable {
    case photo, material, note

    var id: String { rawValue }
}

/// One tile on a project's mood board.
@Model
final class BoardItem {
    var kindRaw: String = "note"
    var title: String = ""
    var detail: String = ""
    /// Swatch colour for materials, as `#RRGGBB`.
    var colorHex: String = ""
    var createdAt: Date = Date()

    @Attribute(.externalStorage) var imageData: Data?

    var project: Project?

    init(kind: BoardItemKind, title: String = "") {
        self.kindRaw = kind.rawValue
        self.title = title
    }

    var kind: BoardItemKind {
        get { BoardItemKind(rawValue: kindRaw) ?? .note }
        set { kindRaw = newValue.rawValue }
    }
}
