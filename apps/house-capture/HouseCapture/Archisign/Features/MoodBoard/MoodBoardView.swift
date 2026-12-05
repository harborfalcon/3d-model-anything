import SwiftUI
import SwiftData
import PhotosUI

struct MoodBoardView: View {
    let project: Project

    @Environment(\.modelContext) private var context
    @State private var photoSelection: [PhotosPickerItem] = []
    @State private var isPickingPhotos = false
    @State private var editorKind: BoardItemKind?
    @State private var isImporting = false

    private let columns = [GridItem(.adaptive(minimum: 150), spacing: 12)]

    var body: some View {
        let items = project.sortedBoardItems

        ScrollView {
            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(items) { item in
                    BoardTile(item: item)
                        .contextMenu {
                            Button(role: .destructive) {
                                context.delete(item)
                            } label: {
                                Label("Delete", systemImage: "trash")
                            }
                        }
                }
            }
            .padding()
        }
        .overlay {
            if items.isEmpty && !isImporting {
                ContentUnavailableView(
                    "Empty mood board",
                    systemImage: "square.grid.2x2",
                    description: Text("Add reference photos, materials and notes.")
                )
            }
            if isImporting {
                ProgressView("Adding photos…")
                    .padding()
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
            }
        }
        .navigationTitle("Mood board")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Button { isPickingPhotos = true } label: {
                        Label("Photos", systemImage: "photo.on.rectangle")
                    }
                    Button { editorKind = .material } label: {
                        Label("Material", systemImage: "swatchpalette")
                    }
                    Button { editorKind = .note } label: {
                        Label("Note", systemImage: "note.text")
                    }
                } label: {
                    Label("Add", systemImage: "plus")
                }
            }
        }
        .photosPicker(isPresented: $isPickingPhotos, selection: $photoSelection, maxSelectionCount: 20, matching: .images)
        .onChange(of: photoSelection) { _, selection in
            guard !selection.isEmpty else { return }
            Task { await importPhotos(selection) }
        }
        .sheet(item: $editorKind) { kind in
            BoardItemEditor(kind: kind, project: project)
        }
    }

    @MainActor
    private func importPhotos(_ selection: [PhotosPickerItem]) async {
        isImporting = true
        defer {
            isImporting = false
            photoSelection = []
        }
        for pickerItem in selection {
            guard
                let data = try? await pickerItem.loadTransferable(type: Data.self),
                let jpeg = ImageProcessing.downscaledJPEG(data)
            else { continue }
            let item = BoardItem(kind: .photo)
            item.imageData = jpeg
            context.insert(item)
            item.project = project
        }
        project.touch()
    }
}

struct BoardTile: View {
    let item: BoardItem

    var body: some View {
        Color.clear
            .aspectRatio(1, contentMode: .fit)
            .overlay { content }
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay(alignment: .bottomLeading) {
                if item.kind != .note && !item.title.isEmpty {
                    Text(item.title)
                        .font(.caption.weight(.semibold))
                        .lineLimit(1)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 4)
                        .background(.ultraThinMaterial, in: Capsule())
                        .padding(8)
                }
            }
    }

    @ViewBuilder
    private var content: some View {
        switch item.kind {
        case .photo:
            if let data = item.imageData, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
            } else {
                Color.secondary.opacity(0.15)
            }
        case .material:
            ZStack(alignment: .topLeading) {
                Color(hex: item.colorHex) ?? Color.gray
                if !item.detail.isEmpty {
                    Text(item.detail)
                        .font(.caption)
                        .padding(8)
                        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 8))
                        .padding(8)
                }
            }
        case .note:
            ZStack(alignment: .topLeading) {
                Color.yellow.opacity(0.22)
                VStack(alignment: .leading, spacing: 6) {
                    if !item.title.isEmpty {
                        Text(item.title).font(.headline)
                    }
                    Text(item.detail).font(.callout)
                }
                .padding(12)
            }
        }
    }
}

struct BoardItemEditor: View {
    let kind: BoardItemKind
    let project: Project

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var context
    @State private var title = ""
    @State private var detail = ""
    @State private var color = Color(red: 0.76, green: 0.65, blue: 0.52)

    private var isMaterial: Bool { kind == .material }

    var body: some View {
        NavigationStack {
            Form {
                TextField(isMaterial ? "Material name" : "Title", text: $title)
                if isMaterial {
                    ColorPicker("Color", selection: $color, supportsOpacity: false)
                }
                TextField(isMaterial ? "Supplier, finish, product code…" : "Note", text: $detail, axis: .vertical)
                    .lineLimit(3...10)
            }
            .navigationTitle(isMaterial ? "New Material" : "New Note")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add", action: save)
                        .disabled(title.trimmed.isEmpty && detail.trimmed.isEmpty)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private func save() {
        let item = BoardItem(kind: kind, title: title.trimmed)
        item.detail = detail.trimmed
        if isMaterial { item.colorHex = color.hexString }
        context.insert(item)
        item.project = project
        project.touch()
        dismiss()
    }
}
