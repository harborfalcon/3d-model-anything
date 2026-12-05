import SwiftUI
import SwiftData

/// Hub for one project: overview fields plus entry points to the site scans, sketches, mood board and sign-off.
struct ProjectDetailView: View {
    @Bindable var project: Project

    @Environment(\.modelContext) private var context
    @State private var newSketch: Sketch?

    var body: some View {
        List {
            overviewSection
            SiteSection(project: project)
            sketchesSection

            Section("Mood board") {
                NavigationLink {
                    MoodBoardView(project: project)
                } label: {
                    LabeledContent {
                        Text("\(project.boardItems?.count ?? 0)")
                    } label: {
                        Label("Photos, materials and notes", systemImage: "square.grid.2x2")
                    }
                }
            }

            Section("Client sign-off") {
                NavigationLink {
                    SignOffListView(project: project)
                } label: {
                    LabeledContent {
                        if project.pendingApprovalCount > 0 {
                            Text("\(project.pendingApprovalCount) pending")
                        }
                    } label: {
                        Label("Approvals", systemImage: "signature")
                    }
                }
            }
        }
        .navigationTitle(project.displayName)
        .navigationDestination(item: $newSketch) { sketch in
            SketchEditorView(sketch: sketch)
        }
    }

    private var overviewSection: some View {
        Section("Overview") {
            TextField("Name", text: $project.name)
            TextField("Client", text: $project.client)
            TextField("Site address", text: $project.address, axis: .vertical)
            Picker("Stage", selection: $project.status) {
                ForEach(ProjectStatus.allCases) { status in
                    Label(status.title, systemImage: status.symbol).tag(status)
                }
            }
            TextField("Notes", text: $project.notes, axis: .vertical)
                .lineLimit(3...8)
        }
    }

    private var sketchesSection: some View {
        Section("Sketches") {
            ForEach(project.sortedSketches) { sketch in
                NavigationLink {
                    SketchEditorView(sketch: sketch)
                } label: {
                    SketchRow(sketch: sketch)
                }
            }
            .onDelete { offsets in delete(offsets, from: project.sortedSketches) }

            Button(action: addSketch) {
                Label("New sketch", systemImage: "pencil.tip.crop.circle.badge.plus")
            }
        }
    }

    private func addSketch() {
        let sketch = Sketch(title: "Sketch \((project.sketches?.count ?? 0) + 1)")
        context.insert(sketch)
        sketch.project = project
        project.touch()
        newSketch = sketch
    }

    private func delete<Item: PersistentModel>(_ offsets: IndexSet, from items: [Item]) {
        for index in offsets {
            context.delete(items[index])
        }
        project.touch()
    }
}

#Preview {
    let container = ArchisignStore.preview
    let project = try! container.mainContext.fetch(FetchDescriptor<Project>()).first!
    return NavigationStack {
        ProjectDetailView(project: project)
    }
    .environment(SiteCapture())
    .modelContainer(container)
}
