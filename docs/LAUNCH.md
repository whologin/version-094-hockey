# Public launch checklist

1. Review the game and LICENSE; confirm you're comfortable allowing commercial forks.
2. Install Git for Windows and GitHub CLI (`gh`); create/sign into a GitHub account.
3. Double-click `LAUNCH_VERSION_094.bat` on Windows; follow prompts. Publishing requires typing `YES` twice.
4. Verify GitHub Actions > Publish playable game succeeds; if not, Settings > Pages > Source: GitHub Actions.
5. Verify the public game URL works in a private browser window.
6. Enable GitHub Discussions (Settings > General > Features) and private vulnerability reporting (Settings > Security).
7. Configure a repository Ruleset for `main` requiring PR review. The script attempts branch protection, but GitHub restrictions may prevent it.
8. Optional: add `OPENAI_API_KEY` using `gh secret set OPENAI_API_KEY -R OWNER/REPO`. API use can incur charges. Create an `ai-review` label in GitHub before using it.
9. Invite a small number of real hockey players to test; collect specific, reproducible feedback.
10. Share an honest launch announcement with gameplay footage on appropriate community forums. Follow each community's promotion rules. No automation can guarantee attention.

**Optional community AI contribution:** contributors use their own AI service and credentials on their machines, then submit reviewed PRs. This package does not host a shared AI model or collect third-party tokens. A multi-user token broker requires a separate secure cloud service, privacy policy, billing controls, and security design.

**Publishing caveat:** If a repo already exists, the launcher refuses to overwrite it. If creation partially fails, inspect GitHub before retrying.

## Official hub
The root Pages URL now hosts the official upstream landing page; the game lives at `/game/`. Review `GOVERNANCE.md` and optionally configure a custom domain owned by the project. A public GitHub repository does not automatically attract an audience.
