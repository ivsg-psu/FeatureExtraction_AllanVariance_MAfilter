# Archive

Old copies, kept for the record. This folder is not on the MATLAB path; do not add it, or these files will hide the library's.

On 2026-12-25 this repo stopped using its own copies of eight shared Allan variance functions, and their five test scripts, and took them from the AllanVarianceClassLibrary repo instead (listed in `dependencies.json`; first release AVAR_2026_12_25, then AVAR_2026_12_25b). Compared on the same inputs, the copies and the library gave exactly the same results, with one exception: for flicker noise at an interval of one sample, the library's `fcn_AVAR_empiricalDOFofAVARofNoise` has a correction that the copy here lacks.

That comparison used interval lists that start at 1. According to the library's own records, old versions of `fcn_AVAR_favar`, such as the copy here, give wrong values without an error when the list starts at 4 or higher. Do not use the copy.
