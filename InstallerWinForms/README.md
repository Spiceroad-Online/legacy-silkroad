# InstallerWinForms (retired legacy installer)

This project is retained only as a legacy/reference implementation.

## Status

- no new installer feature work should start here
- the maintained installer surface is `InstallerWinUI`
- this project remains only for historical comparison, reference packaging behavior, or staged archival
- it is retired from the preferred day-to-day solution surface

## When to open it

Open this project only when you intentionally need to:

- compare legacy installer behavior against `InstallerWinUI`
- recover or document an old packaging workflow before replacing it
- inspect historical resources or naming before archive removal

## Build note

`InstallerWinForms` remains a `net48` / `x86` Windows Forms project.

Because the preferred working surface is now [../client.active.slnf](../client.active.slnf), use the full [../client.sln](../client.sln) only when you intentionally need this retired project.

## Archive direction

Once the remaining historical/reference value has been captured, this project should move out of the mainline repository path or into a dedicated archive surface.
