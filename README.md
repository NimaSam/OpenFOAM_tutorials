# OpenFOAM Tutorials

This repository contains the tutorial cases used with the book
**OpenFOAM Training Through Problem Solving**. The examples cover
incompressible flow, two-phase flow, heat transfer, conjugate heat transfer,
rotating machinery, OpenFOAM programming, free-surface hydraulics, combustion,
urban wind flow, and particle flow.

## Current Structure

| Folder | Role | Status |
| --- | --- | --- |
| `OpenFOAM-v2512/` | Active tutorial set migrated from the OpenFOAM-9 book cases | Active migration |
| `Extra_tutorials/` | Independent supplementary tutorials with case-specific compatibility | Supplementary |
| `legacy/` | Previous OpenFOAM release folders, media, and support files | Preserved history |
| `tools/` | Repository maintenance scripts | Active |
| `tutorials.yml` | Machine-readable tutorial inventory | Active |

`OpenFOAM-v2512/` is the only top-level tutorial version intended for new work.
It was copied from the OpenFOAM-9 case set and should be migrated chapter by
chapter before being treated as fully validated for OpenFOAM v2512.

`Extra_tutorials/` is kept outside `legacy/` because these examples are
independent of the main book version tree. Some supplementary case names include
their tested OpenFOAM version, and each case should be migrated or documented on
its own terms.

## Chapter Index

| Chapter | Case | Main solver or topic | Canonical path |
| --- | --- | --- | --- |
| 1 | `cavityInChannel` | `icoFoam` | `OpenFOAM-v2512/chapter1/cavityInChannel` |
| 2 | `ellipsoidal` | `interFoam` | `OpenFOAM-v2512/chapter2/ellipsoidal` |
| 3 | `elbow` | `buoyantBoussinesqSimpleFoam` | `OpenFOAM-v2512/chapter3/elbow` |
| 4 | `multiRegionHeater` | `chtMultiRegionSimpleFoam` | `OpenFOAM-v2512/chapter4/multiRegionHeater` |
| 4 | `multiRegionHeaterFine` | `chtMultiRegionSimpleFoam` | `OpenFOAM-v2512/chapter4/multiRegionHeaterFine` |
| 5 | `propeller` | `simpleFoam` with MRF | `OpenFOAM-v2512/chapter5/propeller` |
| 6 | `heatedCavity` | Heat-transfer case setup | `OpenFOAM-v2512/chapter6/heatedCavity` |
| 6 | `icoHeatFoam` | Custom solver programming | `OpenFOAM-v2512/chapter6/icoHeatFoam` |
| 7 | `spillWay` | `interFoam` | `OpenFOAM-v2512/chapter7/spillWay` |
| 8 | `coFlowFlame2D` | `reactingFoam`; v2512 startup checked | `OpenFOAM-v2512/chapter8/coFlowFlame2D` |
| 9 | `pitzDaily3D` | `XiFoam`; v2512 startup checked | `OpenFOAM-v2512/chapter9/pitzDaily3D` |
| 10 | `coarse`, `fine` | Urban wind flow with `simpleFoam` | `OpenFOAM-v2512/chapter10` |
| 11 | `denseParticleFoam` | Particle flow in cyclone | `OpenFOAM-v2512/chapter11/denseParticleFoam` |

The machine-readable version of this index is kept in `tutorials.yml`.

## Requirements

The recommended learning environment is Ubuntu LTS with OpenFOAM installed from
the official distribution packages. The active top-level cases are being
migrated toward OpenFOAM v2512.

```bash
sudo apt-get install git
```

Follow the OpenFOAM v2512 installation instructions for your platform:

```text
https://www.openfoam.com/download/
```

Some cases use `swak4Foam` features. Install it only for chapters or variants
that require it:

```text
https://openfoamwiki.net/index.php/Installation/swak4Foam/Downloading#swak4Foam_development_version
```

## Running a Case

From inside a case folder:

```bash
./Allclean
./Allrun
```

Most case folders follow the standard OpenFOAM layout:

```text
0/
constant/
system/
Allrun
Allclean
```

Some chapters contain parent-level scripts that run more than one subcase. For
example, chapter 10 has `coarse` and `fine` case folders plus a parent
`Allrun`.

## Maintenance Workflow

Keep the active cases as reproducible inputs: initial fields, dictionaries,
geometry or imported meshes, solver sources, and run/clean scripts. Do not
commit generated time directories, processor directories, `constant/polyMesh`,
runtime-compiled `dynamicCode`, post-processing output, or logs. The active
cases generate or import their computational meshes through their run scripts.
Initial templates such as `0.org` and `0/alpha.water.org` are required inputs
and must be retained. Run `./Allclean` from the case before a fresh run.

1. Update the active `OpenFOAM-v2512/` case first.
2. Record the change in `tutorials.yml` when the case structure, solver, or
   dependency changes.
3. Run the structure checker:

   ```bash
   tools/check_tutorials.sh
   ```

4. Keep old release folders under `legacy/` unless intentionally restoring a
   compatibility version.
5. Treat `legacy/OpenFOAM-9/` as the source snapshot used to create the v2512
   migration.
6. Keep `Extra_tutorials/` independent unless a specific supplementary case is
   migrated into the active v2512 set.

## Citation

Please cite and refer to the guidebook whenever you use this material:

```text
http://dx.doi.org/10.13140/RG.2.2.25519.61601
```
