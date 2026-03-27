# File Templates

Templates for each file type in a Udacity exercise. Replace `[BRACKETED]` placeholders with exercise-specific content.

---

## Exercise README Template

`exercise/README.md` — Brief overview pointing to starter/ and solution/.

```markdown
# Module [N]: [Module Title] - Exercise

## Exercise: [Full Exercise Title]

[1-2 sentence description of what the exercise covers.]

**Skills Assessed:**
- [Skill description]

**Folders:** `starter/` and `solution/`
```

> **Note:** No skill codes (e.g., "4.2.5:") in this file — it's student-facing.

---

## Starter README Template

`exercise/starter/README.md` — Console-first student instructions.

```markdown
# Exercise: [Exercise Title]

## Overview

- **Module**: [N] - [Module Title]
- **Duration**: 30-45 minutes
- **Difficulty**: Beginner

> **Note:** CLI commands for all operations in this exercise are available alongside the exercise instructions.

### Prerequisites
- Completed Module [N] lectures and demos
- Cloud9 environment set up in your Vocareum lab (see the setup video in the course Studio)
- [Any additional prerequisites]

### Learning Objectives
After completing this exercise, you will be able to:
- [Objective 1]
- [Objective 2]

---

## Scenario

[ShopFast-themed context — 1-2 paragraphs setting the scene.]

You've been asked to [specific investigation/implementation]:
1. [Goal 1]
2. [Goal 2]
3. [Goal 3]

---

## Setup

1. Download **student-[exercise-slug]-scripts.zip** from the lesson resources
2. Open your **Cloud Resources** (at the top of your screen) in another tab
3. Navigate to **Cloud9** and open your environment
   - If you haven't created your Cloud9 environment yet, refer to the setup video in the course Studio
4. Upload the zip file by clicking the **Upload** button and selecting the file
5. In the terminal, unzip and navigate into the folder:
   \`\`\`bash
   unzip student-[exercise-slug]-scripts.zip
   cd student-[exercise-slug]-scripts
   \`\`\`
6. Run the deploy script:
   \`\`\`bash
   chmod +x scripts/deploy.sh scripts/cleanup.sh
   ./scripts/deploy.sh
   \`\`\`

This creates:
- [Resource 1]
- [Resource 2]

---

## Exercise Tasks

### Task 1: [Task Title] (10 min)

[One-sentence goal describing what to create/configure.]

| Setting | Value |
|---------|-------|
| [Setting 1] | [Value 1] |
| [Setting 2] | [Value 2] |

> **Need a refresher?** See the **[Demo Title]** demo.

<details>
<summary><strong>CLI Alternative</strong></summary>

\`\`\`bash
aws [service] [command] --[flag] [value]
\`\`\`
</details>

---

### Task 2: [Task Title] (10 min)

[Similar structure...]

---

## Verification

To verify you have completed the exercise successfully:

1. **[Check 1]:** [How to verify]
2. **[Check 2]:** [How to verify]

---

## Deliverables

- [ ] [Deliverable 1]
- [ ] [Deliverable 2]
- [ ] [Screenshot of ...]

---

## Cleanup

When finished, run the cleanup script:

\`\`\`bash
chmod +x scripts/cleanup.sh
./scripts/cleanup.sh
\`\`\`

Or clean up manually:

1. **Delete [resource]:** In **[Service]** console, [steps]
2. **Delete [resource]:** In **[Service]** console, [steps]

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| [Common issue 1] | [Resolution] |
| [Common issue 2] | [Resolution] |

---

## Skills Assessed

This exercise assesses the following AWS Developer Exam skills:

- [Skill description]
```

> **Code Replacement Pattern:** If the exercise involves modifying Lambda code, the deploy.sh should embed a TODO-scaffolded version of the starter code. Each TODO marker (`# ── TODO N: description ──`) identifies where students add new code. The student README Task 2 should then walk students through each TODO incrementally — providing just the code snippet for that step plus a 1-2 sentence explanation — rather than a single "select all and replace" block. See Modules 8, 10, and 14 as reference implementations.

> **Note:** No skill codes in student-facing files. No "(Skill X.Y.Z)" in Learning Objectives or Skills Assessed.

---

## Solution README Template

`exercise/solution/README.md` — Brief reference doc pointing to subfolders.

```markdown
# Exercise Solution: [Exercise Title]

## Folders

- **`bash_scripts/`** — Deploy, cleanup, and verification scripts
  - `deploy.sh` — [Brief description of what deploy creates] (identical to `../starter/scripts/`)
  - `cleanup.sh` — Comprehensive teardown of all resources (identical to `../starter/scripts/`)
  - `verify_environment.sh` — Pre-recording setup and verification (instructor-only)

- **`instructor_guides/`** — Recording materials
  - `pre_recording_setup.md` — Steps to prepare the environment before recording
  - `detailed_script.md` — Inline-style recording script
  - `cli_commands.md` — CLI reference grouped by exercise task
```

---

## Pre-Recording Setup Template

