# terraform-aws

Pull-request driven Terraform for AWS: VPC + ALB + Auto Scaling Group (nginx) + alarms.

```
bootstrap/   run once: state bucket + GitHub OIDC roles
modules/     network, web, monitoring (written once)
envs/        dev, stage, prod (only values + state differ))
.github/     plan on PR, apply on merge, daily drift check
```

## One-time setup

1. **Format first** (CI fails on unformatted code):
   `terraform fmt -recursive`
2. **Create the repo** on GitHub and push this folder to `main`.
3. **Bootstrap** (from your laptop, with AWS credentials):
   ```
   cd bootstrap
   terraform init
   terraform apply -var bucket_name=<unique-bucket> -var github_org=<you> -var github_repo=<repo>
   ```
   Note the outputs `plan_role_arn` and `apply_role_arn`.
   If your account already has a GitHub OIDC provider, delete that resource from `bootstrap/main.tf` and reference the existing one.
4. **Edit `envs/*/backend.hcl`**: put your bucket name in `bucket`.
5. **Edit `envs/*/terraform.tfvars`**: set `alarm_email`, `site_repo_url`, `certificate_arn`.
6. **Lock provider versions**: in each env run
   `terraform init -backend-config=backend.hcl` and commit the generated `.terraform.lock.hcl`.
7. **GitHub repo, Settings, Secrets and variables, Actions, Variables**:
   | Name | Value |
   |---|---|
   | `AWS_PLAN_ROLE_ARN` | plan_role_arn |
   | `AWS_APPLY_ROLE_ARN` | apply_role_arn |
   | `AWS_REGION` | ap-south-1 |
   | `DEPLOY_ENVS` | `["dev"]` (later `["dev","stage","prod"]`) |
8. **GitHub Settings, Environments**: create `dev`, `stage`, `prod`.
   Add **required reviewers** to `stage` and `prod`.
9. **GitHub Settings, Branches, protect `main`**:
   require a pull request, require approvals, require code owner review,
   require status checks (`fmt + security scan`, `plan (dev)`, ...), block direct pushes.
   (Private repos need a paid GitHub plan for branch protection and environment reviewers.)
10. Edit `.github/CODEOWNERS` with your GitHub username/team.

## Daily workflow

1. `git checkout -b change-something`, edit code under `envs/` or `modules/`.
2. Open a pull request: CI runs fmt + Checkov and posts a **plan comment per environment**.
3. A reviewer approves, then merge.
4. Merge triggers apply: `dev`, then `stage` (approval), then `prod` (approval).
5. Daily drift job fails if someone changed AWS by hand.

## Deploy a new website version

Push your site changes to its repo, then bump `site_version` (v2, v3, ...) in
`envs/<env>/terraform.tfvars` and open a PR. Servers are replaced in a rolling update.

## Notes

- Apply re-plans after approval; the PR plan is what reviewers read.
- The apply role is AdministratorAccess to start. Tighten it as you learn what you use.
- Checkov runs with `soft_fail: true`. Review findings, then set it to `false`.
- All three environments share one AWS account here. Real separation = one account per environment.
