import Foundation
import SwiftData

/// A PencilKit drawing, optionally on top of a plan, photo or PDF page.
@Model
final class Sketch {
    var title: String = ""
    var createdAt: Date = Date()
    var updatedAt: Date = Date()

    /// Size of the canvas the strokes were drawn on, so the background can be lined up when exporting.
    var canvasWidth: Double = 0
    var canvasHeight: Double = 0

    /// `PKDrawing.dataRepresentation()`.
    @Attribute(.externalStorage) var drawingData: Data?
    /// Image (PNG/JPEG) shown under the strokes; PDFs are rasterised on import.
    @Attribute(.externalStorage) var backgroundData: Data?

    var project: Project?

    init(title: String) {
        self.title = title
    }
}
