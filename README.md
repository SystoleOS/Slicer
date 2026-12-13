# Slicer — SystoleOS fork

This is **not** the official Slicer repository.  It is the [SystoleOS](https://github.com/SystoleOS/guix-systole) fork of [Slicer/Slicer](https://github.com/Slicer/Slicer), 3D Slicer, the medical image computing platform.

SystoleOS packages Slicer in the [guix-systole](https://github.com/SystoleOS/guix-systole) Guix channel.  This fork is where the patches the channel applies are kept as git commits, on top of the exact upstream commit the package builds, so that they can be reviewed, rebased onto new upstream versions and contributed back upstream.

## Branches

| Branch | On top of (upstream) | guix-systole package | Vendored as |
|---|---|---|---|
| [`Systole-patches-5.12.4`](https://github.com/SystoleOS/Slicer/tree/Systole-patches-5.12.4) | `v5.12.4` | `slicer-5.12` (SDK) | `systole/systole/packages/patches/slicer-5.12/` |
| [`Systole-patches-5.12.4-runtime`](https://github.com/SystoleOS/Slicer/tree/Systole-patches-5.12.4-runtime) | `Systole-patches-5.12.4` | `slicer-5.12` (runtime patches on top of the SDK series) | `systole/systole/packages/patches/slicer-5.12/` |
| [`Systole-patches-preview`](https://github.com/SystoleOS/Slicer/tree/Systole-patches-preview) | Slicer `main` | `slicer-preview` (rebased onto Slicer main and force-pushed daily by the build hub) | `systole/systole/packages/patches/slicer-preview/` |
| [`Systole-patches-5.10.0`](https://github.com/SystoleOS/Slicer/tree/Systole-patches-5.10.0) | `v5.10.0` | `slicer-5.10` | `systole/systole/packages/patches/slicer-5.10/` |
| [`Systole-patches-5.8.1`](https://github.com/SystoleOS/Slicer/tree/Systole-patches-5.8.1) | `v5.8.1` | `slicer-5.8` | `systole/systole/packages/patches/slicer-5.8/` |
| `guix-systole-<module>-{module,scripted-module,cli}-<version>` | `v5.8.1` / `v5.10.0` | standalone module packages of Slicer 5.8 and 5.10 (`slicer-<module>-5.8`, ...) | `systole/systole/packages/patches/slicer-<version>/<module>/` |

In Slicer 5.12 the modules are built inside `slicer-5.12`, so its two branches carry the whole series; Slicer 5.8 and 5.10 build each module as its own package, from one branch per module.

`main`, `nightly-main` and the numbered branches (`5.0`, ..., `5.8`) follow upstream.

Branches under `archive/` are superseded patch branches, kept for their history.  Other branches come from upstream.

## Changing a patch

guix-systole does not fetch from this fork: it vendors the patches.  A patch branch is always the upstream commit plus exactly the vendored patches, so to change one:

1. commit on (or rebase) the patch branch;
2. regenerate the vendored series from it, e.g. `git format-patch --zero-commit --no-signature -o <guix-systole>/<dir> <upstream-commit>..<branch>`;
3. build the package and send the change to guix-systole.

## Contributing

Changes that make sense for everyone belong upstream: open them against [Slicer/Slicer](https://github.com/Slicer/Slicer).  Issues with the SystoleOS packaging go to [guix-systole](https://github.com/SystoleOS/guix-systole/issues).
