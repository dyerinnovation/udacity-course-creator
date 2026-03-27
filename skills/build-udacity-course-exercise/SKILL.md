---
name: build-udacity-course-exercise
description: >
  Build complete exercise folders for Udacity courses. Use when asked to
  create, build, or scaffold a hands-on exercise for any Udacity module.
  Generates the full folder structure (starter/, solution/), Console-first
  student README, deploy/cleanup scripts, inline-style detailed recording
  script for solution videos, and CLI commands reference. Also use when
  updating or reformatting existing exercises to match the standard pattern.
---

# Build Udacity Course Exercise

> **Note:** "Module" and "lesson" are interchangeable terms. This course uses "module" but other courses may use "lesson".

## Overview

Builds a complete, ready-to-record exercise folder for a Udacity AWS course module. The output is a `module-X-name/exercise/` directory containing everything needed: student instructions, deploy/cleanup scripts, a recording script, and CLI reference.

## Workflow

Follow these steps sequentially. Load the referenced file from `references/` when you reach the step that needs it.

### Step 1: Gather Exercise Context

Before writing any files, confirm or determine:
- **Module number and title** (e.g., "Module 12 - Setting Up CloudWatch Alarms with SNS Notifications")
- **Module folder name** (kebab-case, e.g., `module-12-setting-up-cloudwatch-alarms-with-sns-notifications`)
- **AWS services/tools used** (e.g., SNS, CloudWatch Alarms, Lambda)
- **Exercise tasks** — what the student will do (3-5 tasks, Console-based)
- **Skills assessed** — Udacity skill codes (e.g., 4.2.5)
- **Infrastructure needed** — what deploy.sh must create
- **Student-created resources** — what cleanup.sh must remove beyond the stack

### Step 2: Scaffold Directory Structure

Run `scripts/scaffold_exercise.sh <module-folder-name>` to create the directory tree, or create it manually:

```
module-X-name/
  exercise/
    README.md
    starter/
      README.md
      scripts/
        deploy.sh
        cleanup.sh
    solution/
      README.md
      bash_scripts/
        deploy.sh
        cleanup.sh
        verify_environment.sh
      instructor_guides/
        pre_recording_setup.md
        detailed_script.md
        cli_commands.md
```

### Step 3: Write starter/README.md

Console-first student instructions. See **references/file-templates.md → "Starter README Template"** for the full template with all required sections.

Key rules:
- Tasks use the **values table + demo reference** format: one-sentence goal, a settings/values table, and a "Need a refresher?" link to the relevant demo — NOT click-by-click Console walkthroughs (demos teach the HOW; exercises are "now it's your turn")
- CLI commands in `<details><summary>CLI Alternative</summary>` sections
- Batch/automation operations that have no good Console equivalent (e.g., Lambda batch invocations) can remain CLI
- Prerequisites reference Cloud9 in Vocareum lab (NOT "AWS credentials configured")
- Setup section follows the Cloud9 zip upload pattern (download zip → Cloud9 → upload → unzip → deploy)
- No skill codes (e.g., "(Skill 4.2.5)") in any student-facing text — keep in internal docs only
- Include troubleshooting table, deliverables checklist, skills assessed (without codes)

### Step 4: Write deploy.sh + cleanup.sh

Infrastructure-as-code scripts. See **references/file-templates.md → "Deploy Script Template"** and **"Cleanup Script Template"**.

