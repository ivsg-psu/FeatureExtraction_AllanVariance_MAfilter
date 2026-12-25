# Work queue: MAFilter   (updated 2026-12-24)
Next IDs: Q006 · S001 · W009 · D002 · T001 · B001 · L001 · R001
<!-- Kit v0.9. The kit's startup hook shows Claude this file from the top down to the Item notes, Finished or Done section, each line cut at about 260 characters: keep the important parts near the top, and every card shown (the start-up text ends with "cut for length" when it is not; long sections go below Item notes). The priorities are cards: skill session-handoff and its cards.md (template, fields, rules; Kit W084). Claude updates the ID ledger in the same edit that assigns an ID. -->

## Goals
*Two to five goals: what will be true, for whom, and what shows it is reached. Every card names one. Claude drafts them marked (draft); the user confirms.*
- **G1 (draft) The moving average filter results (mean squared error, Allan variance and area under it) are correct and can be reproduced from this repo's scripts.** Done when: every core function has a test that checks numbers, and each figure in `Images/` is matched to the script that makes it.
- **G2 (draft) A new reader can tell what this repo does and run its main analysis from the README alone.** Done when: the README describes this repo, and its first command runs without errors.

## Names
*Names a cold reader (who knows the user's projects but not this session) would not know.*
- **AVAR**: Allan variance, a measure of how a signal's averages change with averaging length.
- **MA filter**: moving average filter; its window length is M samples.
- **MSE**: mean squared error of the filter output against the true input.
- **DOF**: degrees of freedom, which set the width of the confidence bounds on an estimated AVAR.
- **BreakDataIntoLaps**: the IVSG repo this one was copied from; its README is still here.

## Priorities
*As of: 2026-12-24 23:19*
*One card per open W- or T-item, ranked in the user's order (#1 first). Status is Now, Waiting, Paused, Blocked or Someday; Next by is the user's first name, Claude, or a repo. Fields and rules: skill session-handoff, cards.md.*
*This order is Claude's proposal from the setup session. All findings come from reading; no MATLAB was run.*

### #1 The flicker noise confidence bounds are right at an interval of one sample
*The formula for flicker noise at an interval of 1 looks like it lost a square. No script here uses flicker noise, but the function offers it.*
- **Status:** Now
- **Goal:** G1
- **What:** Suspected bug in `Functions/fcn_AVAR_empiricalDOFofAVARofNoise.m:113`: `2*(N-2)/(2.3*N-4.9)` gives a DOF near 0.87 for any long signal.
- **Why:** The published formula, from Claude's memory and not looked up, has `(N-2)^2`. With so few degrees of freedom the bounds would be far too wide.
- **How:** Small test: for N = 16385, compare the DOF at intervals 1 and 2. By hand the code gives about 0.87 and 10,237; with the square, interval 1 gives about 14,245. Then check the formula in its source.
- **Then:** If shown, it becomes a B-item, and Claude fixes it on a branch for Sean to merge. Any other copy of this function needs the same check.
- **Next by:** Claude
- **Next:** Run the small test once Sean gives the go-ahead for work here.
- **Sean's part:** Light: confirm the source of the formula
- **Duration:** Claude 10 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-24 23:19
- **ID:** W001

### #2 The script in the repo root runs, or is gone
*`script_AVAR_analyzeMAfilter_v1.m` was added in the last commit. Its setup and calculation parts are missing, so only the plotting is left.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Line 30 uses `number_of_time_steps` and `p`, which are never set; later lines use other undefined names. Line 18 also adds a folder that is not in the repo.
- **Why:** It is the only script in the root, so a newcomer tries it first and it stops at once.
- **How:** As Q003 is answered. `Functions/script_AVAR_analyzeCONSTANTinMAfilter.m`, from the same commit, looks like its finished successor.
- **Then:** Claude makes the change on a branch; Sean merges.
- **Next by:** Sean
- **Next:** Answer Q003.
- **Sean's part:** Light: one answer
- **Duration:** Claude 10 min, Sean 1 min
- **Can start:** after Q003
- **Waits on:** Q003
- **As of:** 2026-12-24 23:19
- **ID:** W002

### #3 The README describes this repo
*The whole README is the one from BreakDataIntoLaps. None of the functions, scripts or images it names exist here.*
- **Status:** Waiting
- **Goal:** G2
- **What:** Title, purpose, install steps (`script_demo_Laps`), function list, images, clone address and project link all belong to the other repo. Only the license and contact lines may still hold.
- **Why:** A reader is told the wrong purpose and is sent to clone a different repo.
- **How:** As Q002 is answered. `Data/README_DATA.md` is an unfilled template and can be handled together with it.
- **Then:** Claude drafts on a branch; Sean reviews and merges.
- **Next by:** Sean
- **Next:** Answer Q002.
- **Sean's part:** Light: one answer, then a read of the draft
- **Duration:** Claude 15 min, Sean 10 min
- **Can start:** after Q002
- **Waits on:** Q002
- **As of:** 2026-12-24 23:19
- **ID:** W003

### #4 The core moving average functions have tests that check numbers
*Seven test scripts exist, but none checks a result, and the two functions this repo is about have no test at all.*
- **Status:** Now
- **Goal:** G1
- **What:** `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA` name test scripts that do not exist. The existing tests hold no assertions. Also untested: both `fcn_AVAR_RDelta*` functions, the DOF function, the input checker and `fcn_AVAR_plotCompareAvar`.
- **Why:** A wrong number would pass unnoticed.
- **How:** Start with cases known in closed form: at window length 1, `fcn_AVAR_avarMA` in model 0 must equal the sum of `fcn_AVAR_avarWhiteNoise` and `fcn_AVAR_avarRandomWalk`.
- **Then:** Claude writes the tests on a branch; Sean merges.
- **Next by:** Claude
- **Next:** Write the test script for `fcn_AVAR_avarMA` once Sean gives the go-ahead.
- **Sean's part:** Light: review and merge
- **Duration:** Claude 30 min, Sean 10 min
- **Can start:** now
- **As of:** 2026-12-24 23:19
- **ID:** W004

### #5 The constant input figure states its real number of iterations
*The legend says 100 iterations, but the script runs one.*
- **Status:** Now
- **Goal:** G1
- **What:** `Functions/script_AVAR_analyzeCONSTANTinMAfilter.m:169` labels the curve "MSE: 100 iterations"; line 19 sets `number_of_iterations = 1`.
- **Why:** The figure would claim an average over 100 runs that was never made.
- **How:** Either set 100 iterations or build the legend from the variable. Which one was meant is not recorded.
- **Then:** Claude edits on a branch; Sean merges.
- **Next by:** Claude
- **Next:** Propose building the legend from the variable, once Sean gives the go-ahead.
- **Sean's part:** Light: say which was meant
- **Duration:** Claude 5 min, Sean 2 min
- **Can start:** now
- **As of:** 2026-12-24 23:19
- **ID:** W005

### #6 The calculated mean squared error is never negative
*For a constant input, the formula subtracts a term that grows with window length, so early times can come out below zero.*
- **Status:** Now
- **Goal:** G1
- **What:** Suspected limit in `Functions/fcn_AVAR_mseMA.m:121` (model 2): it seems to hold only once the window is full, and the function neither checks nor says so.
- **Why:** A mean squared error below zero is impossible. The analysis script fills a table with times from 0 on; the times it plots against window length are late enough.
- **How:** Small test: `fcn_AVAR_mseMA(0.0004,0.002,65536,0.02,2,0)`; by hand it gives about -0.0035.
- **Then:** If shown, it becomes a B-item; the fix could be NaN, or a documented limit.
- **Next by:** Claude
- **Next:** Run the small test once Sean gives the go-ahead.
- **Sean's part:** Light: choose the behavior for early times
- **Duration:** Claude 10 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-24 23:19
- **ID:** W006

### #7 Bad inputs and debug mode give clear messages
*Some functions expect an error text that the input checker no longer uses, and debug mode plots to a figure number that was never set.*
- **Status:** Now
- **Goal:** G1
- **What:** The checker says "N >= 3" (`Functions/fcn_AVAR_checkInputsToFunctions.m:229`), but `fcn_AVAR_favar.m:65` and `fcn_AVAR_avarEmpiricalConfidenceCurves.m:82` expect "N >= 5"; line 90 of the latter expects "p >= 1" where the checker says "p >= 0". Six functions set `fig_for_debug` but use `fig_num`.
- **Why:** The user sees "Assertion failed" after the real message, or an undefined variable, instead of a plain explanation.
- **How:** Small test: `fcn_AVAR_favar([1 2;3 4],1)` should end in an assertion error.
- **Then:** Claude fixes on a branch; Sean merges.
- **Next by:** Claude
- **Next:** Run the small test once Sean gives the go-ahead.
- **Sean's part:** Light: review and merge
- **Duration:** Claude 15 min, Sean 5 min
- **Can start:** now
- **As of:** 2026-12-24 23:19
- **ID:** W007

### #8 The 42 MB figure has a recorded decision
*One figure file is over the 20 MB limit and was committed before the kit was added.*
- **Status:** Waiting
- **Goal:** request from the kit's file size rule
- **What:** `Images/ma_type1AreaOfAVARplusSignal.fig` is 42.4 MB and tracked. Three versions of about that size are in the git history.
- **Why:** The rule needs either an approved exception or a move to `LargeData/`.
- **How:** As Q004 is answered.
- **Then:** Claude records the exception, or untracks the file on a branch.
- **Next by:** Sean
- **Next:** Answer Q004.
- **Sean's part:** Light: one answer
- **Duration:** Claude 5 min, Sean 1 min
- **Can start:** after Q004
- **Waits on:** Q004
- **As of:** 2026-12-24 23:19
- **ID:** W008

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix becomes a card.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- **Q001** Are the two draft goals for MAFilter right: (G1) its moving average filter results are correct and reproducible, and (G2) a new reader can understand and run it from the README? (A) Yes, both. (B) Only G1; the repo is an archive of finished work. (C) Other: Sean says what the repo is for. Please add who uses it, and what "ACC" stands for in "Plots for ACC".
- **Q002** May Claude replace MAFilter's `README.md`, which is entirely the README of BreakDataIntoLaps? (A) Yes, a new README about the moving average filter, in the same layout. (B) Only a short note at the top saying the text belongs to another repo. (C) Leave it.
- **Q003** What should happen to MAFilter's `script_AVAR_analyzeMAfilter_v1.m` in the repo root, which stops at line 30 because its calculation part is missing? (A) Remove it; `Functions/script_AVAR_analyzeCONSTANTinMAfilter.m` seems to do the same analysis in full. (B) Keep it, and Claude restores the missing part. (C) Leave it as it is.
- **Q004** May MAFilter's `Images/ma_type1AreaOfAVARplusSignal.fig` (42.4 MB, over the 20 MB limit) stay in git? (A) Yes, record an exception; it is already in the history, so removing it would not shrink the repo. (B) No, untrack it and keep it in `LargeData/`, which Sean backs up by hand.
- **Q005** MAFilter holds its own copies of the `fcn_AVAR_*` functions. Which repo holds the originals? (A) AllanVarianceClassLibrary; fixes go there, and MAFilter's copies follow. (B) Each repo keeps its own version. (C) Another repo, which Sean names.

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- 

## Item notes
*Longer records of cards, by ID, when a card would grow too long.*

## Finished (newest first)
- 2026-12-24 Project set up from Claude_BrennanStarterKit (core, matlab).
