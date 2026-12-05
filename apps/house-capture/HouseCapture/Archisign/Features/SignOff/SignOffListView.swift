import SwiftUI
import SwiftData

struct SignOffListView: View {
    let project: Project

    @Environment(\.modelContext) private var context
    @State private var newApproval: Approval?

    var body: some View {
        let approvals = project.sortedApprovals

        List {
            ForEach(approvals) { approval in
                NavigationLink {
                    ApprovalDetailView(approval: approval)
                } label: {
                    ApprovalRow(approval: approval)
                }
            }
            .onDelete { offsets in
                for index in offsets { context.delete(approvals[index]) }
            }
        }
        .overlay {
            if approvals.isEmpty {
                ContentUnavailableView {
                    Label("No sign-off requests", systemImage: "signature")
                } description: {
                    Text("Create a request, then hand the device to your client to review and sign.")
                } actions: {
                    Button("New request", action: createApproval)
                        .buttonStyle(.borderedProminent)
                }
            }
        }
        .navigationTitle("Client sign-off")
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(action: createApproval) {
                    Label("New request", systemImage: "plus")
                }
            }
        }
        .navigationDestination(item: $newApproval) { approval in
            ApprovalDetailView(approval: approval)
        }
    }

    private func createApproval() {
        let approval = Approval(title: "\(project.status.title) approval")
        approval.signerName = project.client
        context.insert(approval)
        approval.project = project
        project.touch()
        newApproval = approval
    }
}

struct ApprovalRow: View {
    let approval: Approval

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(approval.title)
            HStack {
                ApprovalStatusBadge(status: approval.status)
                if let signedAt = approval.signedAt {
                    Text(signedAt, format: .dateTime.day().month().year())
                        .foregroundStyle(.secondary)
                }
            }
            .font(.caption)
        }
    }
}

struct ApprovalStatusBadge: View {
    let status: ApprovalStatus

    // Plain HStack rather than Label: inside List/Form rows a Label gets row-style icon
    // spacing and, in a trailing position, inflates the row height.
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: symbol)
            Text(status.title)
        }
        .foregroundStyle(color)
    }

    private var symbol: String {
        switch status {
        case .pending: "clock"
        case .approved: "checkmark.seal.fill"
        case .changesRequested: "arrow.uturn.backward.circle"
        }
    }

    private var color: Color {
        switch status {
        case .pending: .orange
        case .approved: .green
        case .changesRequested: .red
        }
    }
}
