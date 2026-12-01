# Two-part snap-fit trial

This disposable fixture checks that the workstation can run a contact and retention study. It is not a production latch.

## Geometry

- Fixed catch: 40 × 20 × 5 mm plate with a 2 mm high hook.
- Flexible tab: 25 × 8 × 2 mm cantilever with a 0.8 mm hook and 1 mm root fillet.
- Start with 0.2 mm nominal interference in the direction of tab deflection. Name the tab/catch contact faces.

Use a known, licensed material model. These dimensions are only a smoke specimen; they do not set a safe retention target.

## Actions

1. Create separate `.SLDPRT` parts and a mated `.SLDASM`. Run interference detection and document the intended hook overlap.
2. Create a nonlinear static study with large displacement and local contact at the two hook faces. Fix the catch's mounting face. Move the tab's mounting face through insertion, unload to zero applied displacement, then pull in reverse.
3. Plot reaction force against travel and save the seated state. Check contact pressure and root strain/stress. Repeat with a finer contact-region mesh.

**Pass for environment validation:** native study opens, meshes, solves all three phases, and produces a force–travel curve plus a seated contact state. **Do not report a usable retention force** if the study is missing, fails to converge, or lacks suitable material data.
