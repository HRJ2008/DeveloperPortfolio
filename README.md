# DeveloperPortfolio

[![Live portfolio](https://img.shields.io/badge/Live_Portfolio-GitHub_Pages-238636?logo=github)](https://hrj2008.github.io/DeveloperPortfolio/) [![GitHub](https://img.shields.io/badge/GitHub-HRJ2008-181717?logo=github)](https://github.com/HRJ2008)

DeveloperPortfolio is my semester capstone. It combines Linux system documentation, Bash automation, Git and GitHub workflow, REST API interaction, career material, and a responsive portfolio website.

## Student information

| Field | Details |
|---|---|
| Name | Harsh Raj Jha |
| Roll number | 2601010180 |
| University | KR Mangalam University |
| Programme | B.Tech CSE Core |
| Batch | 2026–2030 |
| GitHub | [HRJ2008](https://github.com/HRJ2008) |
| LinkedIn | [Harsh Raj Jha](https://www.linkedin.com/in/harsh-raj-jha-26219b411/) |
| Website | [hrj2008.github.io/DeveloperPortfolio](https://hrj2008.github.io/DeveloperPortfolio/) |

## Capstone sections

| Question | Evidence | Description |
|---|---|---|
| Q1 / CO1 | [`Linux/`](Linux/) | System profile, binary conversion, Linux outputs |
| Q2 / CO2 | [`ShellScripts/`](ShellScripts/) | System information and backup automation |
| Q3 / CO3 | [`API/`](API/) | API JSON responses and REST summary |
| Q4 / CO4 | [`Portfolio/`](Portfolio/) | Resume, roadmap, profiles, and website |

## Repository structure

```text
DeveloperPortfolio/
├── Linux/             # system_profile.md, commands_output.txt
├── ShellScripts/      # sysinfo.sh, backup.sh, saved output
├── API/               # GitHub JSON, sample posts, API summary
├── Portfolio/         # learning roadmap and one-page technical resume
├── Screenshots/       # authentic demonstration evidence
├── .gitignore
├── README.md
└── index.html
```

## Run the Bash scripts

```bash
chmod +x ShellScripts/sysinfo.sh ShellScripts/backup.sh
./ShellScripts/sysinfo.sh
./ShellScripts/sysinfo.sh > ShellScripts/sysinfo_output.txt
./ShellScripts/backup.sh ~/DeveloperPortfolio
```

## Reproduce the API work

```bash
curl --fail --silent --show-error https://api.github.com/users/HRJ2008 -o API/github_profile.json
jq '{name: .name, repos: .public_repos, followers: .followers, joined: .created_at}' API/github_profile.json
curl --fail --silent --show-error https://jsonplaceholder.typicode.com/posts -o API/sample_posts.json
jq length API/sample_posts.json
```

See [`API/api_summary.md`](API/api_summary.md) for the explanation. The saved responses can also be inspected with `python3 API/inspect_responses.py`. Required screenshot filenames are documented in [`Screenshots/README.md`](Screenshots/README.md).

## Screenshot evidence

- [GitHub profile](Screenshots/github_profile.png) with my bio, skills table, and pinned capstone.
- [LinkedIn profile](Screenshots/linkedin_profile.png) with education and the DeveloperPortfolio project.
- [Live website](Screenshots/github_pages.png) deployed on GitHub Pages.
- [Backup demonstration](Screenshots/backup_demo.png) renders the saved Ubuntu command and its successful output. The [plain-text trace](ShellScripts/backup_output.txt) contains the same output.

## Academic integrity

The Linux and Bash outputs were captured on the workstation using Ubuntu on WSL 2. The profile and website screenshots show the corresponding live accounts and deployment.