Key rules:
- SAM/CloudFormation for infrastructure where applicable
- Color-coded output (GREEN/YELLOW/RED), step numbering (`Step X/N:`)
- Idempotent (check-before-create pattern)
- Deploy includes example traffic generation as a built-in step
- Cleanup handles BOTH stack resources AND student-created resources
- Copy deploy.sh and cleanup.sh to both starter/scripts/ and solution/bash_scripts/ (they're identical)

### Step 5: Write solution/README.md

Brief reference doc pointing to `bash_scripts/` and `instructor_guides/`. See **references/file-templates.md → "Solution README Template"**.

Key rules:
- Lists the two subfolders and their contents
- Lists verify_environment.sh as instructor-only (not in starter/)
- No setup steps (those live in `instructor_guides/pre_recording_setup.md`)

### Step 6: Write verify_environment.sh and pre_recording_setup.md

Write the verification script and the simplified pre-recording setup doc. See **references/file-templates.md → "Verify Environment Script Template"** and **"Pre-Recording Setup Template"**.

Key rules:
- `verify_environment.sh` automates all pre-recording preparation using the `check_result()` PASS/WARN/FAIL pattern
- The script verifies deployment, creates exercise-specific resources, generates baseline traffic, and runs smoke tests
- `pre_recording_setup.md` is just 2 steps: run deploy.sh, then run verify_environment.sh
- No raw CLI commands in pre_recording_setup.md — the script handles everything
- Post-Recording Cleanup reminder at the end

### Step 7: Write detailed_script.md

Recording script in inline style. See **references/script-style-guide.md** for the three core rules, four video feedback rules, and canonical example.

Key rules:
- **NO "Say:"/"Actions:" blocks** — inline actions with narration
- **One thought per bullet**: Every sentence gets its own `-` bullet. Never write a paragraph as a single long line. Sub-points use indented `  -` bullets.
- First person, conversational, action-oriented
- `-` bullets for all narration and actions, indented `-` for sub-steps
- Timestamped section headers: `### [M:SS] Section Title`
- Script structure: Duration header → Script sections → Post-Recording Cleanup

Video feedback rules (from solution video review):
- **Clear intro**: Start with 1-2 sentence summary of what we'll build; students already know the context from lectures
- **Balanced explanations**: Explain clearly without over-explaining; brief context connecting steps is good, but don't lecture
- **Casual tone from start**: Conversational from the very first words; avoid stiff/scripted-sounding delivery
- **Self-contained**: Never reference other exercises or lessons ("just like last time", "this time", "when you get to your project"); each exercise stands alone
- **Solution code inline**: If the exercise has a "paste solution code" step, include the full code block in the script — don't just reference the README
- **Deploy walkthrough**: Every recording script starts with a brief section showing Cloud9 setup: navigate to Cloud9, upload the exercise zip, unzip it, and run deploy.sh. Briefly note what gets created. This section must be present even when the deploy is straightforward — viewers need to see the full setup process.

### Step 8: Write cli_commands.md

CLI reference grouped by exercise task. See **references/file-templates.md → "CLI Commands Template"**.

Key rules:
- Group by exercise task (match starter/README.md task names)
- Copy-pasteable commands
- Include cleanup commands at the end

### Step 9: Write exercise/README.md

Brief overview (10-15 lines) pointing to starter/ and solution/. See **references/file-templates.md → "Exercise README Template"**.

### Step 10: Create Student Zip

After all files are written, create the student download zip:

```
student-[exercise-slug]-scripts/
  README.md              # Copy of starter/README.md
  scripts/
    deploy.sh            # Copy of starter/scripts/deploy.sh
    cleanup.sh           # Copy of starter/scripts/cleanup.sh
```

- **Naming**: `student-[exercise-slug]-scripts.zip` (e.g., `student-create-notification-alerts-scripts.zip`)
- **Location**: `exercise/starter/student-[exercise-slug]-scripts.zip`
- The exercise slug is a short kebab-case name for the exercise (e.g., `create-notification-alerts`)
- Create a temp directory, copy the three files into the structure above, zip, and place in `starter/`
- **Distribution**: The zip is uploaded to the Udacity workspace as a lesson resource — students download it from within the lesson. Exercise starter content does NOT go into the starter GitHub repo. The starter repo is only for the course project.

### Step 11: Write Module Objectives File

If the module doesn't already have a `module-N-slug-objectives.md` file, create one at the module root (e.g., `module-X-name/module-N-slug-objectives.md`).

**File format:**
```
# Module N: [Module Title] — Learning Objectives

At the end of this module, a student will be able to:

- [Objective 1]
- [Objective 2]
- [Objective 3]
```

Key rules:
- 3-4 objectives using Bloom's taxonomy action verbs (Apply, Implement, Configure, Debug, Analyze)
- Focus on hands-on skills demonstrated in the demo/exercise, not conceptual understanding
- Cross-reference the paired odd module's lecture objectives for complementary phrasing
- These objectives are uploaded to Studio's lesson scope page via the `upload-udacity-lesson-objectives` skill
- Skip this step if `module-N-slug-objectives.md` already exists

### Step 12: Write Module Scope File

If the module doesn't already have a `module-N-scope.md` file, create one at the module root (e.g., `module-X-name/module-N-scope.md`).

**File format:**
```
# Module N: [Module Title] — Lesson Scope

## Studio Lesson Metadata

- **Lesson ID**: [lesson_id from lesson-objectives-data.md]
- **Duration**: [N] minutes
- **Summary**: [summary text, ≤200 chars]

## Learning Objectives Source

- `module-N-slug-objectives.md` (in this folder)
```

Key rules:
- Look up the lesson ID from `update-udacity-lesson-scope/references/lesson-objectives-data.md`
- Duration is typically 30 minutes for regular modules
- Summary should be a concise description of the module's hands-on focus (≤200 chars)
- Skip this step if `module-N-scope.md` already exists

## Key Rules (Always in Context)

1. **Console/UI-first**: Student instructions use the service console; CLI/API in `<details>` sections
2. **Script style**: Inline actions, first person, HOW not WHY (see references/script-style-guide.md)
3. **Infrastructure-as-code**: SAM/CloudFormation for deploy where applicable
4. **Persistent lab environment**: Lab instances persist across the course — EVERY exercise needs deploy AND cleanup scripts, even when students create resources manually
5. **Cleanup completeness**: Must handle both stack-managed resources AND student-created resources (alarms, topics, subscriptions, etc.)
6. **Deploy generates data**: Deploy scripts should generate example traffic/data to populate metrics, logs, etc. before the exercise begins
7. **Resource naming**: Use `shopfast-` prefix, exercise-specific stack names like `shopfast-exercise-moduleX`
8. **Flat structure**: Singular `exercise/` (not `exercises/`), no concept nesting
9. **Identical scripts**: deploy.sh and cleanup.sh are the same in starter/scripts/ and solution/bash_scripts/; verify_environment.sh is solution-only (NOT in starter/)
10. **Student zip**: Every exercise includes a `student-[slug]-scripts.zip` in `starter/` containing README.md + scripts/ — this zip is uploaded to the Udacity workspace as a lesson resource (NOT to the starter GitHub repo). Students download it from the lesson, upload to Cloud9, and unzip
11. **Module objectives**: Create `module-N-slug-objectives.md` at module root with 3-4 Bloom's taxonomy objectives if it doesn't already exist
12. **Module scope**: Create `module-N-scope.md` at module root with lesson ID, duration, and summary if it doesn't already exist
