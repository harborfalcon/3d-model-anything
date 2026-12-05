import SwiftUI
import SwiftData
import PencilKit

/// Edit a sign-off request, capture the client's signature, and export the result as a PDF.
struct ApprovalDetailView: View {
    @Bindable var approval: Approval

    @State private var signature = PKDrawing()
    @State private var signatureCanvasID = UUID()
    @State private var pdfURL: URL?
    @State private var exportError: String?

    private var hasSignature: Bool { !signature.strokes.isEmpty }

    var body: some View {
        Form {
            Section("Request") {
                TextField("Title", text: $approval.title)
                TextField("What is the client approving?", text: $approval.summary, axis: .vertical)
                    .lineLimit(3...10)
            }

            if approval.status == .pending {
                signingSections
            } else {
                outcomeSection
            }

            Section {
                if let pdfURL {
                    ShareLink(item: pdfURL) {
                        Label("Share PDF", systemImage: "square.and.arrow.up")
                    }
                }
                Button(action: exportPDF) {
                    Label(pdfURL == nil ? "Create PDF" : "Recreate PDF", systemImage: "doc.richtext")
                }
            } header: {
                Text("Document")
            } footer: {
                Text("Includes the project details, this request, every sketch and the signature.")
            }
        }
        .navigationTitle(approval.title)
        .navigationBarTitleDisplayMode(.inline)
        .alert("Couldn't create the PDF", isPresented: Binding(
            get: { exportError != nil },
            set: { if !$0 { exportError = nil } }
        )) {
            Button("OK") {}
        } message: {
            Text(exportError ?? "")
        }
    }

    @ViewBuilder
    private var signingSections: some View {
        Section {
            TextField("Client name", text: $approval.signerName)
                .textContentType(.name)
            PencilCanvas(drawing: PKDrawing(), showsToolPicker: false) { drawing in
                signature = drawing
            }
            .id(signatureCanvasID)
            .frame(height: 180)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 10))
            .overlay(RoundedRectangle(cornerRadius: 10).strokeBorder(.quaternary))
            TextField("Comments (optional)", text: $approval.comment, axis: .vertical)
        } header: {
            Text("Client signature")
        } footer: {
            Text("Hand the device to your client to sign with a finger or Apple Pencil.")
        }

        Section {
            Button("Approve and sign") { record(.approved) }
                .disabled(!hasSignature || approval.signerName.trimmed.isEmpty)
            Button("Request changes", role: .destructive) { record(.changesRequested) }
            Button("Clear signature", action: clearSignature)
                .disabled(!hasSignature)
        }
    }

    private var outcomeSection: some View {
        Section("Outcome") {
            LabeledContent("Status") { ApprovalStatusBadge(status: approval.status) }
            LabeledContent("Client", value: approval.signerName)
            if let signedAt = approval.signedAt {
                LabeledContent("Date", value: signedAt, format: .dateTime)
            }
            if let data = approval.signatureData, let image = UIImage(data: data) {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(maxHeight: 120)
                    .padding(8)
                    .background(Color.white, in: RoundedRectangle(cornerRadius: 8))
            }
            if !approval.comment.isEmpty {
                Text(approval.comment)
            }
            Button("Reopen request", action: reopen)
        }
    }

    private func record(_ status: ApprovalStatus) {
        if hasSignature {
            let image = signature.lightImage(from: signature.bounds.insetBy(dx: -12, dy: -12))
            approval.signatureData = image.pngData()
        }
        approval.status = status
        approval.signedAt = Date()
        approval.project?.touch()
        pdfURL = nil
    }

    private func reopen() {
        approval.status = .pending
        approval.signatureData = nil
        approval.signedAt = nil
        clearSignature()
        pdfURL = nil
    }

    private func clearSignature() {
        signature = PKDrawing()
        signatureCanvasID = UUID()
    }

    private func exportPDF() {
        do {
            pdfURL = try SignOffDocument.makePDF(for: approval)
        } catch {
            exportError = error.localizedDescription
        }
    }
}
