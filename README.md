# Repository Template

This repository is a **GitLab-ready skeleton** for application + infrastructure projects.
It is designed to be cloned or used as a base template for new services.

## Features

- GitLab CI/CD with modular includes
- `pre-commit` hooks for consistent formatting and linting
- Talisman configuration for secret scanning
- Terraform-ready `infra/terraform` layout
- Application scaffold in `src/`
- Documentation structure with Architecture Decision Records (ADRs)
- Issue and Merge Request templates
- CODEOWNERS and SECURITY policy

## Getting Started

1. **Use this template**

   - Create a new project from this repository in GitLab.
   - Or clone it and run:

     ```bash
     git remote remove origin
     git remote add origin <your-new-repo-url>
     ```

2. **Install dependencies**

   - Install `pre-commit` (Python):

     ```bash
     pip install pre-commit
     pre-commit install
     ```

   - Install Terraform (if you use `infra/terraform`).
   - Install Python tooling (if using `src/python_app`):

     ```bash
     pip install -r src/python_app/requirements.txt
     ```

3. **Run quality checks locally**

   ```bash
   pre-commit run --all-files
   ```

4. **First pipeline run**

   - Push to GitLab.
   - The default pipeline will run:
     - pre-commit checks
     - Terraform validation (if Terraform files are present)
     - Python tests (if enabled)
     - Security scans (if configured in your GitLab plan)

## Repository Layout

```text
repo-template/
├── .gitlab-ci.yml                 # Root CI entrypoint (includes modular jobs)
├── .pre-commit-config.yaml        # Local + CI pre-commit hooks
├── .talismanrc                    # Secret scanning config
├── .gitignore
├── .editorconfig
├── CHANGELOG.md
├── CODEOWNERS
├── CONTRIBUTING.md
├── LICENSE
├── README.md
├── SECURITY.md
├── ci/
│   └── includes/
│       ├── pre-commit.yml
│       ├── terraform.yml
│       ├── python.yml
│       ├── docker-build.yml
│       └── security.yml
├── docs/
│   ├── architecture.md
│   └── adr/
│       └── 0001-record-architecture-decisions.md
├── infra/
│   └── terraform/
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── README.md
├── src/
│   └── python_app/
│       ├── app.py
│       ├── __init__.py
│       ├── requirements.txt
│       └── tests/
│           └── test_example.py
└── .gitlab/
    ├── issue_templates/
    │   ├── Bug.md
    │   └── Feature.md
    └── merge_request_templates/
        └── Default.md
```

## Conventions

- **Changelog format**: [Keep a Changelog](https://keepachangelog.com/en/1.0.0/)
- **Versioning**: Semantic Versioning (SemVer) `MAJOR.MINOR.PATCH`
- **Branching**: `main` (or `master`) as the protected branch, feature branches via
  `feature/<short-description>`.

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for full contribution guidelines.
