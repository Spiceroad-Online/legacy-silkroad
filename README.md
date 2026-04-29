# legacy-silkroad

Archive of retired Spiceroad Silkroad projects.

This repository preserves the downstream snapshots from `C:\Dev\spiceroad\legacy` while keeping upstream git history available through git subtrees.

## Status

No new feature work should start here. These projects are kept for build archaeology, behavior comparison, and migration reference.

## Layout

| Path | Description |
| --- | --- |
| `InstallerWinForms/` | Retired WinForms installer, based on `Komiks8457/SRO_Installer` with Spiceroad downstream changes applied on top |
| `LauncherWPF/` | Retired WPF launcher, based on the `SilkroadLauncher/` project inside `JellyBitz/SilkroadLauncher`, with Spiceroad downstream changes applied on top |
| `Assets/` | Archived runtime payloads used by the legacy launcher |
| `legacy-silkroad.sln` | Convenience solution for opening both archived applications and the shared installer dependency in Visual Studio |

## Provenance

- `InstallerWinForms/` is a git subtree of `https://github.com/Komiks8457/SRO_Installer`.
- `LauncherWPF/` is a git subtree built from a history-preserving split of the `SilkroadLauncher/` subdirectory inside `https://github.com/JellyBitz/SilkroadLauncher`.
- After importing those upstream histories, the working tree was mirrored against the archived downstream folders in `C:\Dev\spiceroad\legacy` so this repository matches the retired local snapshots exactly.

Detailed import notes and refresh commands live in [docs/upstreams.md](docs/upstreams.md).

## Build Notes

- Both archived projects target `net48` / `x86`.
- The legacy snapshots were last maintained with Visual Studio 2022.
- Git LFS is required for committed archive payloads and binary dependencies in this repository.
- After cloning, run `git lfs pull` if your Git client did not fetch LFS content automatically.
- Build outputs (`bin/`, `obj/`, `Debug/`, `Release/`) are intentionally excluded from source control.

## Maintenance

Use [scripts/update-upstreams.ps1](scripts/update-upstreams.ps1) to refresh the subtree histories without re-deriving the workflow by hand.

Typical flow:

```powershell
pwsh ./scripts/update-upstreams.ps1
```

If you need to re-apply the archived downstream layer from the original local source, mirror the folders from `C:\Dev\spiceroad\legacy` back onto this repo and review the resulting diff before committing.

## Governance

- Contribution expectations live in [CONTRIBUTING.md](CONTRIBUTING.md).
- Security reporting guidance lives in [SECURITY.md](SECURITY.md).
- Support and issue-routing expectations live in [SUPPORT.md](SUPPORT.md).

## Licensing

This archive intentionally does not declare a single repo-wide root license.

The contents originate from multiple upstream projects and downstream historical snapshots with mixed provenance. Review upstream repositories and any project-level notices, such as [LauncherWPF/LICENSE](LauncherWPF/LICENSE), before redistributing or reusing code or assets from this repository.
