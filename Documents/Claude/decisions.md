# Decisions: MAFilter
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-24 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-24 about 23:22 ET · Sean Brennan, clicked in the Kit's chat and passed on by the Kit's session (Kit Q322, Q323, Q324); the words are the Kit's summary
1. Both goals, G1 and G2, are accepted. ← Q001 (who uses the repo and what "ACC" means are still open)
2. A new README about the moving average filter, written from the code, for Sean to review. ← Q002
3. First work: a small failing test for each suspected bug; fix only what a test confirms, on a claude/ branch. One merge when the batch is done.
4. The home of the shared `fcn_AVAR_` functions is AllanVarianceClassLibrary; they are not fixed here. `fcn_AVAR_avarMA` and `fcn_AVAR_mseMA` stay here unless that library has them. ← Q005
5. The 42 MB figure stays in git, as an approved exception. ← Q004
Why: not given.
Affects: W001 to W008, README.md, Functions/, style_exceptions.md

## D003 · 2026-12-24 about 23:33 ET · Sean Brennan, clicked in this repo's chat
1. Remove `script_AVAR_analyzeMAfilter_v1.m` from the repo root ("(A) Remove it"). ← Q003
2. "ACC" means "American Control Conference". ← Q006
Why: not given; the script stopped at line 30 because its calculation part was missing.
Affects: W002, CLAUDE.md

## D004 · 2026-12-25 about 00:09 ET · Sean Brennan, clicked in this repo's chat
1. Keep the three stored figures that look different from what today's scripts draw ("(A) Keep them"). ← Q008
2. MAFilter is used by "Sean's research group", as the record behind published work. ← Q007
Why: not given.
Affects: W010, CLAUDE.md, Documents/Documentation_MAFilter_figureSources.md

## D005 · 2026-12-25 00:35 ET · Sean Brennan, in the Kit's chat, passed on by the Kit's session
"prepare all of the subsessions to run in unattended mode for the remainder of the night and perhaps even into tomorrow ... let's hold off on the merges until after Sean returns. Each commit can be added to the same merge." Also (Kit Q329 A, the Kit's words): the installer may download released ivsg-psu libraries listed in `dependencies.json`.
Why: not given.
Affects: W009, W011, W012, dependencies.json
