# Operating System Architecture — Capstone (Team 18)

## Team & Variant

- **Team:** Team 18
- **Members:** Donayeva Shakhzoda, Kenges Daler
- **Client Variant:** Variant 9 — Tenge Flow (fintech)

## Project Goal

Build a working two-node environment (Windows and Ubuntu Linux) for Tenge Flow to:

- track user logins centrally on the Linux node
- automate employee onboarding across both machines
- generate weekly hardware inventory reports

## Division of Work

| Member | Responsibilities |
|--------|------------------|
| **Kenges Daler:** | VirtualBox environment setup, Windows & Ubuntu networking, automation scripts |(Bash / PowerShell), and technical testing.|
| **Donayeva Shakhzoda:** | Architecture documentation, technical decision log (decisions.md), hardware standard, runbooks, and project documentation.|
| **Shared:** | Cross-testing runbooks, maintaining BUILD-LOG.md, and preparing for full-project individual defence.|

## Repository Structure
| Path | Contents |
|------|----------|
| `docs/` | Architecture diagrams, technical decisions, deployment walkthrough |
| `scripts/` | Onboarding, log collection, and inventory scripts |
| `runbooks/` | Step-by-step troubleshooting guides |
| `evidence/` | Screenshots proving connectivity, logs, and scheduled jobs |
| `BUILD-LOG.md` | Running log of what was built, changed, and why |

## AI Declaration

- `README.md` — Gemini used for structuring the initial project overview and formatting.
- `docs/architecture.md` — Gemini used for drafting the initial network diagram and setup summary.
- `docs/decisions.md` — Gemini used for structuring decision comparisons and pros/cons.
- Claude (Anthropic) was used for refining the Mermaid network diagram,
  VirtualBox/Ubuntu/Windows setup guidance, troubleshooting (installer
  freeze, networking, SSH), and reviewing `docs/architecture.md`.
  All commands were run and verified by the team on our own VMs.

 ` Note: the AI declaration section will be reorganized in future for better clarity and readability`

