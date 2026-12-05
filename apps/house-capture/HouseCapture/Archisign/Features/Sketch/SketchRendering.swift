import UIKit
import PencilKit

extension Sketch {
    var drawing: PKDrawing {
        guard let drawingData, let drawing = try? PKDrawing(data: drawingData) else { return PKDrawing() }
        return drawing
    }

    /// Background and strokes composed the way the editor lays them out, on white.
    /// Returns nil for a sketch with nothing on it.
    func renderedImage(scale: CGFloat = 2) -> UIImage? {
        let drawing = self.drawing
        let background = backgroundData.flatMap(UIImage.init(data:))

        let rect: CGRect
        if canvasWidth > 0, canvasHeight > 0 {
            rect = CGRect(x: 0, y: 0, width: canvasWidth, height: canvasHeight)
        } else if !drawing.bounds.isEmpty {
            rect = drawing.bounds.insetBy(dx: -24, dy: -24)
        } else {
            return nil
        }
        if drawing.bounds.isEmpty && background == nil { return nil }

        let format = UIGraphicsImageRendererFormat()
        format.scale = scale
        return UIGraphicsImageRenderer(bounds: rect, format: format).image { context in
            UIColor.white.setFill()
            context.fill(rect)
            if let background {
                background.draw(in: ImageProcessing.aspectFitRect(for: background.size, in: rect))
            }
            drawing.lightImage(from: rect, scale: scale).draw(in: rect)
        }
    }
}
