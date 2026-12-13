# Version 0.94 — Community Hockey

An **early, imperfect** browser arcade-hockey prototype. Inspired by the *feel* of classic arcade hockey, not affiliated with EA, the NHL, or any team. The current build does **not** yet match NHL '94 in visuals or gameplay.

## Official upstream hub
The GitHub Pages root is the official community hub, with the playable game at `/game/`. See [GOVERNANCE.md](GOVERNANCE.md) for decision-making and identity policy. Forks may request listing in [community/forks.json](community/forks.json).

## Play
After GitHub Pages deployment, visit `https://YOUR_USERNAME.github.io/YOUR_REPOSITORY/game/` (the root URL is the community hub).

Controls: WASD / arrow keys skate; Space shoots; J passes; Tab switches players; Shift accelerates; P pauses.

## Contribute
Use **Issues** to report bugs and propose improvements. Submit code through Pull Requests. All changes require maintainer review. See [CONTRIBUTING.md](CONTRIBUTING.md) and [docs/ROADMAP.md](docs/ROADMAP.md).

## Licensing and commercial rights
Code is licensed under [Apache-2.0](LICENSE). Contributors retain copyright in their contributions; all recipients, including the project founder, can use and commercially distribute the licensed code, subject to license conditions. This **does not** give the founder exclusive ownership of all contributions or prevent lawful commercial forks. The project's official identity and accounts are separate from the code license. Seek legal advice before making ownership promises or licensing third-party hockey properties.

## Optional AI
The `ai-review` issue label triggers a cloud AI triage workflow **only when the repository owner configures an `OPENAI_API_KEY` GitHub Actions secret**. The workflow posts an unverified analysis comment; it never changes or merges code. This is not autonomous self-improvement. Contributors can use their own AI tools locally and submit reviewed PRs.

## No guarantee of audience
Publishing makes the game accessible, not popular. See [docs/LAUNCH.md](docs/LAUNCH.md) for a practical launch checklist.
