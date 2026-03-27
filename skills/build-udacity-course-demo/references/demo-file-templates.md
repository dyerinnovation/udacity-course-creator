# Demo File Templates

Templates for each file type in a Udacity demo. Replace `[BRACKETED]` placeholders with demo-specific content.

---

## Demo README Template

`demo-N-slug/README.md` — Overview with objectives, resources, and quick start.

```markdown
# Module [N]: [Module Title] - Demo [M]

## Demo: [Full Demo Title]

### Overview

- **Module**: [N] - [Module Title]
- **Duration**: ~[X] minutes
- **Demo**: [M] of [Total]

[1-2 sentence description of what this demo covers and why it matters.]

### Learning Objectives

After watching this demo, students will understand:
- [Objective 1]
- [Objective 2]
- [Objective 3]

### AWS Services Used

- **[Service 1]**: [Brief description of how it's used in the demo]
- **[Service 2]**: [Brief description of how it's used in the demo]

### Additional Resources

- [AWS Documentation: Service Name](https://docs.aws.amazon.com/...)
- [AWS Documentation: Feature Name](https://docs.aws.amazon.com/...)

---

## Quick Start

### Deploy

\`\`\`bash
cd demo-N-slug-infrastructure-build-scripts
chmod +x deploy-demo-N-slug.sh cleanup-demo-N-slug.sh
./deploy-demo-N-slug.sh
\`\`\`

### Record

Follow the recording script in `demo-N-slug-recording-script.md`.

### Cleanup

\`\`\`bash
cd demo-N-slug-infrastructure-build-scripts
./cleanup-demo-N-slug.sh
\`\`\`

---

## Paired Exercise

This demo is followed by **[Exercise Title]** where students practice [brief description of what students do].
```

---

## Demo Detailed Script Template

`demo-N-slug/demo-N-slug-recording-script.md` — Inline-style recording script.

```markdown
# Demo: [Title] - Detailed Script

**Duration**: ~[X] min | **Module**: [N] | **Demo**: [M]

---

## Script

### [0:00] Introduction

- In this demo, we'll [brief description of what we'll demonstrate].
  - [Bullet 1: specific thing we'll show]
  - [Bullet 2: specific thing we'll show]
  - [Bullet 3: specific thing we'll show]
- I'll walk through everything in the Console.

---

### [0:20] Deploy Demo Environment

- Before we start, let's deploy our demo environment.
- I already have my **Cloud9** set up, so I'll run the deploy script: `bash ./demo-N-slug-infrastructure-build-scripts/deploy-demo-N-slug.sh`
- While that runs, here's what it sets up:
  - [Resource 1 description]
  - [Resource 2 description]
  - [Resource 3 description]
- I'll pause here and come back once it's finished.

*[cut/pause]*

- And we're back — the deployment is complete.
  - [Brief review of what was deployed]

---

### [M:SS] [Section Title]

- [Inline walkthrough content following the style guide rules]
  - [Sub-steps use indented bullets]

---

### [M:SS] [Next Section]

- [More content...]

---

### [M:SS] Wrap-Up

- So that's [brief recap of what was demonstrated].
  - [Key takeaway 1]
  - [Key takeaway 2]
- To review what we did:
  - Navigate to **[Service]** to see [what to verify]
  - Navigate to **[Service]** to see [what to verify]

---

## Post-Recording Cleanup

\`\`\`bash
cd demo-N-slug-infrastructure-build-scripts
./cleanup-demo-N-slug.sh
\`\`\`
```

---

## Demo Deploy Script Template

`demo-N-slug/demo-N-slug-infrastructure-build-scripts/deploy-demo-N-slug.sh` — Self-contained deployment + traffic generation.

> **⚠️ Vocareum IAM Constraint**: Vocareum lab environments use temporary credentials that do NOT support direct IAM API calls (`aws iam create-role`, `aws iam attach-role-policy`, etc.). These calls fail with `InvalidClientTokenId`. Always use SAM/CloudFormation with `--capabilities CAPABILITY_IAM` to create IAM roles — CloudFormation delegates IAM operations through its own service role, which works in Vocareum.

