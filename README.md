# SOLIDWORKS payload design skill

A Codex skill for native SOLIDWORKS robot payload parts, assemblies, drawings, and mechanical validation. Its default deliverable is a compact SOLIDWORKS project: `.SLDPRT` parts, a mated `.SLDASM`, and necessary `.SLDDRW` drawings. Snap-fit work adds an explicit contact study and force results.

## Install the skill

Clone this repository into a Codex skills directory as `solidworks-payload-design`, or copy the folder there. The entry point is [SKILL.md](SKILL.md). SOLIDWORKS itself is a separate Windows application and must be installed and licensed locally to create native files.

## Check the environment

From Windows PowerShell:

```powershell
.\scripts\check_environment.ps1
.\scripts\check_environment.ps1 -ProbeRunning -ProbeCodexMcp -Json
```

The first command checks the registry and common template locations without starting SOLIDWORKS. The second also inspects an already running SOLIDWORKS session, whether the Simulation add-in is loaded, and Codex CLI MCP entries if the CLI is available. MCP connections in other AI hosts must be checked in those hosts. An unloaded add-in is not proof of a missing license.

For a small COM modeling test, open SOLIDWORKS and run in **Windows PowerShell 5.1** (`powershell.exe`):

```powershell
.\demos\create_smoke_part.ps1 -PartTemplate "C:\path\to\Part.prtdot" -OutputDirectory ".\demo-output"
```

This creates `smoke_plate.SLDPRT` with a 40 × 20 × 5 mm boss. Check that it reopens and has a sketch and boss feature. The script is a smoke test, not a production part generator. It has not been executed against an installed SOLIDWORKS in this repository's development environment.

## Snap-fit validation

Use [the small manual trial](demos/snap_fit_trial.md) to check contact and nonlinear analysis availability. It is a procedure, not a bundled solved model. The engineering workflow is in [references/snap_fit.md](references/snap_fit.md). A static screenshot, interference check, or Motion study alone does not establish insertion or retention force.

## Automation routes

The official SOLIDWORKS API is the underlying route. Community MCP servers can expose portions of that API to AI agents; examples include [SW_MCP](https://github.com/d-veloping/SW_MCP) and [solidworks-mcp-server](https://github.com/AvishakeAdhikary/solidworks-mcp-server). Neither project is bundled or automatically installed. Select one only after checking installed SOLIDWORKS version, commands needed for the current job, and a small native-file smoke test.

See [MCP setup and verification](references/mcp_setup.md) for a pinned, reproducible install route, limitations, troubleshooting and removal. See [automation notes](references/automation.md) for decision criteria.
