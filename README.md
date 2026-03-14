# Governed Data Platform Infra

Terraform project for a governed data platform foundation with environment overlays, S3-based lake storage, ETL execution IAM, observability primitives, and cost-control guardrails.

## Why this repo exists

Most data engineering portfolios show transformations but skip the environment-management layer that makes those systems deployable and supportable. This project exists to show:

- environment-aware Terraform structure for `dev`, `stage`, and `prod`
- secure lake storage patterns with encryption, lifecycle, and public access blocking
- ETL service IAM with scoped S3, CloudWatch, and Secrets Manager access
- observability hooks through log groups, SNS alerts, and metric alarms
- cost hygiene through tagging standards and budget thresholds

## Architecture

```mermaid
flowchart LR
  A["Environment overlay<br/>dev | stage | prod"] --> B["Context module<br/>naming + tags"]
  B --> C["Data lake bucket module<br/>raw + curated zones"]
  B --> D["ETL service role module<br/>least-privilege IAM"]
  B --> E["Observability module<br/>logs + alarms + notifications"]
  C --> F["S3 lake foundation"]
  D --> G["Glue / ECS / Databricks runners"]
  E --> H["CloudWatch + SNS"]
  F --> I["Governed bronze / silver / gold datasets"]
  G --> I
```

## Business problem

Healthcare and pharma data platforms often accumulate hand-built environment configuration, broad IAM, inconsistent tagging, and weak alerting. That creates deployment drift, poor auditability, and uncontrolled spend. This repo standardizes the infrastructure layer so delivery teams can stand up governed environments with consistent controls.

## What is included

- `modules/context`: naming and tagging conventions
- `modules/data_lake_bucket`: S3 lake bucket with versioning, encryption, lifecycle, and public access controls
- `modules/etl_service_role`: execution role for ETL jobs and batch workloads
- `modules/observability`: CloudWatch log group, SNS topic, and error alarm
- `envs/dev`, `envs/stage`, `envs/prod`: environment overlays with different budget thresholds and retention settings
- `.github/workflows/terraform.yml`: CI checks for formatting and validation

## Validation

From any environment directory:

```bash
terraform init -backend=false
terraform validate
```

Formatting:

```bash
terraform fmt -recursive
```

## Operational considerations

- all resources are tagged by environment, owner, compliance scope, and cost center
- buckets enforce encryption, versioning, and public access blocking
- ETL role permissions are scoped to the specific bucket and log group
- CloudWatch alarm thresholds can route to environment-specific notification topics
- budget thresholds are lower in non-prod to surface accidental spend quickly

## Next extensions

- VPC networking and interface endpoints
- KMS customer-managed keys
- Lake Formation permissions
- GitHub OIDC deployment role
- drift detection and policy-as-code gates