```bash
#!/bin/bash
#
# Demo Deploy Script: Module [N] - [Title]
# Deploys [resources] for the [demo name] demonstration
#
# Run this from the demo's demo-N-slug-infrastructure-build-scripts/ directory
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

AWS_REGION="${AWS_REGION:-us-east-1}"
STACK_NAME="shopfast-demo-module[N]"
# [Additional resource name variables]

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Module [N] Demo: Deploy Infrastructure${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# ── Step 1/N: Create S3 Bucket for SAM Artifacts ──────────────────────
echo -e "${YELLOW}Step 1/[N]: Creating S3 bucket for SAM artifacts...${NC}"

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
SAM_BUCKET="shopfast-sam-demo-${ACCOUNT_ID}"

if ! aws s3 ls "s3://${SAM_BUCKET}" 2>/dev/null; then
    aws s3 mb "s3://${SAM_BUCKET}" --region "${AWS_REGION}"
    echo -e "${GREEN}✓ Created SAM bucket: ${SAM_BUCKET}${NC}"
else
    echo -e "${GREEN}✓ SAM bucket already exists: ${SAM_BUCKET}${NC}"
fi

# ── Step 2/N: Write SAM Template ─────────────────────────────────────
echo ""
echo -e "${YELLOW}Step 2/[N]: Preparing SAM template...${NC}"

TEMP_DIR=$(mktemp -d)

cat > "${TEMP_DIR}/template.yaml" << 'SAMEOF'
[SAM template YAML]
SAMEOF

echo -e "${GREEN}✓ SAM template ready${NC}"

# ── Step 3/N: Write Lambda Function Code ──────────────────────────────
echo ""
echo -e "${YELLOW}Step 3/[N]: Writing Lambda function code...${NC}"

mkdir -p "${TEMP_DIR}/[function-dir]"

cat > "${TEMP_DIR}/[function-dir]/lambda_function.py" << 'PYEOF'
[Lambda function code]
PYEOF

echo -e "${GREEN}✓ Lambda function code ready${NC}"

# ── Step 4/N: SAM Build & Deploy ─────────────────────────────────────
echo ""
echo -e "${YELLOW}Step 4/[N]: Building and deploying with SAM...${NC}"
echo "  (This may take 1-2 minutes)"

cd "${TEMP_DIR}"
sam build --template-file template.yaml

sam deploy \
    --stack-name "${STACK_NAME}" \
    --s3-bucket "${SAM_BUCKET}" \
    --region "${AWS_REGION}" \
    --capabilities CAPABILITY_IAM \
    --no-confirm-changeset \
    --no-fail-on-empty-changeset

echo -e "${GREEN}✓ SAM stack deployed successfully${NC}"

rm -rf "${TEMP_DIR}"

# Wait for function to become active
echo "Waiting for function to become active..."
aws lambda wait function-active-v2 --function-name "[FUNCTION_NAME]" --region "$AWS_REGION" 2>/dev/null || sleep 5

# ── Step N-1/N: Generate Demo Traffic ────────────────────────────────
echo ""
echo -e "${YELLOW}Step [N-1]/[N]: Generating demo traffic...${NC}"

[Traffic generation loop with color-coded output]

echo -e "${GREEN}✓ Demo traffic generated${NC}"

# ── Step N/N: Summary ────────────────────────────────────────────────
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Demo Deployment Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Resources created (via CloudFormation stack: ${STACK_NAME}):"
echo "  [Resource 1]: [name]"
echo "  [Resource 2]: [name]"
echo ""
echo "When finished, run ./cleanup.sh to delete all resources."
```

---

## Demo Cleanup Script Template

`demo-N-slug/demo-N-slug-infrastructure-build-scripts/cleanup-demo-N-slug.sh` — Idempotent teardown.

```bash
#!/bin/bash
#
# Demo Cleanup Script: Module [N] - [Title]
# Removes all resources created by deploy.sh AND any demo resources
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

AWS_REGION="${AWS_REGION:-us-east-1}"
STACK_NAME="shopfast-demo-module[N]"

echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}  Module [N] Demo: Cleanup${NC}"
echo -e "${YELLOW}========================================${NC}"
echo ""

# ── Delete manually-created demo resources ────────────────────────────
echo -e "${YELLOW}Deleting demo resources...${NC}"
[cleanup commands with 2>/dev/null || true]
echo -e "${GREEN}✓ Demo resources deleted${NC}"

# ── Delete CloudFormation stack ──────────────────────────────────────
echo ""
echo -e "${YELLOW}Deleting CloudFormation stack: ${STACK_NAME}...${NC}"
aws cloudformation delete-stack --stack-name "$STACK_NAME" --region "$AWS_REGION" 2>/dev/null || true
echo "Waiting for stack deletion to complete..."
aws cloudformation wait stack-delete-complete --stack-name "$STACK_NAME" --region "$AWS_REGION" 2>/dev/null || true
echo -e "${GREEN}✓ CloudFormation stack deleted${NC}"

# ── Delete CloudWatch log group ──────────────────────────────────────
echo ""
echo -e "${YELLOW}Deleting CloudWatch log groups...${NC}"
aws logs delete-log-group --log-group-name "/aws/lambda/[FUNCTION_NAME]" --region "$AWS_REGION" 2>/dev/null || true
echo -e "${GREEN}✓ Log groups deleted${NC}"

# ── Delete SAM artifacts bucket ──────────────────────────────────────
echo ""
echo -e "${YELLOW}Deleting SAM artifacts bucket...${NC}"
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
SAM_BUCKET="shopfast-sam-demo-${ACCOUNT_ID}"
aws s3 rb "s3://${SAM_BUCKET}" --force 2>/dev/null || true
echo -e "${GREEN}✓ SAM bucket deleted${NC}"

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Cleanup Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "All demo resources have been removed."
```
