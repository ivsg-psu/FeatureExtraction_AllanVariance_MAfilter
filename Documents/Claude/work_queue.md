# Work queue: MAFilter   (updated 2026-12-29)
Next IDs: Q009 · S001 · W015 · D006 · T002 · B005 · L001 · R001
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
- **The library**: AllanVarianceClassLibrary, the home of the shared `fcn_AVAR_*` functions, installed here from its release.

## Priorities
*As of: 2026-12-25 01:33*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*
*This order is Claude's proposal.*

### #1 Three short demos show what the repo does, and the night's work is merged
*Three draft demos were written and run hidden, unattended. Nobody has watched them yet. They are on the branch with the template (W011) and the switch to the library (W009).*
- **Status:** Now
- **Goal:** G2
- **What:** Sean watches the demos (T001) and merges `claude/2026-12-24-figure-sources`. The review page is `Documents/Documentation_MAFilter_unattendedReview.md`.
- **Why:** Only a person can judge how a demo looks and reads.
- **How:** Run `script_demo_MAFilter`, then press Enter in the menu for each demo.
- **Then:** Claude applies the comments and takes the word "draft" out.
- **Next by:** Sean
- **Next:** Read the review page, watch the demos, merge.
- **Sean's part:** Light: about 15 min
- **Duration:** Claude 15 min, Sean 15 min
- **Can start:** now
- **As of:** 2026-12-25 01:04
- **ID:** W012

### #2 The library's input checker reports a type name it does not know
*Found while switching to the library: the checker accepts an unknown type without a word. MAFilter's two functions that were hit now check the input themselves.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on AllanVarianceClassLibrary: REQ_MAFilter_W013 (the checker, and a long DebugTools warning on the first call of some functions). Release AVAR_2026_12_25b still accepts unknown types.
- **Why:** A misspelled type would switch a check off with nobody noticing.
- **How:** That repo fixes and releases; the installer here then takes the new release by itself.
- **Then:** Claude reruns this repo's tests and the 20-figure comparison with the new release.
- **Next by:** AllanVarianceClassLibrary
- **Next:** Answer the request with a receipt.
- **Sean's part:** Unattended
- **Duration:** Claude 10 min
- **Can start:** when that library has a new release
- **Waits on:** AllanVarianceClassLibrary; nothing here is held up by it
- **As of:** 2026-12-25 01:33
- **ID:** W013

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- none

### Tests to run
*T-step ranges and the design file they are in.*
- **T001** Watch the three draft demos: run `script_demo_MAFilter`, then press Enter in the menu for each. Judge the pace, the wording of the text above each plot, and whether each demo makes its point.

### Set aside for Sean
*Steps left out while unattended.*
- none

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
- **B004** (closed 2026-12-25) With the library's checker, a wrong lag was accepted by `fcn_AVAR_RDeltaWhiteNoise` and `fcn_AVAR_RDeltaRandomWalk`. Cause: that checker has no type 'non negative integer' and ignores unknown types. Fix: both functions check the lag themselves. Guard: their test scripts, BUG W009.

## Finished (newest first)
- 2026-12-29 W014 This repo's row in the Allan variance overview is checked and corrected in a receipt (REQ_0_AllanVarianceRoot_W002). No code changed.
- 2026-12-25 W011 The repo follows IVSG template v1.10 (commit ee80eb5; change list under Item notes).
- 2026-12-25 W009 The shared functions come from the library, with all three faults fixed there. Checked with releases AVAR_2026_12_25 and AVAR_2026_12_25b (01:33): results and 20 figures are unchanged.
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
