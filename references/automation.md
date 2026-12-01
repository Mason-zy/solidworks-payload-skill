# SOLIDWORKS automation notes

The official [SOLIDWORKS Design API](https://help.solidworks.com/2026/english/api/sldworksapiprogguide/Welcome.htm?id=0) can create and edit parts, assemblies, and drawings. Here COM means Component Object Model, not a serial port. AI can call the API directly or through an MCP server. MCP is an adapter, not a source of CAD capability.

## Preflight

Check the installed release and license by launching the application when appropriate. Check the configured MCP tools, if any, against the specific task: sketch/features, separate native part saves, assembly insertion and mates, drawing views/annotations, file reopen/rebuild, interference, and Simulation study access. A server that can only open and export files is insufficient for an editable native assembly.

The repository's `check_environment.ps1` is deliberately read-only. It reports registered COM and installed files, and can inspect an existing running session. A COM registration or an installed Simulation add-in is not proof that the license is available. The official add-in instructions say to check **Tools > Add-Ins** for licensed add-ins; the API uses `GetAddInObject("SldWorks.Simulation")` after loading the add-in ([official guide](https://help.solidworks.com/2025/English/api/sldworksapiprogguide/Overview/Accessing_Add-ins.htm?format=P&value=)).

## Background versus visible control

The API has [`UserControlBackground`](https://help.solidworks.com/2025/English/api/sldworksapi/SolidWorks.Interop.sldworks~SolidWorks.Interop.sldworks.ISldWorks~UserControlBackground.html) and [`Visible`](https://help.solidworks.com/2023/english/api/sldworksapi/SOLIDWORKS.Interop.sldworks~SOLIDWORKS.Interop.sldworks.ISldWorks~Visible.html) controls. This is hidden desktop automation, not a guarantee of a fully unattended headless CAD kernel. The [official visibility note](https://help.solidworks.com/2025/english/api/sldworksapiprogguide/Overview/API_Functionality_Dependent_on_SolidWorks_Being_Visible.htm?id=1.4.1) specifically warns that drawing view updates may require a visible session. Verify native files by reopening them in a visible session.

## Community MCP

Community examples: [SW_MCP](https://github.com/d-veloping/SW_MCP) and [solidworks-mcp-server](https://github.com/AvishakeAdhikary/solidworks-mcp-server). They state that they control a running SOLIDWORKS session through COM. Evaluate actual tool coverage and compatibility; pin a version; run a disposable part/assembly/drawing probe before using project files. Avoid claiming a generic, official SOLIDWORKS MCP is present merely because a community server exists.

When an MCP is absent or incomplete, an official API macro or external COM client can still create the deliverable. Prefer explicit API return checks and reopen/rebuild checks over relying on UI appearance alone.
