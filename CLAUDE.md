# MAFilter   (project code MAFLT)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-24. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: 🪟 MAFilter**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 🪟 MAFilter·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- (none: Sean Brennan, 2026-12-24)

## Git
- GitHub: ivsg-psu/FeatureExtraction_AllanVariance_MAfilter
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) No `LargeData/` folder yet. One tracked file is over the limit: `Images/ma_type1AreaOfAVARplusSignal.fig`, 42.4 MB, an approved exception (D002).

## Purpose
Studies the moving average (MA) filter with Allan variance (AVAR): how the area under the AVAR curve of the filter's error compares with its mean squared error (MSE), as the window length M changes. Two cases: a random walk input corrupted by white noise, and a constant input corrupted by random walk and white noise. (from Functions/script_AVAR_analyzeRWinMAfilter.m:2, Functions/script_AVAR_analyzeCONSTANTinMAfilter.m:2)
For whom: Sean's research group, as the record behind published work. (from D004)
State: all seven analysis scripts ran without errors on 2026-12-25 (hidden MATLAB R2025b).

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (the kit's start-up hook, installed on each computer, shows Claude the top of the handoff and the open work at session start).
- Paths on this computer (where this repo is, Claude's work folder `Project_MAFilter`, git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_MAFilter_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
Run `script_demo_MAFilter` first: it puts the folders on the path; no script in `Functions/` does. (from a search for `addpath`)
- Demo: `script_demo_MAFilter` (IVSG template v1.10), with a menu of three draft demos in `DemoScripts/`. Under `matlab -batch` the menu needs answers in advance: `setenv('MATLABFLAG_MAFILTER_DEMO_MENU_RESPONSES','1|2|3|q')`, about 85 s. (run 2026-12-25)
- Main analyses: `script_AVAR_analyzeRWinMAfilter` (100 iterations of 2^19 samples, 17 window lengths) and `script_AVAR_analyzeCONSTANTinMAfilter` (1 iteration). (from Functions/script_AVAR_analyzeRWinMAfilter.m:19, Functions/script_AVAR_analyzeCONSTANTinMAfilter.m:19)
- Full test suite: no test runner; the `script_test_fcn_AVAR_*.m` scripts are run one by one. Those of `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA` check numbers, and the three `script_test_fcn_MAFilter_demo*` check the demo functions copied from the template. The two `fcn_AVAR_RDelta*` tests check numbers too. The two `fcn_AVAR_generate*` tests hold no assertions, so a person judges their plots and printed messages. (from Functions/)
- Rebuild / batch: none. (from the file list)
- Needs the Statistics and Machine Learning Toolbox, for `normrnd` and `icdf`. (from Functions/fcn_AVAR_generateWhiteNoise.m:110, Functions/script_AVAR_demonstrateAVAROfMA.m:101)

## Layout (only what differs from the profile's standard)
- `Archive/`: old copies of shared functions, not on the path. Never add it to the path: it would hide the library's versions. (from Archive/README_ARCHIVE.md)
- Prefixes: `fcn_AVAR_` for the study's own and the library's functions, `fcn_MAFilter_` only for the three demo functions copied from the template. (from the file list)
- `Functions/`: functions, their test scripts, and the analysis scripts `script_AVAR_*.m`. (from the file list)
- `Images/`: figures as `.eps` and `.fig` pairs, named `ma_*`, saved by hand: no code writes them. Which script makes each: `Documents/Documentation_MAFilter_figureSources.md`. (from the file list and a search for save calls)
- `Data/`: only an unfilled template, `README_DATA.md`; all signals are synthesized. (from Data/README_DATA.md:8)
- `Utilities/`: git-ignored; made by the installer, with AVAR_2026_12_25b (AllanVarianceClassLibrary) and DebugTools, which that library needs. (from .gitignore:35, installed 2026-12-25)

## Single sources ("one list in one place")
- The demos in the menu: `demoList` in `script_demo_MAFilter.m`, an EDIT HERE block. Libraries to install: `dependencies.json`. (from the IVSG template)
- Input types and their error messages: the library's `fcn_AVAR_checkInputsToFunctions`. Every caller here repeats the message text it expects, so check both when the library changes. It accepts an unknown type name silently (W013). (from Functions/fcn_AVAR_mseMA.m:69)
- Noise model numbers (0, 1, 2): the header of `Functions/fcn_AVAR_avarMA.m`; `fcn_AVAR_mseMA` takes only 1 and 2. (from Functions/fcn_AVAR_avarMA.m:19, Functions/fcn_AVAR_mseMA.m:17)

## Conventions for this repo
- Units: time in s, sampling frequency in Hz, signal in a generic "unit"; white noise power spectral density in unit^2 s, random walk coefficient in unit/sqrt(s), AVAR and MSE in unit^2. No spatial axes. (from Functions/fcn_AVAR_avarMA.m:13, Functions/fcn_AVAR_generateWhiteNoise.m:13)
- Correlation intervals and window lengths are counts of samples; correlation *time* is in seconds. `fcn_AVAR_avarWhiteNoise` and `fcn_AVAR_avarRandomWalk` take time; the others take intervals. (from Functions/fcn_AVAR_avarWhiteNoise.m:13)
- Vectors are columns (N x 1, M x 1). (from Functions/fcn_AVAR_avarMA.m:15)
- An extra last input is a figure number that turns plotting on, except in `fcn_AVAR_mseMA`, where it is the time vector. (from Functions/fcn_AVAR_avarMA.m:23, Functions/fcn_AVAR_mseMA.m:20)

## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- AllanVarianceClassLibrary: installed from its release as listed in `dependencies.json`; the home of the shared `fcn_AVAR_*` functions. **Never copy or fix one here:** send a request to that repo, then take its next release. This repo's own functions are `fcn_AVAR_avarMA`, `fcn_AVAR_mseMA`, `fcn_AVAR_RDelta*` and `fcn_AVAR_generate*`, which the library does not have. (from D002; the file lists)
- FAVAR: about the fast AVAR function `fcn_AVAR_favar`, used here from the library; no code link to that repo. (from Functions/script_AVAR_analyzeRWinMAfilter.m:72)
- FIRandIIRfilters: five `fir_*` figures were once here and were removed in January 2024; where they went is not recorded. (from git log, c2f6c6e and 6d0c3c5)
- FeatureExtraction_DataClean_BreakDataIntoLaps: this repo began as a copy of it; its code was removed in September 2023, its README in December 2026. (from git log, eab4b8f)

## Glossary
- AVAR: Allan variance. FAVAR: a fast, recursive way to compute it when lengths are powers of 2. (from the library's fcn_AVAR_favar.m)
- MA filter, M: moving average filter and its window length in samples. (from Functions/script_AVAR_analyzeRWinMAfilter.m:105)
- Area of AVAR: the trapezoid sum of AVAR over the log2-spaced correlation intervals. (from Functions/script_AVAR_analyzeRWinMAfilter.m:123)
- LB, UB: lower and upper confidence bounds. (from Functions/script_AVAR_effectOfNoiseRatio.m:112)
- ACC, in "Plots for ACC": American Control Conference. (from D003, Functions/script_AVAR_analyzeRWinMAfilter.m:251)

## Gotchas
- What running would change on disk: the study's scripts and functions change nothing. `script_demo_MAFilter` keeps the menu's marks in `Data/answersSoFar_MAFilter_demo.mat` (git-ignored), downloads newer library releases into `Utilities/`, and may update the tracked file in `Installer/`, which is expected and is committed. (from a search of all `.m` files, script_demo_MAFilter.m)
- Every study script and older test script starts with `clear all`, `close all`, `clc`, so it wipes the workspace and closes all figures of the MATLAB it runs in. (from Functions/script_AVAR_analyzeRWinMAfilter.m:11)
- `fcn_AVAR_favar` and `fcn_AVAR_avar` never use the last data point; that is why callers append a dummy 0 to reach 2^p+1 points. (from the library's code, Functions/script_AVAR_analyzeRWinMAfilter.m:72)
- When the data length is not 2^p+1, `fcn_AVAR_favar` trims the data, with a warning, and keeps the caller's interval list. An interval too long for the data gives NaN, and correlation times must increase. (from the library's code and the Kit's note on AVAR_2026_12_25b)
- The first call of some library functions prints a long DebugTools warning about '_of' in a type text. It is harmless here (W013). (seen 2026-12-25)