`exercise/solution/instructor_guides/pre_recording_setup.md` — Environment setup checklist.

```markdown
# Exercise Recording: Environment Setup

---

### Step 1: Deploy Exercise Infrastructure

\`\`\`bash
cd starter/scripts
chmod +x deploy.sh cleanup.sh
./deploy.sh
\`\`\`

Verify the output shows all [N] steps completed successfully.

### Step 2: Verify and Prepare Environment

\`\`\`bash
cd ../../solution/bash_scripts
chmod +x verify_environment.sh
./verify_environment.sh
\`\`\`

This script automates all pre-recording preparation:
1. [Verification step 1]
2. [Verification step 2]
3. [Resource creation / baseline traffic / smoke tests]

All checks should show PASS (warnings are acceptable). If any checks FAIL, review the output and fix before recording.

---

## Ready to Record

Once `verify_environment.sh` completes successfully:
1. [Condition 1]
2. [Condition 2]
3. [Condition 3]

Proceed with the `detailed_script.md` in this folder.

---

## Post-Recording Cleanup

As always, remember to run the cleanup script before closing your lab session.

\`\`\`bash
cd starter/scripts
./cleanup.sh
\`\`\`
```

---

## Deploy Script Template

`exercise/starter/scripts/deploy.sh` (and identical copy at `exercise/solution/bash_scripts/deploy.sh`)

```bash
#!/bin/bash
#
# Exercise Deploy Script: Module [N] - [Title]
# Deploys [resources] using SAM/CloudFormation
# Run this in a blank Vocareum lab environment
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

AWS_REGION="${AWS_REGION:-us-east-1}"
STACK_NAME="shopfast-exercise-module[N]"
# [Additional resource name variables]

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Module [N] Exercise: Deploy Infrastructure${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

# ── Step 1/N: Create S3 Bucket for SAM Artifacts ──────────────────────
echo -e "${YELLOW}Step 1/[N]: Creating S3 bucket for SAM artifacts...${NC}"

ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
SAM_BUCKET="shopfast-sam-exercise-${ACCOUNT_ID}"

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

# ── Step N-1/N: Generate Mixed Traffic ────────────────────────────────
echo ""
echo -e "${YELLOW}Step [N-1]/[N]: Generating mixed traffic...${NC}"

[Traffic generation loop with color-coded output]

echo -e "${GREEN}✓ Mixed traffic generated${NC}"

# ── Step N/N: Summary ────────────────────────────────────────────────
echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Deployment Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "Resources created (via CloudFormation stack: ${STACK_NAME}):"
echo "  [Resource 1]: [name]"
echo "  [Resource 2]: [name]"
echo ""
echo "When finished, run ./cleanup.sh to delete all resources."
```

---

## Cleanup Script Template

`exercise/starter/scripts/cleanup.sh` (and identical copy at `exercise/solution/bash_scripts/cleanup.sh`)

```bash
#!/bin/bash
#
# Exercise Cleanup Script: Module [N] - [Title]
# Removes all resources created by deploy.sh AND student exercises
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

AWS_REGION="${AWS_REGION:-us-east-1}"
STACK_NAME="shopfast-exercise-module[N]"

echo -e "${YELLOW}========================================${NC}"
echo -e "${YELLOW}  Module [N] Exercise: Cleanup${NC}"
echo -e "${YELLOW}========================================${NC}"
echo ""

# ── Delete student-created resources first (not in stack) ────────────
# [CloudWatch alarms, SNS topics/subscriptions, etc.]
echo -e "${YELLOW}Deleting student-created resources...${NC}"
[cleanup commands with 2>/dev/null || true]
echo -e "${GREEN}✓ Student-created resources deleted${NC}"

# ── Delete CloudFormation stack ──────────────────────────────────────
echo -e "${YELLOW}Deleting CloudFormation stack: ${STACK_NAME}...${NC}"
aws cloudformation delete-stack --stack-name "$STACK_NAME" --region "$AWS_REGION" 2>/dev/null || true
echo "Waiting for stack deletion to complete..."
aws cloudformation wait stack-delete-complete --stack-name "$STACK_NAME" --region "$AWS_REGION" 2>/dev/null || true
echo -e "${GREEN}✓ CloudFormation stack deleted${NC}"

# ── Delete CloudWatch log group ──────────────────────────────────────
echo -e "${YELLOW}Deleting CloudWatch log group...${NC}"
aws logs delete-log-group --log-group-name "/aws/lambda/[FUNCTION_NAME]" --region "$AWS_REGION" 2>/dev/null || true
echo -e "${GREEN}✓ Log group deleted${NC}"

# ── Delete SAM artifacts bucket ──────────────────────────────────────
echo -e "${YELLOW}Deleting SAM artifacts bucket...${NC}"
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
SAM_BUCKET="shopfast-sam-exercise-${ACCOUNT_ID}"
aws s3 rb "s3://${SAM_BUCKET}" --force 2>/dev/null || true
echo -e "${GREEN}✓ SAM bucket deleted${NC}"

echo ""
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Cleanup Complete!${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo "All exercise resources have been removed."
```

