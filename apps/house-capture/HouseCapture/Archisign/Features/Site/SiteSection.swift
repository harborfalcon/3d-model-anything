import SwiftUI
import SwiftData

/// "Site" section of the project hub: the linked HouseCapture site with a preview, or ways to start one.
struct SiteSection: View {
    let project: Project

    @Environment(SiteCapture.self) private var siteCapture
    @Query private var projects: [Project]
    @State private var site: HouseProject?
    @State private var unlinkedSites: [HouseProject] = []
    @State private var importing = false

    var body: some View {
        Section {
            if let site {
                NavigationLink {
                    ProjectSiteScreen(siteID: site.id)
                } label: {
                    SiteRow(site: site)
                }
                .swipeActions {
                    Button("Unlink") { siteCapture.link(siteID: "", to: project) }
                }
            } else {
                if CaptureController.isSupported {
                    Button {
                        siteCapture.scanSite(for: project)
                    } label: {
                        Label("Scan the site", systemImage: "camera.metering.matrix")
                    }
                }

                Button {
                    importing = true
                } label: {
                    Label("Import a scan folder", systemImage: "square.and.arrow.down")
                }

                if !unlinkedSites.isEmpty {
                    Menu {
                        ForEach(unlinkedSites) { candidate in
                            Button(candidate.name) { siteCapture.link(siteID: candidate.id, to: project) }
                        }
                    } label: {
                        Label("Link existing scans", systemImage: "link")
                    }
                }
            }
        } header: {
            Text("Site")
        } footer: {
            if site == nil {
                Text(CaptureController.isSupported
                     ? "Scan room by room: layout, LiDAR mesh and reference photos, kept on this device."
                     : "Scanning needs an iPhone or iPad with LiDAR. On this device you can import a scan folder exported from Archisign.")
            } else {
                Text("Scans stay on this device. Share rooms from the site screen.")
            }
        }
        .task(id: "\(project.siteID)#\(siteCapture.generation)") { reload() }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.folder]) { result in
            switch result {
            case .success(let url): siteCapture.importScan(url, into: project)
            case .failure(let error): siteCapture.error = error.localizedDescription
            }
        }
    }

    private func reload() {
        site = SiteCapture.site(for: project)
        guard site == nil else { return }
        let linked = Set(projects.map(\.siteID))
        unlinkedSites = HouseProject.all().filter { !linked.contains($0.id) }
    }
}

private struct SiteRow: View {
    let site: HouseProject

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            if let active = site.rooms.first?.active, let session = site.session(active.session) {
                FieldworkThumbnail(folder: site.bundle(for: session).url, index: active.index)
                    .frame(height: 160)
                    .frame(maxWidth: .infinity)
            }
            VStack(alignment: .leading, spacing: 2) {
                Text(site.name)
                Text(summary)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 4)
    }

    private var summary: String {
        let rooms = site.rooms.count
        var text = rooms == 0 ? "No rooms yet" : "\(rooms) room\(rooms == 1 ? "" : "s")"
        if let last = site.sessions.map(\.startedAt).max() {
            text += " · scanned \(last.formatted(date: .abbreviated, time: .omitted))"
        }
        return text
    }
}
