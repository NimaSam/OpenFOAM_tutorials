# OpenFOAM v2512 Tutorials

This is the active tutorial set for the current book text. It was initialized
from the previous OpenFOAM-9 cases and should be migrated and tested
chapter-by-chapter for OpenFOAM v2512 compatibility.

Chapter 8, `coFlowFlame2D`, has passed preprocessing, full mesh checks,
short serial and four-process parallel solver runs, and reconstruction with
OpenFOAM v2512. This is a startup-compatibility check, not validation of the
complete combustion solution.

Run the repository structure checker from the repository root:

```bash
tools/check_tutorials.sh
```
