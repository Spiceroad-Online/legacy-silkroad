# Contributing

This repository is an archive of retired Spiceroad legacy projects.

That means changes should be conservative, traceable, and easy to audit.

## What Changes Are Appropriate

Appropriate changes include:

- documentation corrections
- provenance or subtree maintenance updates
- build or tooling fixes needed to keep the archive usable
- archival housekeeping such as solution files, metadata, or Git LFS maintenance

Inappropriate changes include:

- new end-user features
- product redesigns
- refactors that change behavior without a clear archival need
- speculative modernization work better suited for an actively maintained replacement repository

## Expected Workflow

1. Keep upstream history intact when refreshing imported projects. Use the documented subtree workflow in [docs/upstreams.md](docs/upstreams.md).
2. Preserve downstream archival snapshots unless there is a clear reason to change them.
3. Keep large binary payloads in Git LFS according to [.gitattributes](.gitattributes).
4. Prefer small, reviewable commits with a clear provenance trail.

## Pull Request Guidance

- State whether the change affects upstream subtree content, downstream archived content, or repo-level metadata.
- Mention any validation you ran.
- If you update imported sources, describe how you preserved provenance.

## Scope Reminder

If the change is really a new launcher or installer feature, it should usually go to the maintained replacement project instead of this archive.