---
name: solidworks-payload-design
description: Create native SOLIDWORKS parts, mated assemblies, drawings, and task-specific mechanical simulation for robot payload mounts and snap-fit hardware. Use when the user wants an editable SOLIDWORKS deliverable, especially contact, insertion, or retention-force validation.
---

# SOLIDWORKS payload design

Produce an editable, reopenable SOLIDWORKS mechanical project. Treat screenshots and supplier CAD as evidence, not verified dimensions. Record every mounting datum and distinguish measured, supplier-published, and assumed values.

## Choose the control route

1. Inspect the local SOLIDWORKS installation and version, active license, templates, Simulation add-in, and already configured SOLIDWORKS MCP. Run `scripts/check_environment.ps1` when using Windows PowerShell. A registered COM server alone does not establish that SOLIDWORKS or a Simulation study can run.
2. Use an already connected MCP if its actual tools can create and verify the required native parts, mates, drawings, and study. Otherwise use the official SOLIDWORKS COM API via a macro, C#, or PowerShell. If setup is part of the user's request, review and pin a compatible community MCP before installation. Do not let MCP availability change the deliverable or silently substitute a mesh/STEP export.
3. Prefer a visible SOLIDWORKS session for final assembly, drawing, and study inspection. Background automation is useful for some batch work, but some API functions depend on visible UI; see [automation notes](references/automation.md).
4. If no usable SOLIDWORKS installation is available, state which native outputs are pending. A neutral exchange model may be an intermediate artifact, never evidence that native mates, drawings, or Simulation studies exist.

## Build and hand off

- Create separate `.SLDPRT` files for manufactured parts and keep imported supplier parts distinct. Build a `.SLDASM` with deliberate fixed/rotating/sliding mates and a stable datum scheme. Reopen and rebuild it; check missing references and interference.
- Produce `.SLDDRW` drawings for parts and assembly as requested, with critical dimensions, tolerances, materials, fasteners, and a BOM when useful. Review drawing views and export PDF/DXF only when requested or needed for handoff.
- A motion study answers kinematic questions. A contact or force claim needs a suitable SOLIDWORKS Simulation study. For clips, tabs, and snaps, read [snap-fit validation](references/snap_fit.md). Do not call a visual fit check or ordinary rigid-body motion a retention-force result.
- Save the minimum native project and a short evidence summary: source dimensions, assumptions, study setup, measured results, and unresolved physical validation. Keep helper scripts and supplier sources separate from the deliverable.

## Smoke demos

- `scripts/check_environment.ps1` inspects the local Windows environment without launching SOLIDWORKS.
- `demos/create_smoke_part.ps1` creates one native extruded test part through COM when SOLIDWORKS and a part template are available. Run it in an isolated output folder, then reopen the part in SOLIDWORKS.
- `demos/snap_fit_trial.md` is a small two-part fixture for checking the contact/retention workflow and available solver before using a customer's design.

The official API and engineering references are linked in the two reference files. Check version-specific signatures against the installed API help when automating a new release.
