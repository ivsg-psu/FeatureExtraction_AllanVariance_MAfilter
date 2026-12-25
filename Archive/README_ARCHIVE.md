# Archive

Old copies, kept for the record. This folder is not on the MATLAB path; do not add it, or these files will hide the library's.

On 2026-12-25 this repo stopped using its own copies of eight shared Allan variance functions, and their five test scripts, and took them from the AllanVarianceClassLibrary repo instead (release AVAR_2026_12_25, listed in `dependencies.json`). Compared on the same inputs, the copies and the library gave exactly the same results, with one exception: for flicker noise at an interval of one sample, the library's `fcn_AVAR_empiricalDOFofAVARofNoise` has a correction that the copy here lacks.
