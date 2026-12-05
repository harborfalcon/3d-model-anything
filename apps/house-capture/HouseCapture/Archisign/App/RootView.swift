import SwiftUI
import SwiftData

/// Sidebar of projects with the selected project in the detail column.
/// On iPhone the split view collapses into a single navigation stack.
struct RootView: View {
    @State private var selection: Project?

    var body: some View {
        NavigationSplitView {
            ProjectListView(selection: $selection)
        } detail: {
            NavigationStack {
                if let selection {
                    ProjectDetailView(project: selection)
                } else {
                    ContentUnavailableView(
                        "No project selected",
                        systemImage: "building.2",
                        description: Text("Choose a project or create a new one.")
                    )
                }
            }
            // Start a fresh navigation stack whenever a different project is picked.
            .id(selection?.persistentModelID)
        }
    }
}

#Preview {
    RootView()
        .environment(SiteCapture())
        .modelContainer(ArchisignStore.preview)
}
