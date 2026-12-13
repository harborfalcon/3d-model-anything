# Product requirements document: Archisign

Status: **Draft v0.1 for founder review** · Last updated: 2026-12-12 · Phase: M0

## 1. Vision

Archisign is the spatial system of record for the built environment. A professional scans a space with an
iPhone or iPad, gets trustworthy, traceable measurements and an editable model, and turns them into plans,
CAD/BIM files, quantities, estimates and documentation. These connect to the tools the professional already uses.

**Positioning.** Today's market is split three ways (`docs/research/competitor-analysis.md`):
- Capture apps such as magicplan and Polycam make plans fast, but their accuracy claims are unvalidated and
  their CAD output is weak.
- Drafting services such as Twindo deliver CAD-grade files, but each takes days and costs extra per square foot.
- Workflow platforms such as CompanyCam and Procore have no spatial model.

Archisign combines **validated measurement**, **instant open-format CAD/BIM** and **workflow** on one canonical
model.

## 2. Principles

1. **Numbers you can defend.** Measurements are deterministic and carry their source, uncertainty and verification
   state. AI never invents a dimension. Accuracy is claimed only from published validation.
2. **One model, many outputs.** Every view and export comes from one Archisign Spatial Graph (ASG).
3. **Field-first.** Capture works offline, survives crashes and runs one-handed. The app explains when a device
   can't do something.
4. **Honest interoperability.** We use real formats via legitimate paths and disclose fidelity per target app.
   We never fake a format or an integration.
5. **Private by default.** Scans of homes are sensitive. Customer data is never used for AI training without opt-in.

## 3. Users and segments

The platform is modular, and industry workflow templates configure it (`industry-workflows.md`).
Segments: architects, interior and exterior designers, GCs, home builders, remodelers, K&B designers,
multifamily, multi-site retail, QSR, hospitality, fire safety, property and facility managers, real estate,
insurance adjusters, restoration, and the flooring, roofing, electrical, plumbing and HVAC trades.

The MVP beachhead is pending founder answer Q1. The recommendation is US residential remodelers and
design-build contractors plus interior and K&B designers.

**Primary personas for the MVP**

| Persona | Job to be done | Success looks like |
|---|---|---|
| Remodeler / estimator | Measure a kitchen or bath on the first visit and quote fast | Accurate plan + quantities in < 15 min on site; no return trip to re-measure |
| Interior / K&B designer | Get an editable, dimensioned plan into their design tool | DXF/IFC opens cleanly in their CAD tool with correct dimensions; 2020 Design path documented |
| Architect (as-built) | Existing-conditions model for design | IFC/DXF with walls, openings, levels; known uncertainty |

## 4. Product modes (information architecture)

The design system proposes three primary tabs: **Projects · Capture · Activity** (+ Search). Inside a project,
the modes are contextual (`docs/design/design-system.md`).

| Mode | Where | MVP | Notes |
|---|---|---|---|
| Smart Scan | Capture | ● | Existing engine + live dimensions |
| Quick Measure | Capture | ● | No scan required; live AR + measure-later depth photo |
| Object Scan | Capture | — | Object Capture; post-MVP |
| Measure in 3D | Project → Property | ● | Offline, snapping, provenance |
| Floor Plans | Project → Property | ● | 2D editor, elevations |
| Material Takeoff | Project → Property | ◐ | Takeoff-lite quantities; pricing in M6 |
| Site Documentation | Project | ◐ | Posed photos now; full suite in M5 |
| Estimates | Project | — | M6 |
| CAD Export | Project → Property | ◐ | Open formats; DWG/RVT/SKP/KIT later |
| Projects | Tab | ● | Existing SwiftData layer extended |

## 5. Functional requirements

Requirement IDs and definitions live in `docs/research/competitor-feature-matrix.md` (Appendix A).
`docs/product/feature-matrix.md` maps each one to a milestone, feasibility class, tasks and tests.
Detailed specifications:

| Area | Specification |
|---|---|
| Scanning | `docs/research/scanning-technologies.md`, `docs/architecture/reconstruction-pipeline.md` |
| Measurement (P0) | `docs/architecture/measurement-engine.md` |
| Semantic model | `docs/architecture/spatial-data-model.md` |
| Floor plans and exports | `docs/research/cad-format-feasibility.md`, `docs/research/2020-design-integration.md` |
| Estimating | REQ-EST-*; detailed spec at M6 start |
| Site documentation | REQ-DOC-*; detailed spec at M5 start |
| Integrations | `docs/research/integration-matrix.md` |
| Web / admin | `docs/architecture/system-design.md`, `api-specification.md` |
| Security and privacy | `docs/architecture/security.md`, `docs/research/legal-and-licensing.md` |

## 6. Non-functional requirements

| Area | Requirement |
|---|---|
| Accuracy | Displayed uncertainty must cover ≥ 90 % of field errors in validation (target 95 %). Tier thresholds in `validation-plan.md` |
| Capture integrity | A crash loses at most the room in progress; evidence files are written atomically |
| Performance | Live measurement labels at ≥ 10 Hz; plan editor interactions < 16 ms per frame on supported iPads; ASG v0 available < 10 s after a room finishes on device (target, to be benchmarked) |
| Offline | Every MVP feature works without network |
| Accessibility | VoiceOver for all measurements; Dynamic Type; WCAG AA contrast in light and dark mode |
| Privacy | No network calls before consent; App Privacy and Privacy Manifest accurate; account deletion in-app |
| Security | Tenant isolation via RLS; encrypted at rest and in transit; audited admin actions (from M4) |
| Licensing | No GPL/AGPL/LGPL in the iOS app; dependency licences checked in CI |
| Devices | LiDAR iPhone Pro / iPad Pro for full capture; non-LiDAR devices get the assisted tier and review |

## 7. Out of scope for v1

The list and its reasons are in `mvp-scope.md` §4. Main items: native DWG/RVT/SKP/KIT, human-assisted
Scan-to-CAD, laser meters (pending partner approval), estimates, the full site-documentation suite,
integrations beyond the own API, multi-floor GA and exteriors.

## 8. Success metrics (proposed)

* **Trust:** share of measurements with reference verification where |delta| ≤ displayed U95 (target ≥ 90 %).
* **Activation:** first complete scan → plan → export within the first session.
* **Time to plan:** median minutes from scan start to exported plan.
* **Export success:** share of exports opened without support tickets, tracked per target app.
* **Retention:** weekly active scanning users at 4 and 12 weeks in the beta cohort.
* **Disputes:** measurement-related support tickets per 100 scans.

## 9. Claims policy

The following must not appear in UI, docs or marketing without a validation record ID:
- "millimetre accuracy" or any accuracy figure
- "compliant with ANSI Z765 / IPMS / BOMA / RICS"
- "native Revit/AutoCAD/2020 file"
- "certified fire inspection" or "code compliant"
- "SOC 2"
- "AI-accurate estimate"

Fire-safety observations are documentation aids, not inspections. Estimates are editable drafts, not
authoritative prices.

## 10. Open questions

See `docs/development/m0-founder-questions.md` (Q1–Q14).
