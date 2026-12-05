import SwiftUI
import SwiftData
import AVFoundation

/// Runs the HouseCapture scanner for a project's site. One instance lives at the root of the app so
/// the full-screen capture survives navigation, and every screen reloads when a capture closes.
@MainActor
@Observable
final class SiteCapture {
    var capture: CaptureController?
    /// Bumped when a capture closes, so open site screens reload their rooms.
    var generation = 0
    var busy: String?
    var error: String?

    /// Creates the project's site on first use, then opens the scanner on it.
    func scanSite(for project: Project) {
        guard busy == nil else { return }
        busy = "Preparing…"
        Task {
            defer { busy = nil }
            do {
                try await CaptureReadiness.prepare()
                let site = try siteForScanning(project)
                let zoneID = site.zones.first?.id
                try? await Task.sleep(for: .milliseconds(300))
                capture = try CaptureController.start(houseID: site.id, zoneID: zoneID)
            } catch {
                self.error = error.localizedDescription
            }
        }
    }

    /// Matches `HouseScreen.onCapture`: scan another room, continue a room, or start a new area.
    func startCapture(houseID: String, zoneID: String?, newZone: String?, roomID: String?) {
        guard busy == nil else { return }
        busy = "Preparing…"
        Task {
            defer { busy = nil }
            do {
                try await CaptureReadiness.prepare()
                capture = try CaptureController.start(houseID: houseID, zoneID: zoneID, newZone: newZone)
                if let roomID, let room = try HouseProject.load(id: houseID).rooms.first(where: { $0.id == roomID }) {
                    capture?.selectedRoomID = room.id
                    capture?.roomName = room.name
                }
            } catch {
                self.error = error.localizedDescription
            }
        }
    }

    /// Imports an extracted room or session export (folder with manifest.json) as a new site and links
    /// it to the project. Used when the project has no site yet, e.g. on a device without LiDAR.
    func importScan(_ url: URL, into project: Project) {
        guard busy == nil else { return }
        busy = "Importing…"
        Task {
            defer { busy = nil }
            let access = url.startAccessingSecurityScopedResource()
            defer { if access { url.stopAccessingSecurityScopedResource() } }
            do {
                let id = try await Task.detached(priority: .userInitiated) { try ScanImport.importFolder(url) }.value
                link(siteID: id, to: project)
            } catch {
                self.error = error.localizedDescription
            }
        }
    }

    func link(siteID: String, to project: Project) {
        project.siteID = siteID
        project.touch()
        generation += 1
    }

    func captureClosed() {
        generation += 1
    }

    private func siteForScanning(_ project: Project) throws -> HouseProject {
        if let existing = Self.site(for: project) { return existing }
        var site = try HouseProject.create(name: project.displayName)
        _ = site.addZone(named: "Area 1")
        try site.save()
        link(siteID: site.id, to: project)
        return site
    }

    /// The project's linked site, or nil when none is linked or its folder was deleted.
    static func site(for project: Project) -> HouseProject? {
        guard !project.siteID.isEmpty else { return nil }
        return try? HouseProject.load(id: project.siteID)
    }
}

/// Hosts the capture screen and shared busy/error UI above the whole app.
struct SiteCaptureHost: ViewModifier {
    @Bindable var siteCapture: SiteCapture

    func body(content: Content) -> some View {
        content
            .environment(siteCapture)
            .overlay {
                if let busy = siteCapture.busy {
                    ProgressView(busy)
                        .padding(24)
                        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 12))
                }
            }
            .fullScreenCover(item: $siteCapture.capture, onDismiss: siteCapture.captureClosed) { controller in
                CaptureScreen(controller: controller) { siteCapture.capture = nil }
            }
            .alert("Something went wrong", isPresented: Binding(
                get: { siteCapture.error != nil },
                set: { if !$0 { siteCapture.error = nil } }
            )) {
                Button("OK") { siteCapture.error = nil }
                if AVCaptureDevice.authorizationStatus(for: .video) == .denied {
                    Button("Open Settings") {
                        if let url = URL(string: UIApplication.openSettingsURLString) { UIApplication.shared.open(url) }
                    }
                }
            } message: {
                Text(siteCapture.error ?? "")
            }
    }
}

/// HouseCapture's site screen (rooms, scan history, 3D preview, sharing) inside a project.
struct ProjectSiteScreen: View {
    let siteID: String
    @Environment(SiteCapture.self) private var siteCapture
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        HouseScreen(
            houseID: siteID,
            generation: siteCapture.generation,
            onCapture: siteCapture.startCapture,
            onGone: { dismiss() }
        )
    }
}
