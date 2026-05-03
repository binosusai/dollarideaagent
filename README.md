# Draft POC: Dollar idea agent

This is a complete proof-of-concept package for `Dollar idea agent`.

## What Is Included
- Static frontend in `frontend/`
- Python stdlib backend API in `backend/`
- SQLite local persistence generated at runtime
- Terraform entrypoint in `infra/terraform/` that references the shared platform modules
- GitHub Actions checks in `.github/workflows/poc-ci.yml` that document shared workflow usage
- Local setup and deployment docs in `docs/`
- DevOps policy in `docs/devops.md`
- Project rule references in `PROJECT_RULES.md`

## Run Locally

```bash
python3 backend/app.py
```

Then open `http://localhost:8000`.
