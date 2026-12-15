# CLAUDE.md

Instructions for Claude agents working in this repository.

## What this repo is

The written MSc thesis of Artemi Kurski (MSc Geomatics, TU Delft; supervisors Ken Arroyo Ohori and Ravi Peters), typeset in Typst.
There is no research code here: only the report, reading notes and meeting notes.

Topic, as it stands: reconstructing LOD3 semantic building models (CityJSON) from aerial laser scanning (ALS) point clouds by detecting repeated elements, for buildings made of repeated units such as post-war mass housing and terraces.
The research questions are still moving; the latest file in `weekly/` is the current statement.

## Write Markdown; leave the Typst files alone

The `.typ` files are the author's own writing: the report (`main.typ`, `report/`, `template.typ`) and the reading notes (`lit-review.typ`).
Don't edit any `.typ` file unless the author explicitly asks you to change it. Reading them for context is fine.
Write your output (notes, summaries, reviews, drafted passages) as Markdown files in `docs/`, one file per topic: `docs/<topic>.md`.
To suggest a change to the report, quote the passage and give your version, in a Markdown file or in your reply; the author makes the edit.

## Layout

- `main.typ`: the thesis. Settings, front and back matter, and one `#include` per chapter. A new chapter only appears once it is included here.
- `report/`: one file per chapter, named `NNN-topic.typ` (e.g. `010-theory-context.typ`); `intro.typ` is the exception.
- `template.typ`: page layout and helpers (`note`, `notefigure`, `wideblock`, `subfigure`, `citet`/`citep`, pseudocode, index). Don't change it unless asked: it affects every page.
- `lit-review.typ`: the author's reading notes. Compiles on its own; not part of the thesis.
- `references.bib`: the only bibliography (BibTeX, maintained in JabRef). Keep the `@Comment{jabref-meta: ...}` line at the end.
- `docs/`: Markdown written by agents (see above). `docs/literature.md` is a literature map on detecting repeated parts in point clouds. Background for the pattern-recognition chapter; read it when working on that, not by default. Its papers are not in `references.bib` unless added.
- `docs/claude/`: literature review by Claude. `literature-review.md` has the findings and what to read first; `literature-notes.md` has a short entry per paper. Entries marked "Not read in full" rest on an abstract or a summary only.
- `weekly/`: the author's notes for weekly supervisor meetings. Read for context; don't edit unless asked.
- `local/`: gitignored paper PDFs and private notes. Usually absent on the server.
- PDFs are gitignored. Never commit them.

## Build

- Thesis: `typst compile main.typ` (writes `main.pdf`). Reading notes: `typst compile lit-review.typ`.
- If you were asked to change a `.typ` file, build afterwards; it must compile without errors before you commit.
- Broken references don't stop the build: `main.typ` prints them in red as `<Target not found: key>`. After building, search the output for that text (e.g. `pdftotext main.pdf - | grep "Target not found"`) and fix what you caused.
- Typst version: 0.15.1, the same as on the laptop. Check with `typst --version` and install exactly this version on the server.

## Writing

- British English (`en_gb`): -ise, colour, modelling, aeroplane.
- One sentence per line in `.typ` and `.md` files. Don't reflow paragraphs.
- This is the author's thesis and voice. Make the change asked for and nothing more: no wholesale rewrites or style "polishing" unless asked.
- Leave the author's TODO comments and margin notes alone unless the task is to resolve them.
- When you have been asked to edit a `.typ` file, notes for the author go in margin notes prefixed `Claude:`, so they show in the PDF and can be found with grep: `#note[Claude: ...]` in the thesis, `#drafting.margin-note()[Claude: ...]` in `lit-review.typ`.
- In Markdown meant for the thesis, cite with the same `@Key` syntax that Typst uses, so the text carries over.
- Cross-reference labels use prefixes: `<sec:...>`, `<fig:...>`, `<app:...>`; follow the same pattern for tables and equations.

## Citations

- Cite only keys that exist in `references.bib`: `@Key` in parentheses, `#citet(<Key>)` or `#cite(<Key>, form: "prose")` for "Author (Year)", `supplement: [p. 4]` for pages. Style: elsevier-harvard.
- Never invent a reference, key, page number, quotation or result. A claim attributed to a paper must come from that paper, or be marked as cited in another (`supplement: [cited in ...]`, as in `010-theory-context.typ`).
- To add a paper to `references.bib`, take its metadata from the DOI (doi.org or Crossref), not from memory. Key: first author's surname + year (`Romanengo2026`), with `a`, `b` on a clash (`Jeddoub2024a`). Match the existing field style. List the entries you added in your reply.
- Papers marked "(not read in full)" in `docs/literature.md` were not read when the map was written. Don't report their detailed results in the thesis unless you or the author have read them.

## The server: shared, no root

Other people's jobs run on this machine, and you have no sudo.

- Never run `sudo`, `su`, `apt`, `apt-get`, `yum`, `dnf`, `snap`, or system-level `systemctl`. Don't ask the author to run them either: find the user-space route, and if there is none, stop and say so.
- Install tools in user space only. Typst is a single binary: put the Linux release in `~/.local/bin`, or use `cargo install --locked typst-cli` or conda-forge (`typst`); `pdftotext` comes with conda-forge `poppler`. Never install to `/usr/local` or the system Python.
- Typst downloads the template's `@preview` packages on the first build and caches them in `~/.cache/typst/packages`. If the server can't reach packages.typst.org, stop and say so. The author can copy the cache over from the laptop (`%LOCALAPPDATA%\typst\packages`).
- Fonts: the template prefers fonts that may be missing on the server (TeX Gyre, Consolas, Calibri), and Typst falls back with warnings. A server build is a check for errors, not proof of the final layout. Extra fonts can go in `~/.local/share/fonts` or be passed with `--font-path`, without root.
- Don't edit anything outside this repo without asking: `~/.bashrc`, `~/.profile`, `~/.gitconfig`, `~/.ssh/`, `~/.config/`, crontab.
- Only stop processes you started, by PID; never `pkill` or `killall`. Don't leave `typst watch` running when you finish.

## Several agents at once

- One agent, one git worktree and branch (`claude --worktree <name>`, or `git worktree add`). Never two agents in the same checkout.
- Split work by file: no two agents write the same file at the same time. `references.bib` is shared by everyone; keep edits there small and expect to merge.
- Don't touch other agents' branches or worktrees.

## Git

- Commit messages follow the history: `<area>: <what>`, e.g. `docs: ...`, `bib: ...`, `report: ...`, `lit review: ...`.
- Commit to your own branch. Don't push, force-push, rebase or delete branches without asking.
- The author works on Windows (CRLF in the working tree, LF in git). Write LF, and don't change the line endings of files you didn't edit.

## Stop and ask before

- anything that would need root
- editing any `.typ` file without an explicit request, or a file another agent is working on
- deleting or moving the author's text, notes or bibliography entries
- pushing to GitHub
