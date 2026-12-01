# Manual two-part snap-fit trial

This is a proposed exercise, not a prebuilt or validated model. Build it in a disposable folder using licensed SOLIDWORKS Simulation nonlinear analysis. Record exact dimensions, axes, material and contact geometry; adapt model and travel after checking clearance and convergence.

Make a cantilever tab roughly 25 × 8 × 2 mm with a 1 mm root fillet and a 0.8 mm hook, and a separate fixed catch on a 40 × 20 × 5 mm plate. Choose a mating ramp and catch ledge that allow the tab to deflect sideways. Start unengaged without interpenetration. Seated hook overlap in the flex direction is nominally 0.2 mm; this is not initial interpenetration.

Use a known material dataset and realistic friction. These illustrative numbers have not been shown to solve or produce a given force. They do not define a production latch or acceptance force.

1. Save separate native parts and their assembly. Identify X as insertion direction and Y as flex direction. Constrain the real catch and tab mounts without preventing the hook flexing.
2. Create a nonlinear static study with large displacement, local contact and intermediate result/restart storage. Use the documented Force control solver for contact, and impose X displacement as the boundary condition; verify the installed version. Starting unengaged, use a time curve to advance through the catch, hold at seated travel, and reverse X until pull-out. Determine travel from geometry. Allow the tab to rebound in Y at the hold; do not prescribe Y displacement at the hook.
3. If a prescribed DOF must be free, choose `Off` in its time curve, not a zero multiplier, and check remaining restraints prevent rigid-body drift. Save and inspect the seated step before reversing; if using separate studies ensure a supported restart carries the deformed state and contact history.
4. Inspect true-scale deformation and contact pressure at insertion peak, seated hold and pull-out. In Results > List Result Force select Reaction force on the driven face and graph signed X over time. Export and pair it with imposed X displacement. Obtain local contact force separately.
5. Refine contact/root mesh and time increments; compare peak forces and root strain. Save assembly, study and solver data.

**Environment pass:** study opens, all phases converge, seated contact is visible, and a signed force–travel curve can be recovered and reproduced with a finer mesh. Otherwise record the failure and do not claim a retention force.
