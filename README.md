# AWS Infrastructure Automation with Terraform & GitHub Actions

Automated AWS infrastructure provisioning using reusable Terraform modules (`networking`, `compute`), S3 remote state with native state locking, least-privilege IAM, GitHub OIDC authentication, and a gated GitHub Actions CI/CD workflow.

## Architecture
- **Networking module:** VPC, 2 public subnets across two AZs, Internet Gateway, public route table and associations, and a Security Group (HTTP port 80; optional restricted SSH).
- **Compute module:** Ubuntu 24.04 EC2 instance (IMDSv2 enforced, encrypted gp3 root volume), Elastic IP, IAM Role and Instance Profile (scoped read-only access to the application S3 bucket plus SSM Session Manager), and Nginx User Data landing page.
- **Storage:** S3 assets bucket with versioning enabled, AES-256 encryption, and all public access blocked.
- **Remote State:** Dedicated encrypted, versioned S3 bucket (`use_lockfile = true`).
- **CI/CD:** GitHub Actions pipeline executing `fmt`, `init`, `validate`, `plan`, downloadable `tfplan` artifact upload, manual `production` approval gate, `apply`, outputs summary, and live HTTP plus AWS CLI validation.

## Repository Structure
- `modules/networking/` – VPC, subnets, IGW, route table, Security Group
- `modules/compute/` – EC2, Elastic IP, IAM role/profile, Nginx `user_data.sh.tpl`
- `s3.tf`, `main.tf`, `variables.tf`, `outputs.tf`, `backend.tf`, `providers.tf`, `versions.tf`
- `.github/workflows/terraform.yml`

## Setup & Usage
1. Bootstrap the remote state S3 bucket and confirm `backend.tf` points to it.
2. Configure the GitHub OIDC provider and `GitHubActions-Terraform-Deploy` IAM role in AWS.
3. Add `AWS_ROLE_ARN` as a GitHub Actions Repository Secret.
4. Create a `production` GitHub Environment with **Required reviewers** enabled.
5. Push to `main`, download and review the `terraform-plan` artifact, approve the deployment, and open `application_url` from the workflow summary.

## Cleanup
Run `terraform init` and `terraform destroy` locally after capturing verification screenshots so the EC2 instance and Elastic IP do not keep incurring charges.