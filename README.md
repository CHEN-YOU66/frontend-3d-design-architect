# Frontend 3D Design Architect

**Release:** v1.4.0  
**Package format:** Agent Skills-style directory  
**Release archive:** [frontend-3d-design-architect-v1.4.0.zip](releases/v1.4.0/frontend-3d-design-architect-v1.4.0.zip)

This repository publishes the v1.4.0 package of Frontend 3D Design Architect. The complete directory structure, references, schemas, datasets, scripts, tests, templates, and examples are included in the release archive.

## v1.4.0 capabilities

- **Reference Intelligence:** a provenance-labelled catalog of 3D web references, evidence grades, transferable lessons, and anti-copy boundaries.
- **Design Decision Engine:** a deterministic Python tool for assessing whether 3D is necessary and recommending an experience profile, renderer path, fidelity tier, look-development direction, and camera strategy.
- **Visual Evaluation Intelligence:** an evidence contract and evaluator that separates objective browser/runtime checks from vision-based design judgments, computes profile-weighted scores, and ranks repair issues.

## Validation

The archive was checked for ZIP integrity. The following local checks passed before publication:

```bash
python scripts/validate_skill.py .
python tests/test_intelligence_tools.py
```

The utilities use Python's standard library. The visual evaluator validates submitted evidence and measurements; it does not independently inspect screenshot pixels.

## Install

Extract the release archive and copy the `frontend-3d-design-architect` directory to the Skills directory supported by your Agent host. For Codex, common locations are:

- `~/.agents/skills/frontend-3d-design-architect/`
- `<project>/.agents/skills/frontend-3d-design-architect/`

On Windows, the personal path is typically `%USERPROFILE%\.agents\skills\frontend-3d-design-architect\`.

See the packaged `README.md` and `SKILL.md` for the complete workflow, invocation guidance, evidence policy, and limitations.