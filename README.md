# Frontend 3D Design Architect

**Release:** v1.4.0  
**Package format:** Agent Skills-style directory  
**Archive:** `releases/v1.4.0/frontend-3d-design-architect-v1.4.0.tar.xz` (distributed as 15 binary parts)

This repository publishes the v1.4.0 package. The complete Skill directory, references, schemas, datasets, scripts, tests, templates, and examples are contained in the archive.

## v1.4.0 capabilities

- **Reference Intelligence:** a provenance-labelled catalog of 3D web references, evidence grades, transferable lessons, and anti-copy boundaries.
- **Design Decision Engine:** a deterministic Python tool for assessing whether 3D is necessary and recommending an experience profile, renderer path, fidelity tier, look-development direction, and camera strategy.
- **Visual Evaluation Intelligence:** an evidence contract and evaluator that separates objective browser/runtime checks from vision-based design judgments, computes profile-weighted scores, and ranks repair issues.

## Download and reconstruct the release archive

The binary archive is stored as 15 ordered parts under `releases/v1.4.0/`. After downloading this repository (for example, with **Code → Download ZIP**) and extracting the repository snapshot, run PowerShell from the repository root:

```powershell
powershell -ExecutionPolicy Bypass -File .\RESTORE-RELEASE.ps1
```

The script joins the 15 parts in order and verifies the resulting archive's byte length and SHA-256 checksum. It writes:

```
releases/v1.4.0/frontend-3d-design-architect-v1.4.0.tar.xz
```

Then extract the package using Windows 10/11 tar:

```powershell
tar -xf .\releases\v1.4.0\frontend-3d-design-architect-v1.4.0.tar.xz
```

**Archive SHA-256**

`a8183ae35c4ecda2335291c89bc8c560644be2fa2977e5982eee214dc5b63cca`

The `.partNN` files are binary segments of one archive, not independently extractable packages.

## Validation

Before publication, the source ZIP passed its integrity check. The extracted Skill package passed:

```bash
python scripts/validate_skill.py .
python tests/test_intelligence_tools.py
```

The validator checked the required package structure, metadata, local references, schema/data shape, examples, and unresolved placeholders. The intelligence-tool tests passed reference lookup, design-decision fixtures, and visual-evaluator smoke tests.

The utilities use Python's standard library. The visual evaluator validates submitted evidence and measurements; it does not independently inspect screenshot pixels.

## Install

Extract the reconstructed archive and copy the `frontend-3d-design-architect` directory to the Skills directory supported by your Agent host. For Codex, common locations are:

- `~/.agents/skills/frontend-3d-design-architect/`
- `<project>/.agents/skills/frontend-3d-design-architect/`

On Windows, the personal path is typically `%USERPROFILE%\.agents\skills\frontend-3d-design-architect\`.

See the packaged `README.md` and `SKILL.md` for the full workflow, invocation guidance, evidence policy, and limitations.