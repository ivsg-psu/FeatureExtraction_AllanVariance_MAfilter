# Work queue: MAFilter   (updated 2026-12-24)
Next IDs: Q007 · S001 · W011 · D003 · T001 · B004 · L001 · R001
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
*As of: 2026-12-24 23:27*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*
*This order is Claude's proposal.*

### #1 The script in the repo root runs, or is gone
*`script_AVAR_analyzeMAfilter_v1.m` has only its plotting left; its setup and calculation parts are missing.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Line 30 uses `number_of_time_steps` and `p`, which are never set; later lines use other undefined names. Line 18 also adds a folder that is not in the repo.
- **Why:** It is the only script in the root, so a newcomer tries it first and it stops at once.
- **How:** As Q003 is answered. `Functions/script_AVAR_analyzeCONSTANTinMAfilter.m`, from the same commit, looks like its finished successor.
- **Then:** Claude makes the change on the open branch, then asks for the one merge.
- **Next by:** Sean
- **Next:** Answer Q003.
- **Sean's part:** Light: one answer
- **Duration:** Claude 5 min, Sean 1 min
- **Can start:** after Q003
- **Waits on:** Q003
- **As of:** 2026-12-24 23:27
- **ID:** W002

### #2 The README describes this repo
*The README belonged to BreakDataIntoLaps. A new one, written from the code, is on the branch.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Sean reads the new `README.md`: is the purpose stated correctly, and is anything missing?
- **Why:** The purpose was worked out from the scripts and their plots, not from a person or a paper.
- **How:** Read it in the pull request, or on the branch.
- **Then:** Claude applies the corrections; Sean merges.
- **Next by:** Sean
- **Next:** Read the new README with the merge request.
- **Sean's part:** Light: about one page
- **Duration:** Claude 5 min, Sean 10 min
- **Can start:** with the merge request
- **Waits on:** Q003, so that there is one merge
- **As of:** 2026-12-24 23:27
- **ID:** W003

### #3 The faults in the shared functions are fixed at their source
*Three faults were found in functions this repo only copies. They were sent to their home repo and not changed here.*
- **Status:** Blocked
- **Goal:** G1
- **What:** Waiting on AllanVarianceClassLibrary: REQ_MAFilter_W009 (unclear errors for bad input, a debug mode fault in five functions, and the flicker noise formula). This took over W001 and the shared part of W007.
- **Why:** Fixing a copy here would make the two versions differ.
- **How:** That repo fixes and releases; this repo then copies the release's versions.
- **Then:** Claude updates the copies and reruns this repo's tests.
- **Next by:** AllanVarianceClassLibrary
- **Next:** Answer the request with a receipt.
- **Sean's part:** Light: merge the copies when they come
- **Duration:** Claude 15 min, Sean 5 min
- **Can start:** when that library has a release with the fixes
- **Waits on:** AllanVarianceClassLibrary
- **As of:** 2026-12-24 23:27
- **ID:** W009

### #4 Each figure in Images is matched to the script that makes it
*Fourteen figures are stored, and no script names any of them.*
- **Status:** Now
- **Goal:** G1
- **What:** List each figure with the script and figure number that makes it, and any figure that no script makes.
- **Why:** Without the list, nobody can say whether a stored figure still matches the code.
- **How:** Compare titles, labels and legends of the `.fig` files with the scripts, in a hidden MATLAB.
- **Then:** The list goes into the documents; figures without a script become a question for Sean.
- **Next by:** Claude
- **Next:** Read the labels of the small `.fig` files.
- **Sean's part:** Light: say what to do with figures that no script makes
- **Duration:** Claude 20 min, Sean 5 min
- **Can start:** after this batch is merged
- **As of:** 2026-12-24 23:27
- **ID:** W010

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q003** What should happen to MAFilter's `script_AVAR_analyzeMAfilter_v1.m` in the repo root, which stops at line 30 because its calculation part is missing? (A) Remove it; `Functions/script_AVAR_analyzeCONSTANTinMAfilter.m` seems to do the same analysis in full. (B) Keep it, and Claude restores the missing part. (C) Leave it as it is.
- **Q006** Who uses MAFilter, and what does "ACC" stand for in the heading "Plots for ACC" (`Functions/script_AVAR_analyzeRWinMAfilter.m`, line 251)? Both go into `CLAUDE.md`. (What is left of Q001.)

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
- **B001** (closed 2026-12-24) Negative mean squared error for a constant input. Repro: `fcn_AVAR_mseMA(0.0004,0.02,1024,0.02,2,0)` gave -0.0054; the constant input analysis held 86,217 negative entries. Cause: the formula held only at times at least as long as the window. Fix: `Functions/fcn_AVAR_mseMA.m` has the matching formula for earlier times, for a random walk that is zero at time 0 and exists before it, as the analysis script makes it. Guard: `script_test_fcn_AVAR_mseMA.m`, BUG W006.
- **B002** (closed 2026-12-24) Debug mode of `fcn_AVAR_avarMA` failed without a figure number. Cause: `fig_for_debug` was set but `fig_num` used. Fix: `Functions/fcn_AVAR_avarMA.m`. Guard: `script_test_fcn_AVAR_avarMA.m`, BUG W007.
- **B003** (closed 2026-12-24) The legend of figure 4 in the constant input analysis said 100 iterations while 1 was run. Fix: the legend is built from `number_of_iterations`. Checked by running the script and reading the legend; no kept test, since it is an analysis script. Not known: whether 100 iterations were meant.

## Finished (newest first)
- 2026-12-24 W008 The 42 MB figure stays in git as an approved exception (Q004 A; `style_exceptions.md`).
- 2026-12-24 W007 Debug mode of `fcn_AVAR_avarMA` fixed (B002); the shared functions' part moved to W009.
- 2026-12-24 W006 The calculated mean squared error is never negative (B001).
- 2026-12-24 W005 The constant input figure states its real number of iterations (B003).
- 2026-12-24 W004 `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA` have tests that check numbers. The shared functions' tests still check nothing; they belong to AllanVarianceClassLibrary.
- 2026-12-24 W001 Flicker noise formula: jump at an interval of 1 confirmed by running; passed on in W009.
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
