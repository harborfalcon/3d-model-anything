import Foundation
import SwiftData

enum ProjectStatus: String, CaseIterable, Identifiable, Codable {
    case concept, design, documentation, construction, complete

    var id: String { rawValue }

    var title: String {
        switch self {
        case .concept: "Concept"
        case .design: "Design"
        case .documentation: "Documentation"
        case .construction: "Construction"
        case .complete: "Complete"
        }
    }

    var symbol: String {
        switch self {
        case .concept: "lightbulb"
        case .design: "pencil.and.ruler"
        case .documentation: "doc.text"
        case .construction: "hammer"
        case .complete: "checkmark.seal"
        }
    }
}

/// A client project. Everything else in the app (site scans, sketches, mood board, approvals) hangs off one.
///
/// CloudKit sync rules: every property needs a default or must be optional, relationships must be
/// optional, and `@Attribute(.unique)` is not allowed.
@Model
final class Project {
    var name: String = ""
    var client: String = ""
    var address: String = ""
    var notes: String = ""
    var statusRaw: String = "concept"
    var createdAt: Date = Date()
    var updatedAt: Date = Date()

    /// Folder id of the linked site (a HouseProject under Documents/Houses) holding this project's
    /// room scans, photos and meshes. Empty until the first scan or import. Scan data stays in files,
    /// not in SwiftData/CloudKit, because a single session can be hundreds of megabytes.
    var siteID: String = ""

    @Relationship(deleteRule: .cascade, inverse: \Sketch.project)
    var sketches: [Sketch]? = []

    @Relationship(deleteRule: .cascade, inverse: \BoardItem.project)
    var boardItems: [BoardItem]? = []

    @Relationship(deleteRule: .cascade, inverse: \Approval.project)
    var approvals: [Approval]? = []

    init(name: String, client: String = "", address: String = "") {
        self.name = name
        self.client = client
        self.address = address
    }

    var status: ProjectStatus {
        get { ProjectStatus(rawValue: statusRaw) ?? .concept }
        set { statusRaw = newValue.rawValue }
    }

    var displayName: String { name.isEmpty ? "Untitled project" : name }

    var sortedSketches: [Sketch] { (sketches ?? []).sorted { $0.updatedAt > $1.updatedAt } }
    var sortedBoardItems: [BoardItem] { (boardItems ?? []).sorted { $0.createdAt > $1.createdAt } }
    var sortedApprovals: [Approval] { (approvals ?? []).sorted { $0.createdAt > $1.createdAt } }

    var pendingApprovalCount: Int { (approvals ?? []).filter { $0.status == .pending }.count }

    func touch() { updatedAt = Date() }
}
