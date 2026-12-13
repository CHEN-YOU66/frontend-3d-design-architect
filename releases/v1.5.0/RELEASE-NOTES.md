# Frontend 3D Design Architect v1.5.0

**Release date:** 2026-12-13  
**Release type:** capability expansion

## What changed

v1.5.0 extends the Skill along two deliberately separate experience tracks:

- **Immersive 3D Experiences:** page-scale spatial storytelling, scene planning, camera choreography, environment lighting, particles, transitions, progressive enhancement, and performance budgets.
- **Interactive 3D Objects:** object-scale depth, parallax, pointer-driven tilt, dynamic light response, holographic materials, state-driven interaction, and renderer selection.

## New and expanded assets

- Shader & Material Laboratory reference.
- Holographic Card pattern with GLSL vertex/fragment shader examples and parameter schema.
- Immersive World pattern guide.
- AI Card and Immersive World test fixtures.
- Experience-build-plan JSON Schema and validator.
- Expanded design decision and visual evaluation profiles.
- Active Theory / ATLAB benchmark dossier with evidence boundaries and anti-copy guidance.

## Validation

The packaged checks reported for this release:

- Skill structure and Markdown reference validation: passed.
- Existing intelligence-tool smoke tests: passed.
- Experience-plan tests: 5/5 passed.
- Experience-plan JSON Schema fixtures: 8 passed.
- AI Card and Immersive World fixtures: passed.
- ZIP integrity check: passed.

## Validation boundaries

This release has not yet been certified by a real browser GPU run or a cross-device visual-regression session. The GLSL example is a reusable implementation starting point; shader compilation and target-device rendering must be tested in the consuming project. The reference dossier distinguishes observed public material from inferred implementation details.

## Upgrade notes

Keep the Skill's two tracks separate during project planning. Choose CSS 3D for lightweight DOM-based cards, a shared shader canvas for many related effects, and Three.js / React Three Fiber when actual 3D geometry, depth, shadows, or scene composition are required. Always define a non-WebGL fallback and a mobile performance budget.
