You can build, verify, and audit a Lean 4 + Mathlib project completely from your Android phone using GitHub Actions. Because GitHub runs the Lean compiler on its own cloud servers, you don't need to install anything on your phone or worry about Android storage/RAM limits.
1. Create the Repository on GitHub
 * Open the GitHub app (or go to github.com in Chrome on your phone).
 * Tap the + icon (top right) and select New repository.
 * Name it odd-sum-check, set it to Public (free unlimited Actions minutes), and tap Create repository.
   Verification: You should land on an empty repository page showing quick-setup links.
2. Add the Project Files
In your new repository, tap Add file → Create new file (or the + icon) to add the following four files one by one, pasting the exact contents into each and tapping Commit changes at the bottom.
 * lean-toolchain
   leanprover/lean4:v4.14.0

 * lakefile.toml
   name = "odd_sum_check"
version = "0.1.0"
defaultTargets = ["OddSquares"]

[[lean_lib]]
name = "OddSquares"

   (If you specifically want Mathlib included later, add [[require]], name = "mathlib", git = "[https://github.com/leanprover-community/mathlib4.git](https://github.com/leanprover-community/mathlib4.git)"—though pure core Lean 4 compiles in ~30 seconds instead of ~5+ minutes.)
 * OddSquares.lean — paste the OddSquares.lean code from the previous turn.
 * AxiomAudit.lean — paste the AxiomAudit.lean code from the previous turn.
   Verification: Refresh your repository's main page; you should see all 4 files listed at the top level.
3. Add the GitHub Actions Workflow
 * Tap Add file → Create new file.
 * In the filename box, type:
   .github/workflows/lean-audit.yml

   (Typing the / automatically creates the folders.)
 * Paste this workflow:
   name: Lean 4 Build & Axiom Audit

on:
  push:
    branches: [ "main", "master" ]
  workflow_dispatch:

jobs:
  verify:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Install elan (Lean 4)
        run: |
          curl https://raw.githubusercontent.com/leanprover/elan/master/elan-init.sh -sSf | sh -s -- -y --default-toolchain none
          echo "$HOME/.elan/bin" >> $GITHUB_PATH

      - name: Show Lean version
        run: lean --version

      - name: Build project with Lake
        run: lake build

      - name: Run Axiom Audit
        run: lake env lean AxiomAudit.lean

 * Tap Commit changes → Commit changes.
   Verification: GitHub will save the file and automatically trigger a new workflow run.
4. View the Build & Audit Results
 * Tap the Actions tab at the top of your repository page.
 * Tap the Lean 4 Build & Axiom Audit run (it will show a yellow spinning icon while running, then a green checkmark when done—usually under 1–2 minutes).
 * Tap verify, then expand Build project with Lake and Run Axiom Audit.
   Verification: Look for a green checkmark on every step and output under Run Axiom Audit listing only standard Lean axioms (such as propext, Quot.sound, or Classical.choice)—with no sorryAx and exit code 0.
Copy and paste the exact output from Build project with Lake and Run Axiom Audit back here, and I will update the Formal Verification Audit to 1. Verified.