---

## Verify Environment Script Template

`exercise/solution/bash_scripts/verify_environment.sh` — Instructor-only pre-recording verification. NOT in starter/scripts/.

```bash
#!/bin/bash
#
# Verify Environment: Module [N] - [Title]
# Automates pre-recording setup: verifies deployment, creates exercise-specific
# resources, generates baseline traffic, and runs smoke tests.
#
# Run AFTER deploy.sh — this is an instructor-only script (not in starter/).
#

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

AWS_REGION="${AWS_REGION:-us-east-1}"
STACK_NAME="shopfast-exercise-module[N]"
# [Additional resource name variables]

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Module [N]: Verify Environment${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""

PASS_COUNT=0
FAIL_COUNT=0
WARN_COUNT=0

check_result() {
    local name=$1
    local status=$2
    local message=$3

    if [ "$status" == "PASS" ]; then
        echo -e "${GREEN}[PASS]${NC} ${name}: ${message}"
        ((PASS_COUNT++))
    elif [ "$status" == "WARN" ]; then
        echo -e "${YELLOW}[WARN]${NC} ${name}: ${message}"
        ((WARN_COUNT++))
    else
        echo -e "${RED}[FAIL]${NC} ${name}: ${message}"
        ((FAIL_COUNT++))
    fi
}

# ── Section 1/N: Verify Deployment ──────────────────────────────────
echo -e "${YELLOW}Section 1/[N]: Verify Deployment${NC}"
echo ""

# [Check CloudFormation stack, Lambda, log group, queues, etc.]
# Example:
# STACK_STATUS=$(aws cloudformation describe-stacks \
#     --stack-name "${STACK_NAME}" \
#     --query 'Stacks[0].StackStatus' \
#     --output text --region "${AWS_REGION}" 2>/dev/null || echo "NOT_FOUND")
# if [ "$STACK_STATUS" == "CREATE_COMPLETE" ] || [ "$STACK_STATUS" == "UPDATE_COMPLETE" ]; then
#     check_result "CF Stack" "PASS" "${STACK_NAME}"
# else
#     check_result "CF Stack" "FAIL" "Stack not found — run deploy.sh first"
# fi

echo ""

# ── Section 2/N: Create Exercise-Specific Resources ─────────────────
# [SNS topics, subscriptions, etc. — idempotent operations]

echo ""

# ── Section 3/N: Clean Prior State ──────────────────────────────────
# [Delete alarms, reset state from prior attempts]

echo ""

# ── Section 4/N: Generate Baseline Traffic ──────────────────────────
# [Lambda invocations, API calls, etc.]

echo ""

# ── Section 5/N: Smoke Test ─────────────────────────────────────────
# [Normal invocation, error invocation, verify expected behavior]

echo ""

# ── Summary ─────────────────────────────────────────────────────────
echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  Verification Summary${NC}"
echo -e "${GREEN}========================================${NC}"
echo ""
echo -e "Passed:   ${GREEN}${PASS_COUNT}${NC}"
echo -e "Warnings: ${YELLOW}${WARN_COUNT}${NC}"
echo -e "Failed:   ${RED}${FAIL_COUNT}${NC}"
echo ""

if [ $FAIL_COUNT -gt 0 ]; then
    echo -e "${RED}Some checks failed. Review the output above and fix before recording.${NC}"
    exit 1
elif [ $WARN_COUNT -gt 0 ]; then
    echo -e "${YELLOW}Environment ready with warnings — review before recording.${NC}"
    exit 0
else
    echo -e "${GREEN}Environment is ready to record!${NC}"
    exit 0
fi
```

### Verify Environment Script Rules

- **Instructor-only**: Lives in solution/bash_scripts/ only, NOT in starter/scripts/
- **check_result() pattern**: Every check produces a PASS/WARN/FAIL result
- **Sections**: Verify Deployment → Create Resources → Clean Prior State → Generate Traffic → Smoke Test → Summary
- **Idempotent**: Safe to run multiple times (uses create-topic which is idempotent, tolerates missing alarms, etc.)
- **Exit code**: 0 if all PASS or WARN only, 1 if any FAIL

---

## CLI Commands Template

`exercise/solution/instructor_guides/cli_commands.md` — CLI reference grouped by exercise task.

```markdown
# [Exercise Title] - CLI Commands Reference

All CLI commands for the [Exercise Title] exercise, grouped by task.

---

## [Task 1 Name]

### [Sub-operation]

\`\`\`bash
aws [service] [command] \
  --[flag] [value]
\`\`\`

---

## [Task 2 Name]

### [Sub-operation]

\`\`\`bash
aws [service] [command] \
  --[flag] [value]
\`\`\`

---

## Verify

\`\`\`bash
aws [service] [describe/list command]
\`\`\`

---

## Cleanup

\`\`\`bash
# [Step-by-step cleanup commands]
\`\`\`
```
