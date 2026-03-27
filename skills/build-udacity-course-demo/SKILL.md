---
name: build-udacity-course-demo
description: >
  Build complete demo folders for Udacity courses. Generates inline-style
  recording scripts, deploy/cleanup infrastructure, and README with AWS
  resource links. Also converts old Say:/Actions: format to inline style.
---

# Build Udacity Course Demo

> **Note:** "Module" and "lesson" are interchangeable terms. This course uses "module" but other courses may use "lesson".

## Overview

Builds a complete, ready-to-record demo folder for a Udacity AWS course module. The output is a `module-X-name/demos/demo-N-slug/` directory containing everything needed: demo README, deploy/cleanup scripts, a detailed recording script, and optional demo code for live-coding demos.

Demos are **instructor-only** — there are no student-facing files (no starter/, no student zips).

## Workflow

Follow these steps sequentially. Load the referenced file from `references/` when you reach the step that needs it.

### Step 1: Gather Demo Context

Before writing any files, confirm or determine:
- **Module number and title** (e.g., "Module 4 - Navigating CloudWatch Logs")
- **Module folder name** (kebab-case, e.g., `module-4-navigating-cloudwatch-logs`)
- **Demo number and slug** (e.g., demo 1, slug `filtering-cloudwatch-logs`)
- **AWS services/tools used** (e.g., CloudWatch Logs, Logs Insights)
- **Demo objectives** — what the viewer will learn (3-5 objectives)
- **Paired exercise** — which exercise follows this demo (for cross-references)
- **Infrastructure needed** — what deploy.sh must create
- **Live coding** — does this demo involve modifying code? If yes, plan before/after code

### Step 2: Scaffold Directory Structure

Run `scripts/scaffold_demo.sh <module-folder-name> <demo-slug>` to create the directory tree, or create it manually. The scaffold creates a `demo-N-slug-infrastructure-build-scripts/` directory (not `infrastructure/`) and a `demo-N-slug-recording-script.md` file at the demo root (not in a `scripts/` directory). See **references/demo-pattern.md** for the target structure.

### Step 3: Write README.md

Demo overview with objectives, AWS resources, and links. See **references/demo-file-templates.md → "Demo README Template"**.

Key rules:
- Overview metadata must be bulleted: `- **Module**: ...`, `- **Duration**: ...`
- Include learning objectives (3-5 bullet points)
- List AWS services and resources used
- Include additional resource links from Course_Lessons.md
- Quick start section: deploy → record → cleanup

### Step 4: Write deploy-demo-N-slug.sh

Infrastructure deployment script inside `demo-N-slug-infrastructure-build-scripts/`. See **references/demo-file-templates.md → "Demo Deploy Script Template"**.

Key rules:
- SAM/CloudFormation for infrastructure where applicable
- Color-coded output (GREEN/YELLOW/RED), step numbering (`Step X/N:`)
- Idempotent (check-before-create pattern)
- Deploy includes example traffic/data generation
- Resource naming: `shopfast-demo-` prefix, stack names like `shopfast-demo-moduleX`
- **Self-contained**: Inline all utilities — no `_shared/` references or external imports

### Step 5: Write cleanup-demo-N-slug.sh

Idempotent teardown script inside `demo-N-slug-infrastructure-build-scripts/`. See **references/demo-file-templates.md → "Demo Cleanup Script Template"**.

Key rules:
- Handles BOTH stack resources AND any manually created resources
- Every deletion uses `2>/dev/null || true` for idempotency
- Deletes log groups, SAM buckets, and any ephemeral resources
- Mirrors the deploy.sh structure

### Step 6: Write demo-N-slug-recording-script.md

Recording script at the demo root in inline style. See **references/script-style-guide.md** for the three core rules, video feedback rules, and canonical example.

Key rules:
- **NO "Say:"/"Actions:" blocks** — inline actions with narration
- **One thought per bullet**: Every sentence gets its own `-` bullet. Sub-points use indented `  -` bullets.
- First person, conversational, action-oriented
- Timestamped section headers: `### [M:SS] Section Title`
- **Duration**: ~5 minutes per demo (shorter than exercises)
- **Intro pattern**: "In this demo, we'll..." + bulleted list of what we'll cover
- **Incremental code changes**: Show changes piece by piece, explain each, then move on
- Deploy walkthrough: "Before we start, let's deploy our demo environment..."
- Wrap-up includes navigation instructions for review steps
- End with Post-Recording Cleanup section

### Step 7: Write demo_code/ (if applicable)

Only needed for demos that involve live coding or code modification.

Key rules:
- `before/` contains the code as it exists at the start of the demo
- `after/` contains the code after all demo modifications
- Code files should be complete and runnable
- Include comments marking key changes between before/after

### Step 8: Write Infrastructure Templates (if needed)

CloudFormation/SAM YAML templates that deploy.sh references.

Key rules:
- Place in `infrastructure/templates/` directory
- Use standard AWS SAM template structure
- Only create if deploy.sh needs external templates (prefer inline templates in deploy.sh for simplicity)

### Step 9: Cross-Reference Resource Links

Verify all AWS documentation links against `Course_Lessons.md`:
- Each service mentioned should have relevant documentation links in the README
- Link format: standard markdown `[Title](URL)`
- Verify links are current and point to the right resource

### Step 10: Final Review

Before marking the demo complete, verify:

1. **Directory structure** matches the pattern in `references/demo-pattern.md`
2. **Recording script** follows all rules from `references/script-style-guide.md`
3. **Deploy/cleanup** are self-contained and idempotent
4. **README** has all required sections
5. **Resource naming** uses `shopfast-demo-` prefix
6. **No student-facing content** — no starter/, no student zips
7. **Cross-references** link to the correct paired exercise
8. **Inline style** — no Say:/Actions: blocks anywhere
9. **One thought per bullet** — no long paragraph lines in the script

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

If the module doesn't already have a `module-N-slug-scope.md` file, create one at the module root (e.g., `module-X-name/module-N-slug-scope.md`).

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
- Skip this step if `module-N-slug-scope.md` already exists

## Key Rules (Always in Context)

1. **Instructor-only**: Demos have NO student-facing content (no starter/, no student zips, no student README)
2. **Script style**: Inline actions, first person, HOW not WHY (see references/script-style-guide.md)
3. **Infrastructure-as-code**: SAM/CloudFormation for deploy where applicable
4. **Persistent lab environment**: Lab instances persist across the course — every demo needs deploy AND cleanup scripts
5. **Cleanup completeness**: Must handle both stack-managed resources AND any manually created resources
6. **Deploy generates data**: Deploy scripts should generate example traffic/data to populate metrics, logs, etc. before the demo
7. **Resource naming**: Use `shopfast-demo-` prefix, demo-specific stack names like `shopfast-demo-moduleX`
8. **Self-contained scripts**: Inline all utilities in deploy.sh — no `_shared/` references
9. **Only demo-N-slug-recording-script.md**: No outline scripts, no teleprompter scripts — just the one recording script
10. **Duration**: ~5 minutes per demo (shorter than exercises, focused demonstrations)
11. **Incremental code changes**: When demos involve modifying code, show changes piece by piece — not bulk paste
12. **Old format conversion**: If given a script with Say:/Actions: blocks, convert to inline style following the script-style-guide.md rules
13. **Module objectives**: Create `module-N-slug-objectives.md` at module root with 3-4 Bloom's taxonomy objectives if it doesn't already exist
14. **Module scope**: Create `module-N-slug-scope.md` at module root with lesson ID, duration, and summary if it doesn't already exist
