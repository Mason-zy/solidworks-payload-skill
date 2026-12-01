# Snap-fit contact and retention validation

## Inputs and decision

Record target insertion and retention forces, service load direction, geometry and manufacturing tolerances, expected temperature, material stress–strain data at relevant strain rate, and friction range. Separate published measurements from assumptions. Agree acceptance criteria before solving. A screenshot or interference check does not establish force or long-term retention.

Verify the Simulation add-in and study license on the workstation. [Simulation Premium](https://www.solidworks.com/product/solidworks-simulation) provides nonlinear studies. Contact, large deflection, plasticity or changing support can require nonlinear analysis. If unavailable, deliver a geometry check or limited static screening labeled as such, with the nonlinear study pending.

## Build and solve

1. Model the flexible clip and catch as separate bodies in the actual assembly. Fix only the real mounting faces. Define insertion axis X and transverse flex axis Y. Start unengaged with clearance; intended engagement overlap is a design measure, not initial solid interpenetration. Use suitable material data, contact faces and realistic friction; do not bond the snap interface.
2. Create a nonlinear static study, enabling large displacement as appropriate. Define **local contact** between mating faces; inspect global/component settings for unintended bonding. Set small time increments and save intermediate results and restart data. Apply support and stabilization that represent the physical fixture.
3. Apply prescribed displacement to an appropriate mounting/pusher face along X, advancing the hook past the catch. Permit Y flexion except where physically constrained. Hold X at the inserted position while the hook rebounds in Y, and inspect deformed contact and engagement. Reversing X to zero would normally extract the part, not leave it seated.
4. To release a prescribed degree of freedom use the time-curve **Off** option where supported: a multiplier of zero fixes that DOF at zero, it does not free it. Avoid releasing all restraints and causing rigid-body drift. A continuing history is preferable; for restart, enable restart data before solving and verify deformed state and contact history carry over. Reverse X from the seated state until release or required travel.
5. Plot deformation at true scale at insertion peak, seated, and pull-out stages. Use Results > List Result Force > Reaction force on the driven constraint with X as reference direction and produce a time response graph. Export time, X displacement and signed X reaction to build force–travel curves. Do not confuse total contact normal force with axial pull-out force. Contact/Friction force and pressure plots inspect the interface; reaction forces are not calculated for rigid bodies.
6. Refine the hook, root fillet and contact mesh; compare a finer mesh and smaller step size using peak insertion force, retention force, and physically meaningful strain/stress away from singular constraints. Record changes; do not rely on a sharp-corner singular peak. Repeat relevant friction and worst-case tolerances. Record convergence, solver settings, contact setup and failed steps.

Nonlinear static time is generally a load-history parameter, not a real duration. Snap-through or snap-back can prevent convergence or skip an event; smaller increments, suitable control, and potentially nonlinear dynamic analysis may be needed. Failure to converge is not successful engagement.

## Evidence and acceptance

Save native model and study, solver/restart files as required by the installed version, mesh and force–travel exports, contact screenshots, assumptions and convergence comparison. A predicted pass requires seated engagement, reverse force meeting the specified requirement, and material strain/stress within the selected limit at relevant tolerances. Validate critical loads with physical insertion and pull tests; account for creep, fatigue and aging if relevant.

Official references: [prescribed displacement and Off](https://help.solidworks.com/2026/english/SolidWorks/cworks/t_Applying_Prescribed_Displacement.htm?id=26.15.4.9), [nonlinear restart](https://help.solidworks.com/2022/english/SolidWorks/cworks/IDH_HELP_NONLINEAR_SOLUTION.htm), [reaction force](https://help.solidworks.com/2025/English/SolidWorks/Cworks/HIDD_SIM_HELP_Result_Force.htm), [contact guidance](https://help.solidworks.com/2023/english/SolidWorks/cworks/c_Guidelines_Interaction_Conditions.htm?id=26.11.7), [control limits](https://help.solidworks.com/2010/English/SolidWorks/cworks/LegacyHelp/Simulation/AnalysisBackground/NonlinearAnalysis/Incremental_Control_Techniques.htm?id=8cde4488ace642d7a544f210a738c246).
