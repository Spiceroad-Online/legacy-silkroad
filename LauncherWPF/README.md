# LauncherWPF (retired legacy launcher)

This project is retained only as a legacy/reference implementation.

## Status

- no new feature work should start here
- the active launcher is [../LauncherWinUI/README.md](../LauncherWinUI/README.md)
- this project remains only to compare old launcher behavior, preserve reference assets, or extract still-needed legacy flows
- it is an archive candidate and is no longer part of the preferred day-to-day solution surface

## When to open it

Open this project only when you are intentionally doing one of the following:

- comparing legacy launcher behavior against `LauncherWinUI`
- migrating a still-needed legacy workflow into the maintained launcher
- auditing historical resources or implementation details before archival

## Build note

`LauncherWPF` remains a `net48` / `x86` WPF project.

Because the preferred working surface is now [../client.active.slnf](../client.active.slnf), use the full [../client.sln](../client.sln) only when you intentionally need this retired project.

## Archive direction

Once any remaining reference value has been exhausted, this project should move out of the mainline repository path or into a dedicated archive surface.
