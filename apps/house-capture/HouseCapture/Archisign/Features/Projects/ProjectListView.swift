import SwiftUI
import SwiftData

struct ProjectListView: View {
    @Binding var selection: Project?

    @Environment(\.modelContext) private var context
    @Query(sort: \Project.updatedAt, order: .reverse) private var projects: [Project]
    @State private var searchText = ""
    @State private var isCreating = false
    @State private var showingHelp = false

    private var filteredProjects: [Project] {
        let query = searchText.trimmed
        guard !query.isEmpty else { return projects }
        return projects.filter {
            $0.name.localizedCaseInsensitiveContains(query)
                || $0.client.localizedCaseInsensitiveContains(query)
                || $0.address.localizedCaseInsensitiveContains(query)
        }
    }

    var body: some View {
        List(selection: $selection) {
            ForEach(filteredProjects) { project in
                NavigationLink(value: project) {
                    ProjectRow(project: project)
                }
            }
            .onDelete(perform: deleteProjects)
        }
        .overlay {
            if projects.isEmpty {
                ContentUnavailableView {
                    Label("No projects yet", systemImage: "building.2")
                } description: {
                    Text("Create a project to start scanning rooms, sketching and collecting ideas.")
                } actions: {
                    Button("New Project") { isCreating = true }
                        .buttonStyle(.borderedProminent)
                }
            } else if filteredProjects.isEmpty {
                ContentUnavailableView.search(text: searchText)
            }
        }
        .navigationTitle("Projects")
        .searchable(text: $searchText, prompt: "Name, client or address")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button {
                    showingHelp = true
                } label: {
                    Label("Help and privacy", systemImage: "questionmark.circle")
                }
            }
            ToolbarItem(placement: .primaryAction) {
                Button {
                    isCreating = true
                } label: {
                    Label("New Project", systemImage: "plus")
                }
            }
        }
        .sheet(isPresented: $isCreating) {
            NewProjectView { project in selection = project }
        }
        .sheet(isPresented: $showingHelp) {
            NavigationStack {
                AppHelpScreen()
                    .toolbar {
                        ToolbarItem(placement: .confirmationAction) {
                            Button("Done") { showingHelp = false }
                        }
                    }
            }
        }
    }

    private func deleteProjects(at offsets: IndexSet) {
        let visible = filteredProjects
        for index in offsets {
            let project = visible[index]
            if selection == project { selection = nil }
            context.delete(project)
        }
    }
}

struct ProjectRow: View {
    let project: Project

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(project.displayName)
                .font(.headline)
            HStack(spacing: 6) {
                Label(project.status.title, systemImage: project.status.symbol)
                if !project.client.isEmpty {
                    Text("·")
                    Text(project.client)
                }
            }
            .font(.caption)
            .foregroundStyle(.secondary)
            .lineLimit(1)
        }
        .padding(.vertical, 2)
    }
}

#Preview {
    NavigationStack {
        ProjectListView(selection: .constant(nil))
    }
    .modelContainer(ArchisignStore.preview)
}
