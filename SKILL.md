---
name: solidworks-payload-design
description: Create native SOLIDWORKS parts, mated assemblies, drawings, and task-specific mechanical simulation for robot payload mounts and snap-fit hardware. Use when the user wants an editable SOLIDWORKS deliverable, especially contact, insertion, or retention-force validation.
---

# SOLIDWORKS payload design

This is an agent-neutral workflow. Apply it in any agent host that can read this file; inspect that host's own tools, configuration, and permissions. No Codex-specific command or MCP server is required.

Produce an editable, reopenable SOLIDWORKS mechanical project. Treat screenshots and supplier CAD as evidence, not verified dimensions. Record every mounting datum and distinguish measured, supplier-published, and assumed values.

## Choose the control route

1. Inspect the local SOLIDWORKS version, license, templates, Simulation add-in, and available tools of the current agent host. On Windows `scripts/check_environment.ps1` can check the application; its Codex MCP probe is optional and host-specific. A COM registration does not establish that a nonlinear Simulation study can run.
2. Select a route by task capability: an existing MCP, the official COM/Simulation API through a macro or program, or an available desktop-control tool operating SOLIDWORKS. Different stages may use different routes. If installation is requested, follow [MCP setup](references/mcp_setup.md), matching the actual agent host. Never require MCP when direct control works.
3. When a CAD MCP lacks Simulation, follow [simulation fallback](references/simulation_fallback.md): use a capable Simulation API, or operate the SOLIDWORKS UI via the host's desktop tools. Inspect, solve and extract results. If the host cannot control the GUI, give precise manual steps and report pending work. Never claim an unrun study succeeded.
4. Prefer a visible session for final inspection; some API operations depend on visible UI. If no usable SOLIDWORKS installation is available, state which native outputs are pending. An exchange model is not evidence that native mates, drawings, or studies exist.

## Build and hand off

- Create separate `.SLDPRT` files for manufactured parts and keep imported supplier parts distinct. Build a `.SLDASM` with deliberate fixed/rotating/sliding mates and a stable datum scheme. Reopen and rebuild it; check missing references and interference.
- Produce `.SLDDRW` drawings for parts and assembly as requested, with critical dimensions, tolerances, materials, fasteners, and a BOM when useful. Review drawing views and export PDF/DXF only when requested or needed for handoff.
- A motion study answers kinematic questions. A contact or force claim needs a suitable SOLIDWORKS Simulation study. For clips, tabs, and snaps, read [snap-fit validation](references/snap_fit.md). Do not call a visual fit check or ordinary rigid-body motion a retention-force result.
- Save the minimum native project and a short evidence summary: source dimensions, assumptions, study setup, measured results, and unresolved physical validation. Keep helper scripts and supplier sources separate from the deliverable.

## Smoke demos

- `scripts/check_environment.ps1` inspects the local Windows environment without launching SOLIDWORKS.
- `demos/create_smoke_part.ps1` creates one native extruded test part through COM when SOLIDWORKS and a part template are available. Run it in an isolated output folder, then reopen the part in SOLIDWORKS.
- `demos/snap_fit_trial.md` is a manually constructed two-part contact and retention exercise, not a prebuilt study.

The reference files link official API and engineering documentation. Check version-specific signatures against the installed API help when automating a new release.
