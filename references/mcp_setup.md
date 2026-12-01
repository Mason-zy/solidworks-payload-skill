# Windows: install and verify a SolidWorks MCP

## Before choosing

Inspect the current agent host's registered MCP servers and callable tools using that host's own interface; reuse an appropriate server. The environment script probes Codex CLI only when explicitly passed `-ProbeCodexMcp`; other hosts must be checked in their own configuration. Install and activate SOLIDWORKS first; MCP does not provide SOLIDWORKS or a Simulation license.

Example CAD candidate: [0xFFD/solidworks-mcp](https://github.com/0xFFD/solidworks-mcp), community software using local COM. Its author reports part, assembly, mate, drawing and interference tests on SOLIDWORKS 2026 SP4. **The author explicitly states it cannot run SOLIDWORKS Simulation.** Use the official add-in/API or evaluate another server for FEA. [soheil-mp/solidworks-mcp](https://github.com/soheil-mp/solidworks-mcp) reports nonlinear static and contact capabilities; its reported tests do not establish this specific insertion, release and pull-out history. Verify on the target installation.

## Pinned installation candidate

Prerequisites: Windows 10/11, licensed desktop SOLIDWORKS, Git, Python 3.10+ and `uv`. Inspect the candidate repository and dependencies before installing. The following pins source commit `9200325e4a49b67ee98097e9d4a3b2a9af92f555`, observed 2026-12-01; source pinning alone does not pin transitive packages. Check compatibility and the pinned source's README again when updating.

Validation status: the commit was fetched and dependency resolution started in an isolated environment, but package downloads stalled and installation was stopped. Installation, client registration and live COM connection have not yet passed an end-to-end check.

In PowerShell, choose an isolated workspace and run:

```powershell
uv tool install --from "git+https://github.com/0xFFD/solidworks-mcp.git@9200325e4a49b67ee98097e9d4a3b2a9af92f555" solidworks-mcp
solidworks-mcp doctor
```

Register the server with the actual agent host. The upstream executable supports stdio using `solidworks-mcp serve`; configure the host with the full path to the executable and `serve` as an argument according to that host's MCP documentation. Its `solidworks-mcp config` command prints example snippets. Use the current host only, preserve unrelated configuration, then restart/reload that host and inspect its actual tool list.

For example, **only for Codex CLI**, preview and then install the registration:

```powershell
solidworks-mcp install --client codex --dry-run
solidworks-mcp install --client codex
codex mcp list
```

The upstream installer documents a backup and `uninstall`; scope registration to the selected client. The server may launch SOLIDWORKS on its first call; use its `--no-launch` setting to require an existing session. Set an isolated workspace and allowed roots. Do not duplicate an appropriate server or silently overwrite another configuration. MCP is optional: use [simulation fallback](simulation_fallback.md) if the server cannot perform a required operation.

## Verify, then use

1. Open licensed SOLIDWORKS. Confirm the actual MCP tool inventory and use a read-only status call. A configured entry or running process alone is not a successful COM connection.
2. In a disposable directory create and save a part; check dimensions and feature tree. Create a second part, an assembly mate and drawing. Reopen native files and inspect references and drawing views. Check interference on a deliberately intersecting pair.
3. Separately check `Tools > Add-Ins > SOLIDWORKS Simulation`, then create a nonlinear study to determine the local license. Test local contact, prescribed displacement with time curve and release, solution history, force results, and state continuity before claiming snap-fit automation works.
4. Record installed versions, server commit, capabilities and failures. If the server lacks Simulation operations, use the SOLIDWORKS Simulation UI or version-matched Simulation API and report any manual steps.

Troubleshooting: missing registration → verify installed executable and activation; doctor fails → inspect Python/COM and templates; tools missing → restart the correct client; add-in not loaded → inspect add-in and license; blocked file path → configure an allowed workspace. Registration and a loaded add-in alone do not establish a nonlinear license or successful solve.

## Remove

Consult the pinned upstream help and run `solidworks-mcp uninstall` with client selection if supported; inspect the resulting config. Remove the tool with `uv tool uninstall solidworks-mcp` only when no longer used. Preserve user CAD and unrelated MCP configuration.
