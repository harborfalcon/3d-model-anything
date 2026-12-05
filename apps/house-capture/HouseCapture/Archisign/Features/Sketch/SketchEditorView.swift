import SwiftUI
import SwiftData
import PencilKit
import PhotosUI
import PDFKit
import UniformTypeIdentifiers

/// Full-screen PencilKit drawing, optionally over a plan, photo or the first page of a PDF.
struct SketchEditorView: View {
    @Bindable var sketch: Sketch

    @State private var initialDrawing = PKDrawing()
    @State private var backgroundImage: UIImage?
    @State private var hasLoaded = false
    @State private var canvasID = UUID()

    @State private var isPickingPhoto = false
    @State private var photoSelection: PhotosPickerItem?
    @State private var isImportingFile = false
    @State private var importError: String?
    @State private var isConfirmingClear = false

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                Color.white
                if let backgroundImage {
                    Image(uiImage: backgroundImage)
                        .resizable()
                        .scaledToFit()
                        .frame(width: geometry.size.width, height: geometry.size.height)
                }
                if hasLoaded {
                    PencilCanvas(drawing: initialDrawing) { drawing in
                        sketch.drawingData = drawing.dataRepresentation()
                        sketch.updatedAt = Date()
                    }
                    .id(canvasID)
                }
            }
            .onAppear { recordCanvasSize(geometry.size) }
            .onChange(of: geometry.size) { _, size in recordCanvasSize(size) }
        }
        .ignoresSafeArea(.container, edges: .bottom)
        .navigationTitle($sketch.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Menu {
                    Button { isPickingPhoto = true } label: {
                        Label("Photo or plan image", systemImage: "photo")
                    }
                    Button { isImportingFile = true } label: {
                        Label("PDF or image file", systemImage: "doc")
                    }
                    if backgroundImage != nil {
                        Button(role: .destructive) { setBackground(nil) } label: {
                            Label("Remove background", systemImage: "rectangle.slash")
                        }
                    }
                } label: {
                    Label("Background", systemImage: "photo.on.rectangle")
                }
            }
            ToolbarItem(placement: .primaryAction) {
                Button { isConfirmingClear = true } label: {
                    Label("Clear drawing", systemImage: "trash")
                }
            }
        }
        .confirmationDialog("Clear all strokes?", isPresented: $isConfirmingClear, titleVisibility: .visible) {
            Button("Clear drawing", role: .destructive, action: clearDrawing)
        }
        .photosPicker(isPresented: $isPickingPhoto, selection: $photoSelection, matching: .images)
        .onChange(of: photoSelection) { _, item in
            guard let item else { return }
            Task { await loadPhoto(item) }
        }
        .fileImporter(isPresented: $isImportingFile, allowedContentTypes: [.pdf, .image]) { result in
            importFile(result)
        }
        .alert("Couldn't import", isPresented: Binding(
            get: { importError != nil },
            set: { if !$0 { importError = nil } }
        )) {
            Button("OK") {}
        } message: {
            Text(importError ?? "")
        }
        .onAppear(perform: load)
    }

    private func load() {
        guard !hasLoaded else { return }
        initialDrawing = sketch.drawing
        backgroundImage = sketch.backgroundData.flatMap(UIImage.init(data:))
        hasLoaded = true
    }

    private func recordCanvasSize(_ size: CGSize) {
        guard size.width > 0, size.height > 0 else { return }
        if sketch.canvasWidth != Double(size.width) { sketch.canvasWidth = Double(size.width) }
        if sketch.canvasHeight != Double(size.height) { sketch.canvasHeight = Double(size.height) }
    }

    private func clearDrawing() {
        sketch.drawingData = nil
        sketch.updatedAt = Date()
        initialDrawing = PKDrawing()
        canvasID = UUID()
    }

    private func setBackground(_ data: Data?) {
        sketch.backgroundData = data
        sketch.updatedAt = Date()
        backgroundImage = data.flatMap(UIImage.init(data:))
    }

    @MainActor
    private func loadPhoto(_ item: PhotosPickerItem) async {
        defer { photoSelection = nil }
        guard
            let data = try? await item.loadTransferable(type: Data.self),
            let jpeg = ImageProcessing.downscaledJPEG(data, maxDimension: 3000)
        else {
            importError = "That photo couldn't be read."
            return
        }
        setBackground(jpeg)
    }

    private func importFile(_ result: Result<URL, Error>) {
        do {
            let url = try result.get()
            let isAccessing = url.startAccessingSecurityScopedResource()
            defer { if isAccessing { url.stopAccessingSecurityScopedResource() } }

            if UTType(filenameExtension: url.pathExtension)?.conforms(to: .pdf) == true {
                guard let page = PDFDocument(url: url)?.page(at: 0) else { throw ImportError.unreadable }
                // Rasterise the first page; multi-page plan sets are a later feature.
                let image = page.thumbnail(of: CGSize(width: 3000, height: 3000), for: .mediaBox)
                guard let data = image.pngData() else { throw ImportError.unreadable }
                setBackground(data)
            } else {
                let data = try Data(contentsOf: url)
                guard let jpeg = ImageProcessing.downscaledJPEG(data, maxDimension: 3000) else { throw ImportError.unreadable }
                setBackground(jpeg)
            }
        } catch {
            importError = error.localizedDescription
        }
    }

    private enum ImportError: LocalizedError {
        case unreadable
        var errorDescription: String? { "The file couldn't be opened as an image or PDF." }
    }
}

struct SketchRow: View {
    let sketch: Sketch

    var body: some View {
        Label {
            VStack(alignment: .leading, spacing: 2) {
                Text(sketch.title)
                Text(sketch.updatedAt, format: .relative(presentation: .named))
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        } icon: {
            Image(systemName: sketch.backgroundData == nil ? "scribble" : "map")
        }
    }
}
