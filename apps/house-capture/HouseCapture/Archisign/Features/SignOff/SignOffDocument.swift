import UIKit

/// Builds a printable sign-off PDF: project details, the request, sketches, outcome and signature.
enum SignOffDocument {
    static func makePDF(for approval: Approval) throws -> URL {
        let page = CGRect(x: 0, y: 0, width: 595, height: 842) // A4 in points
        let margin: CGFloat = 48
        let contentWidth = page.width - margin * 2
        let project = approval.project

        let fileName = "\(project?.displayName ?? "Project") \(approval.title) sign-off".fileNameSafe
        let url = FileManager.default.temporaryDirectory
            .appendingPathComponent(fileName)
            .appendingPathExtension("pdf")

        let format = UIGraphicsPDFRendererFormat()
        format.documentInfo = [
            kCGPDFContextTitle as String: approval.title,
            kCGPDFContextCreator as String: "Archisign",
        ]
        let renderer = UIGraphicsPDFRenderer(bounds: page, format: format)

        try renderer.writePDF(to: url) { context in
            var y = margin
            context.beginPage()

            func ensureSpace(_ height: CGFloat) {
                if y + height > page.height - margin {
                    context.beginPage()
                    y = margin
                }
            }

            func drawText(_ string: String, font: UIFont, color: UIColor = .black, spacingAfter: CGFloat = 10) {
                guard !string.isEmpty else { return }
                let attributes: [NSAttributedString.Key: Any] = [.font: font, .foregroundColor: color]
                let text = string as NSString
                let options: NSStringDrawingOptions = [.usesLineFragmentOrigin, .usesFontLeading]
                let height = ceil(text.boundingRect(
                    with: CGSize(width: contentWidth, height: .greatestFiniteMagnitude),
                    options: options,
                    attributes: attributes,
                    context: nil
                ).height)
                ensureSpace(height)
                text.draw(with: CGRect(x: margin, y: y, width: contentWidth, height: height), options: options, attributes: attributes, context: nil)
                y += height + spacingAfter
            }

            func drawImage(_ image: UIImage, maxHeight: CGFloat) {
                guard image.size.width > 0, image.size.height > 0 else { return }
                let scale = min(contentWidth / image.size.width, maxHeight / image.size.height, 1)
                let size = CGSize(width: image.size.width * scale, height: image.size.height * scale)
                ensureSpace(size.height)
                image.draw(in: CGRect(x: margin, y: y, width: size.width, height: size.height))
                y += size.height + 16
            }

            func drawRule() {
                ensureSpace(20)
                UIColor.lightGray.setFill()
                UIRectFill(CGRect(x: margin, y: y + 6, width: contentWidth, height: 0.5))
                y += 20
            }

            drawText("ARCHISIGN · CLIENT SIGN-OFF", font: .systemFont(ofSize: 10, weight: .semibold), color: .gray, spacingAfter: 6)
            drawText(approval.title, font: .systemFont(ofSize: 24, weight: .bold))

            if let project {
                drawText(project.displayName, font: .systemFont(ofSize: 14, weight: .semibold), spacingAfter: 4)
                if !project.client.isEmpty {
                    drawText("Client: \(project.client)", font: .systemFont(ofSize: 12), spacingAfter: 4)
                }
                if !project.address.isEmpty {
                    drawText(project.address, font: .systemFont(ofSize: 12), color: .darkGray, spacingAfter: 4)
                }
                drawText("Stage: \(project.status.title)", font: .systemFont(ofSize: 12), color: .darkGray)
            }

            drawRule()
            drawText(approval.summary, font: .systemFont(ofSize: 12))

            for sketch in project?.sortedSketches ?? [] {
                guard let image = sketch.renderedImage() else { continue }
                drawText(sketch.title, font: .systemFont(ofSize: 13, weight: .semibold), spacingAfter: 6)
                drawImage(image, maxHeight: 380)
            }

            drawRule()
            drawText("Status: \(approval.status.title)", font: .systemFont(ofSize: 13, weight: .semibold))
            if let signedAt = approval.signedAt {
                let date = signedAt.formatted(date: .long, time: .shortened)
                let name = approval.signerName.isEmpty ? "Client" : approval.signerName
                drawText("\(name) — \(date)", font: .systemFont(ofSize: 12))
            }
            if let data = approval.signatureData, let signature = UIImage(data: data) {
                drawImage(signature, maxHeight: 90)
            }
            drawText(approval.comment, font: .italicSystemFont(ofSize: 12), color: .darkGray)
        }

        return url
    }
}
