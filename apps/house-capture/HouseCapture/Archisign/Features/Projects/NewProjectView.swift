import SwiftUI
import SwiftData

struct NewProjectView: View {
    var onCreate: (Project) -> Void

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @State private var name = ""
    @State private var client = ""
    @State private var address = ""

    var body: some View {
        NavigationStack {
            Form {
                TextField("Project name", text: $name)
                TextField("Client", text: $client)
                    .textContentType(.name)
                TextField("Site address", text: $address, axis: .vertical)
                    .textContentType(.fullStreetAddress)
            }
            .navigationTitle("New Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Create", action: create)
                        .disabled(name.trimmed.isEmpty)
                }
            }
        }
    }

    private func create() {
        let project = Project(name: name.trimmed, client: client.trimmed, address: address.trimmed)
        context.insert(project)
        onCreate(project)
        dismiss()
    }
}
