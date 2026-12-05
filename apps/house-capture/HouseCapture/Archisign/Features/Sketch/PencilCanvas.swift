import SwiftUI
import PencilKit

/// A PencilKit canvas. It owns its drawing after creation and reports every change through `onChange`;
/// give it a new `.id` to reset it.
struct PencilCanvas: UIViewRepresentable {
    var drawing: PKDrawing
    /// Shows the system tool picker. When false the canvas uses a fixed black pen (for signatures).
    var showsToolPicker = true
    var onChange: (PKDrawing) -> Void

    func makeCoordinator() -> Coordinator {
        Coordinator(onChange: onChange)
    }

    func makeUIView(context: Context) -> PKCanvasView {
        let canvas = PKCanvasView()
        canvas.drawing = drawing
        canvas.delegate = context.coordinator
        canvas.drawingPolicy = .anyInput
        canvas.backgroundColor = .clear
        canvas.isOpaque = false
        // Plans and signatures are drawn on white, so keep ink colours from inverting in Dark Mode.
        canvas.overrideUserInterfaceStyle = .light

        if showsToolPicker {
            let toolPicker = context.coordinator.toolPicker
            toolPicker.addObserver(canvas)
            toolPicker.setVisible(true, forFirstResponder: canvas)
            DispatchQueue.main.async { canvas.becomeFirstResponder() }
        } else {
            canvas.tool = PKInkingTool(.pen, color: .black, width: 3)
        }
        return canvas
    }

    func updateUIView(_ canvas: PKCanvasView, context: Context) {
        context.coordinator.onChange = onChange
    }

    static func dismantleUIView(_ canvas: PKCanvasView, coordinator: Coordinator) {
        coordinator.toolPicker.setVisible(false, forFirstResponder: canvas)
        coordinator.toolPicker.removeObserver(canvas)
    }

    final class Coordinator: NSObject, PKCanvasViewDelegate {
        var onChange: (PKDrawing) -> Void
        let toolPicker = PKToolPicker()

        init(onChange: @escaping (PKDrawing) -> Void) {
            self.onChange = onChange
            super.init()
        }

        func canvasViewDrawingDidChange(_ canvasView: PKCanvasView) {
            onChange(canvasView.drawing)
        }
    }
}
