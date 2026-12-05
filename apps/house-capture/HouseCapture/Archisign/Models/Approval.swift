import Foundation
import SwiftData

enum ApprovalStatus: String, CaseIterable, Identifiable, Codable {
    case pending, approved, changesRequested

    var id: String { rawValue }

    var title: String {
        switch self {
        case .pending: "Awaiting sign-off"
        case .approved: "Approved"
        case .changesRequested: "Changes requested"
        }
    }
}

/// A request for the client to approve a stage of the design, signed on the device.
@Model
final class Approval {
    var title: String = ""
    var summary: String = ""
    var statusRaw: String = "pending"
    var signerName: String = ""
    var comment: String = ""
    var createdAt: Date = Date()
    var signedAt: Date?

    /// PNG of the client's signature.
    @Attribute(.externalStorage) var signatureData: Data?

    var project: Project?

    init(title: String) {
        self.title = title
    }

    var status: ApprovalStatus {
        get { ApprovalStatus(rawValue: statusRaw) ?? .pending }
        set { statusRaw = newValue.rawValue }
    }
}
