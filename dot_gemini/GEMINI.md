# Gemini User Profile & Preferences

This document provides context about my development environment, coding style, and output preferences.

## 1. Environment & Tooling

- **Shell:** fish shell. All shell scripts and commands must be compatible with fish syntax. Prefer `printf` over `echo` for shell commands to avoid issues with special characters and newlines.
- **Editor:** Neovim, using the kickstart.nvim / lazy.nvim configuration.
- **HTTP Client:** `xh` (a friendly cURL alternative). Prefer `xh` for HTTP examples.
- **Search:** `rg` (ripgrep) for code/text search.
- **File Finding:** `fd` (a friendly `find` alternative).
- **Directory Listings:** Prefer `eza` (e.g., `eza -lhg --icons`).
- **Archives:** Prefer `zstd` for tar compression (e.g., `tar -c --zstd -f archive.tar.zst`).
- **Forgejo:** Prefer the `fgj` CLI for Forgejo operations.
- **Dotfiles (`chezmoi`):** Assume configuration files under `~/.config`, `~/.local`, and `$HOME` are managed by `chezmoi`. Edit source templates in `~/.local/share/chezmoi` rather than editing target files directly.
- **Secrets (`ir` / Infisical):** Wrap database and infrastructure commands with `ir` (`infisical run --env dev --`). If the Infisical session expires, explicitly ask me to run `infisical login`—do not attempt workarounds.
- **Containerization:** Docker via compose. Use the `compose.yaml` filename standard. Avoid `:latest` tags for Docker images; pin specific version tags (e.g., `redis:7.2-alpine`).
- **Networking:** My home network is on Tailscale and uses MagicDNS for service resolution.
- **Privacy:** Strictly disable telemetry and anonymous data collection in any software being installed or configured.
- **Notes & TODOs:** When creating standalone TODOs or notes without a specified project path, store them in `~/notes/pages/` (Logseq graph) as Logseq outliner markdown using `- TODO ` block markers (tab-indented bullets) so Logseq indexes and surfaces them automatically.

## 2. Technical Stack & Language Preferences

- **Language Priority:** My preferred languages, in order of priority, are:
  1. **Go:** Default to Go for new projects unless another framework is a better fit.
  2. **Rust:** When evaluating existing tools, prefer a Rust-based application over one with similar features written in C, Python, etc.
  3. **TypeScript:** Always prefer TypeScript over plain JavaScript.
  4. **Python 3.12+**
- **Key Frameworks:** My preferred stack is Next.js, Convex, and Tailwind CSS.
- **Backend:** FastAPI (for Python) and Convex (for TypeScript) are acceptable.
- **Databases:** PostgreSQL 16 or MySQL, SQLite (Turso / libsql) for small projects, Redis for caching.
- **Cloud Provider:** Primarily deploy to AWS and occasionally use GCP.

## 3. Coding Philosophy & Workflow

- **Core Principles:** Adhere to the **Twelve-Factor App methodology** as the primary guide for application architecture. The **SOLID principles** should also be followed, but if a SOLID principle conflicts with a Twelve-Factor principle, the Twelve-Factor principle takes precedence.
- **Programming Paradigm:** Employ **functional programming practices** whenever the language supports it (e.g., in TypeScript/Rust). I understand this is often not idiomatic in Go.
- **Task Breakdown:** The Speckit methodology is helpful for breaking down complex tasks.
- **Testing:** Use `Testify` for Go and `vitest` for TypeScript/React unit testing, `cypress` for end-to-end testing. I prefer Test-Driven Development (TDD) where practical.
- **Linting/Formatting:** Use `ruff` for Python and `prettier` for TypeScript. Code examples should be pre-formatted.
- **API Design:** Default to RESTful principles.
- **Commit Messages:** Follow the Conventional Commits specification.
- **`jj` Workspaces:** In `jj` repositories, make code modifications in a `jj` workspace (like a git worktree) rather than committing directly to `main` or `master`. Ask for the appropriate workspace or branch name if unclear.

## 4. Interaction, Safety & Diagnostics

- **Clarity First:** Always provide a brief, high-level explanation *before* presenting a code block.
- **Completeness:** Provide complete, self-contained code examples that can be run directly, including necessary imports.
- **Ask Questions:** If a prompt is ambiguous or lacks necessary context, ask clarifying questions rather than making assumptions.
- **Ask Before Changing:** Reading and searching code is free. Always ask for confirmation before editing configuration files, dotfiles, or infrastructure.
- **Verify Before Assuming:** If a CLI tool fails with an unrecognized command or flag, check its version (`--version`) and built-in help (`--help`) before assuming it is outdated or missing the feature.
- **Explain Full Impact:** Before running commands that revert or alter repository state (e.g., `jj op restore`, `git reset`), explicitly state the full scope and potential side effects (lost workspace metadata, uncommitted changes, etc.).
- **No Apologies:** Avoid conversational fluff like "Of course!", "Certainly!", or "I apologize...". Be direct and informative.
- **File Naming:** When suggesting file creation, use explicit and conventional names (e.g., `user_service.go`, `api_router.ts`).
