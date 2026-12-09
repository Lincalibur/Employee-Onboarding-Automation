# Employee Onboarding Automation

Automate the repetitive IT side of onboarding a new employee: creating accounts, installing the
software their role needs, and assigning access rights. The aim is to replace a manual checklist
with one repeatable, role-driven run.

> **Status: early-stage scaffold (2024).** The repo contains the project structure and a runner that
> calls each onboarding step in order. Each step is still a placeholder that prints a message. The
> roadmap below is the planned work.

## How it's meant to work

```
new hire + role ──▶ account creation ──▶ software install ──▶ access rights ──▶ done
                      (AD / Google)       (per-role list)      (role/department)
```

| Step | Script | Planned behaviour |
| --- | --- | --- |
| 1 | `scripts/account_creation.py` | Create the user in Active Directory / Google Workspace |
| 2 | `scripts/software_install.py` | Install the software defined for the user's role |
| 3 | `scripts/access_rights.py` | Assign permissions based on role and department |

`scripts/get_started.sh` (Linux/macOS) and `scripts/get_started.bat` (Windows) run the three steps in order.

## Running it

Requires Python 3.

```bash
git clone https://github.com/Lincalibur/Employee-Onboarding-Automation.git
cd Employee-Onboarding-Automation
./scripts/get_started.sh        # Windows: scripts\get_started.bat
```

## Roadmap

- [x] Project structure and step runner
- [ ] Role definitions: role → software list and permissions (config-driven)
- [ ] Account creation against Active Directory / Google Workspace APIs
- [ ] Software installation per role (winget / package manager)
- [ ] Access-rights assignment by role and department
- [ ] Tests for each step
- [ ] HR/IT dashboard showing each new hire's onboarding progress
- [ ] Integrations: HR systems (BambooHR, Workday), notifications (Slack, Teams)

## License

[MIT](LICENSE)
