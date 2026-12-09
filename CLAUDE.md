# CLAUDE.md — silkyoga

_Last verified: 2026-12-09._

silkyoga is the Silk Yoga marketing website (silkyoga.org): static HTML, CSS and JS, no build step. The product is Silk Yoga; the owning unit is reserve (Commander cmd-reserve), since the repo names no other.

**Branches.** `master` (the default) holds README.md, LICENSE, this file and its gate: CI job `check:claude-md` runs `scripts/check-claude-md.sh` on every MR to `master`, so the merge train has a pipeline. The site lives on `gh-pages` (GitHub Pages, CNAME silkyoga.org, CI in `.gitlab-ci.yml`). `demo` holds the same site and deploys to GitLab Pages through `FocusApiary/ci-templates` (`pipelines/static-site.yml`).

**Build, test, ship.** There is nothing to build. The site gate is `check:local-refs` on `gh-pages`: it runs `scripts/check-new-missing-refs.sh` and fails on any new broken local reference. Test a change by opening the HTML files in a browser. CI builds; never build locally. Ship by MR to the branch the work targets, then merge.

**Layout and traps.**
- Pages are `*.html` at the root; styles in `css/`, scripts in `js/`, images in `images/` or `css/assets/`. Keep the `CNAME` file.
- `CLAUDE.md` and `plan.md` on `gh-pages` and `demo` are synced commits from the org `.github` repo (see the history). Those copies are generic standards for another org, not this repo's rules. Do not hand-edit them there; change the source.
- Known broken references exist (theme leftovers). The gate blocks new ones only; do not add any.

**Decisions.** The repo has no ADRs.

**Fleet standards and ownership.** Fleet standards: `~/.claude/CLAUDE.md`. Ownership statement: hypervoid/hyperharness `src/hyperharness/prompts/ownership.md`. Do not copy either here.
