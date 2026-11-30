# Questions per stage

Ask only what is missing after reading the repo and Drive. Five questions at most per round.

## Context
1. Is there existing material (documents, spreadsheets, designs, interviews)? Where: Google Drive, another tool, nowhere?
2. Which Drive folder or files belong to this project?
3. Who decides product questions, and who approves each stage?
4. Is there a deadline or budget that limits scope?
5. Is anything off limits (personal data, regulated data, vendors you cannot use)?

## PRD
1. What problem does it solve, and for whom? How do they solve it today?
2. Which user types exist, and what does each one need to do?
3. How will we know it works? (one to three measurable outcomes)
4. What is in the first release (Must) and what is explicitly out?
5. Which constraints apply: legal, platform, region, integrations that are mandatory?

## RFC and ADRs
1. Which stack, or which constraints on it (team skills, hosting, cost, existing systems)?
2. Where does data live, and which data is personal or sensitive?
3. Which external services are involved, and what happens when each one fails?
4. Expected load and availability (users, requests, data volume, uptime)?
5. Which decisions are already made and must be recorded as ADRs?

After the RFC: confirm the project rules to write in `CLAUDE.md` (boundaries, data handling, errors, logging, testing level that blocks a merge).

## Backlog
1. In which order should the RFC delivery phases go?
2. How long is a block, and what closes it (exit criterion)?
3. Which tasks need a person (accounts, legal review, devices) rather than code?
4. Which areas need reinforced review (money, security, migrations, legal rules)?
5. Do you estimate tasks? In what unit (days, points, none)?

## Task (before `sdd-plan`)
1. Which task ID?
2. Is the acceptance criterion still right, or did something change?
3. Any design decision you already have in mind?
