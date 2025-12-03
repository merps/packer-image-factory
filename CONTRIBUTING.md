# Contributing

Thank you for considering a contribution to this project.

## Workflow

1. Create a feature branch from `main`:

   ```bash
   git checkout -b feature/<short-description>
   ```

2. Make your changes and ensure:

   - Code is formatted.
   - Tests pass locally.
   - Documentation is updated if behaviour changed.

3. Run pre-commit:

   ```bash
   pre-commit run --all-files
   ```

4. Push your branch and open a Merge Request (MR):

   - Use the default MR template.
   - Link related issues.
   - Provide a clear, concise description of the change.

## Commit Messages

- Use meaningful commit messages.
- Recommended minimal style:

  - `feat: <summary>` for new features
  - `fix: <summary>` for bug fixes
  - `docs: <summary>` for documentation changes
  - `chore: <summary>` for non-functional changes

## Code Style & Quality

- Respect linters and formatters configured via `pre-commit`.
- Add or update tests in `src/python_app/tests/` for Python changes.
- For infrastructure changes in `infra/terraform`:
  - Run `terraform fmt` and `terraform validate` locally before pushing.

## Security

- Do not commit secrets. Talisman and pre-commit hooks help, but cannot guarantee safety.
- If you suspect a secret has been committed, rotate it immediately and raise a security issue.

For security reporting, see [`SECURITY.md`](SECURITY.md).
