# Work queue: MAFilter   (updated 2026-12-25)
Next IDs: Q009 · S001 · W013 · D005 · T001 · B004 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 The moving average filter results (mean squared error, Allan variance and area under it) are correct and can be reproduced from this repo's scripts.** Done when: every core function has a test that checks numbers, and each figure in `Images/` is matched to the script that makes it.
- **G2 A new reader can tell what this repo does and run its main analysis from the README alone.** Done when: the README describes this repo, and its first command runs without errors.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **AVAR**: Allan variance, a measure of how a signal's averages change with averaging length.
- **MA filter**: moving average filter; its window length is M samples.
- **MSE**: mean squared error of the filter output against the true input.
- **Shared functions**: the `fcn_AVAR_*` files copied here whose home is AllanVarianceClassLibrary (D002): all except `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA`.

## Priorities
*As of: 2026-12-25 00:37*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*
*This order is Claude's proposal.*

### #1 The repo follows the current IVSG template (v1.10)
*Sean asked on 2026-12-25 for the new repos to be brought in line with the template unattended. The change list is under Item notes.*
- **Status:** Now
- **Goal:** G2
- **What:** Main demo script with the standard setup block, installer, dependency list, demo menu functions, README and folders. The study scripts are not rewritten.
- **Why:** Every IVSG repo then starts the same way, from one script in the root.
- **How:** Copy the template's files by script, rename them for this repo, run their tests.
- **Then:** Sean merges, together with the demos.
- **Next by:** Claude
- **Next:** Make the copies on branch `claude/2026-12-24-figure-sources`.
- **Sean's part:** Unattended: merge when back
- **Duration:** Claude 40 min, Sean 10 min
- **Can start:** now
- **As of:** 2026-12-25 00:37
- **ID:** W011

### #2 Three short demos show what the repo does, in draft form
*The repo has long study scripts but nothing a newcomer can watch in a minute.*
- **Status:** Now
- **Goal:** G2
- **What:** Demos, played as panels: the filter's window length, what the filter does to Allan variance, and choosing the window from a single run.
- **Why:** Sean asked for the demonstration items "to at least draft form".
- **How:** By the template's demo rules; each under a minute, with an explanation file and a picture of its last panel.
- **Then:** Sean watches them and says what to change.
- **Next by:** Claude
- **Next:** Write them once W011's functions pass their tests.
- **Sean's part:** Light: watch three demos
- **Duration:** Claude 40 min, Sean 10 min
- **Can start:** after W011
- **As of:** 2026-12-25 00:37
- **ID:** W012

### #3 The faults in the shared functions are fixed at their source
*Three faults were found in functions this repo only copies, and sent to their home repo. It has taken the request: two were already absent from its newer versions, and the third is fixed on a branch there.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on AllanVarianceClassLibrary: REQ_MAFilter_W009, taken there as its W010 on 2026-12-24 at 23:38. Unclear errors for bad input: fixed on its branch, not released. Debug mode fault and flicker noise formula: not in its versions, so this repo's copies are older.
- **Why:** Fixing a copy here would make the two versions differ.
- **How:** That repo releases; this repo then copies the release's versions.
- **Then:** Claude updates the copies, reruns this repo's tests, and repeats the figure comparison of W010, since newer versions could change results.
- **Next by:** AllanVarianceClassLibrary
- **Next:** Release the fixes and add Done to the receipt.
- **Sean's part:** Light: merge the copies when they come
- **Duration:** Claude 15 min, Sean 5 min
- **Can start:** when that library has a release with the fixes
- **Waits on:** AllanVarianceClassLibrary
- **As of:** 2026-12-25 00:10
- **ID:** W009

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- none

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- none

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- 

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*
- **W011** change list (template v1.10; nothing is deleted):
  1. New `script_demo_MAFilter.m`: the template's main demo, with bootstrap v1.8 copied exactly (MUST 6).
  2. New `Installer/fcn_DebugTools_autoInstallRepos.m`: exact copy (MUST 6).
  3. New `dependencies.json`: `[]` until AllanVarianceClassLibrary is released (W009).
  4. New `Functions/fcn_MAFilter_demoPanels.m`, `_demoMenu.m`, `_demoIcon.m`, with their tests: copies, renamed (template v1.6 step).
  5. New `DemoScripts/` (W012) and `Images/README_IMAGES.md`.
  6. `.gitignore`: the demo menu's memory file.
  7. `README.md`: install steps, directories, dependencies, demos, release notes.
  8. Not changed: study scripts, shared functions and their tests, names and inputs of functions, figures in `Images/` (their names stay: they belong to the study, not to a document).
- **B001** (closed 2026-12-24) Negative mean squared error for a constant input. Repro: `fcn_AVAR_mseMA(0.0004,0.02,1024,0.02,2,0)` gave -0.0054; the constant input analysis held 86,217 negative entries. Cause: the formula held only at times at least as long as the window. Fix: `Functions/fcn_AVAR_mseMA.m` has the matching formula for earlier times, for a random walk that is zero at time 0 and exists before it, as the analysis script makes it. Guard: `script_test_fcn_AVAR_mseMA.m`, BUG W006.
- **B002** (closed 2026-12-24) Debug mode of `fcn_AVAR_avarMA` failed without a figure number. Cause: `fig_for_debug` was set but `fig_num` used. Fix: `Functions/fcn_AVAR_avarMA.m`. Guard: `script_test_fcn_AVAR_avarMA.m`, BUG W007.
- **B003** (closed 2026-12-24) The legend of figure 4 in the constant input analysis said 100 iterations while 1 was run. Fix: the legend is built from `number_of_iterations`. Checked by running the script and reading the legend; no kept test, since it is an analysis script. Not known: whether 100 iterations were meant.

## Finished (newest first)
- 2026-12-25 W010 Each figure in `Images/` is matched to its script by rerunning all seven scripts (`Documents/Documentation_MAFilter_figureSources.md`; D004).
- 2026-12-24 W003 The new README and the first batch are merged into `main` by Sean (70f2a8d).
- 2026-12-24 W002 The incomplete root script is removed (Q003 A, D003); it stays in the git history.
- 2026-12-24 W008 The 42 MB figure stays in git as an approved exception (Q004 A; `style_exceptions.md`).
- 2026-12-24 W007 Debug mode of `fcn_AVAR_avarMA` fixed (B002); the shared functions' part moved to W009.
- 2026-12-24 W006 The calculated mean squared error is never negative (B001).
- 2026-12-24 W005 The constant input figure states its real number of iterations (B003).
- 2026-12-24 W004 `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA` have tests that check numbers. The shared functions' tests still check nothing; they belong to AllanVarianceClassLibrary.
- 2026-12-24 W001 Flicker noise formula: jump at an interval of 1 confirmed by running; passed on in W009.
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
