import Foundation
import SwiftData

enum ArchisignStore {
    static let schema = Schema([
        Project.self,
        Sketch.self,
        BoardItem.self,
        Approval.self,
    ])

    /// The app's store. `.automatic` syncs through CloudKit once the iCloud capability and a
    /// container are added to the target (see README); until then data stays on the device.
    static let shared: ModelContainer = {
        let configuration = ModelConfiguration(schema: schema, cloudKitDatabase: .automatic)
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Could not open the Archisign store: \(error)")
        }
    }()

    /// In-memory store with sample data for SwiftUI previews.
    @MainActor
    static let preview: ModelContainer = {
        let configuration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true, cloudKitDatabase: .none)
        let container = try! ModelContainer(for: schema, configurations: [configuration])
        let context = container.mainContext

        let project = Project(name: "Harbour House", client: "Rivera family", address: "12 Quay Street")
        project.notes = "Two-storey rear extension with a timber frame and a green roof."
        project.status = .design
        context.insert(project)

        let note = BoardItem(kind: .note, title: "Warm, natural palette")
        note.detail = "Oak, lime plaster, brushed brass."
        context.insert(note)
        note.project = project

        let material = BoardItem(kind: .material, title: "Lime plaster")
        material.colorHex = "#E6DCCB"
        context.insert(material)
        material.project = project

        let approval = Approval(title: "Concept design")
        approval.summary = "Massing, layout and material direction."
        context.insert(approval)
        approval.project = project

        context.insert(Project(name: "Studio Loft", client: "A. Chen"))
        return container
    }()
}
