# Upstream Provenance

This repository was reconstructed from two inputs:

1. upstream git history from the original public repositories
2. downstream Spiceroad snapshots stored in `C:\Dev\spiceroad\legacy`

## Project Mapping

| Local path | Upstream source | Import strategy | Initial upstream ref |
| --- | --- | --- | --- |
| `InstallerWinForms/` | `https://github.com/Komiks8457/SRO_Installer` | direct subtree from repository root | `master` at `8fb06031ebd6321e47d61007cab711bc26bf11f2` |
| `LauncherWPF/` | `https://github.com/JellyBitz/SilkroadLauncher` | subtree from a split history of the `SilkroadLauncher/` subdirectory | upstream `master` at `461cbb017f0862d6d6ec1dbed3dc64e1d4b12f11`, split commit `b19c26bc55674cde1d7527f209680e90b07bcb81` |

## Initial Import Notes

The initial history import was created with git subtree merge commits in this repository:

- `InstallerWinForms/`: subtree add commit `df5a5951f686d8811de45f5c3f4533831833c329`
- `LauncherWPF/`: subtree add commit `af2b9057f0c2a12f11a3991479249bb19ae934c3`

After those subtree imports landed, the following directories were mirrored from the archived local source to reproduce the retired downstream state exactly:

- `C:\Dev\spiceroad\legacy\InstallerWinForms` -> `InstallerWinForms/`
- `C:\Dev\spiceroad\legacy\LauncherWPF` -> `LauncherWPF/`
- `C:\Dev\spiceroad\legacy\Assets` -> `Assets/`

Those mirrors were validated with `robocopy /MIR /L`, which returned exit code `0` for all three directories after the copy.

## Refresh Workflow

Use the automation script at `scripts/update-upstreams.ps1`.

What it does:

- ensures the upstream remotes exist in this repository
- pulls the latest `InstallerWinForms/` subtree directly from `Komiks8457/SRO_Installer`
- clones or refreshes a temporary copy of `JellyBitz/SilkroadLauncher`
- regenerates a split branch for the nested `SilkroadLauncher/` project
- pulls that split branch into the `LauncherWPF/` subtree

Run it from the repo root:

```powershell
pwsh ./scripts/update-upstreams.ps1
```

If you also need to refresh the downstream Spiceroad snapshot layer from the archived local source, mirror those source folders again after the subtree pull and review the resulting diff before committing.

## Why The Launcher Needs A Split

`JellyBitz/SilkroadLauncher` stores the actual WPF project under `SilkroadLauncher/` rather than at the repository root.

The split branch is used so that:

- the subtree lands directly at `LauncherWPF/`
- the imported history still belongs only to the launcher project
- future subtree pulls stay aligned with the directory layout used by the archived downstream snapshot