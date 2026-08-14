OpenFOAM v2512 chapter 11 contains two cyclone variants:

- cyclone-MPICCFoam uses MPPICFoam and the MP-PIC particle-stress model.
- cyclone-DPMFoam uses DPMFoam and explicit pair-collision models.

Both solvers read constant/kinematicCloudProperties.  Older OpenFOAM lines may
instead combine these approaches in denseParticleFoam and select the cloud type
inside a differently named cloud-properties dictionary.  That legacy layout is
not the active workflow for these v2512-facing cases.
