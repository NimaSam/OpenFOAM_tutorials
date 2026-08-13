# OpenFOAM v2512 Tutorials

This is the active tutorial set for the current book text. It was initialized
from the previous OpenFOAM-9 cases and should be migrated and tested
chapter-by-chapter for OpenFOAM v2512 compatibility.

Chapter 8, `coFlowFlame2D`, has passed preprocessing, full mesh checks,
short serial and four-process parallel solver runs, and reconstruction with
OpenFOAM v2512. This is a startup-compatibility check, not validation of the
complete combustion solution.

Chapter 9, `pitzDaily3D`, has passed preprocessing, full mesh checks, and a
short serial `XiFoam` run with OpenFOAM v2512. This verifies startup and
dictionary compatibility, not the complete LES combustion result.

Run the repository structure checker from the repository root:

```bash
tools/check_tutorials.sh
```
