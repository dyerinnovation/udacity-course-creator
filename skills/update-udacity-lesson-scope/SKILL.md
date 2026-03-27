---
name: update-udacity-lesson-scope
description: >
  Update lesson scope fields in Udacity Studio via Playwright browser automation.
  Fills learning objectives, duration, and summary on the lesson scope page for any lesson in the course.
---

# Update Udacity Lesson Scope via Playwright Browser Automation

## Overview

Automates the entry of lesson scope fields into Udacity Studio lesson scope pages. Reads objectives from overview files (odd modules) or module-N-slug-objectives.md files (even modules) and fills the objective textboxes, duration input, and summary textarea using Playwright browser tools.

## Prerequisites

- Playwright MCP server is running
- Logged into Udacity Studio in the Playwright browser
- Objective data available (see references/lesson-objectives-data.md)

## Workflow

### Step 1: Load Lesson Data

1. Read objectives from the source file:
   - **Odd modules (1-17):** From `module-X-*/lectures/lecture-1-*/lecture-1-*-overview.md` → "Learning Objectives" section
   - **Even modules (2-18):** From `module-X-*/module-N-slug-objectives.md`
   - **Case study modules (19-21):** From `module-X-*/lectures/lecture-1-*/lecture-1-*-overview.md`
2. Parse the bulleted list of objectives (typically 3-4 items)
3. Or reference the compiled data in **references/lesson-objectives-data.md**
4. Determine the lesson duration (in minutes) and summary (max 200 chars) from module content
5. Read `module-N-scope.md` from the module folder for pre-filled duration and summary (if it exists)

### Step 2: Navigate to Lesson Scope

1. Look up the lesson ID from **references/lesson-objectives-data.md**
2. Use `browser_navigate` to go to `https://studio.udacity.com/courses/22629701/lessons/{lesson_id}`
3. Use `browser_snapshot` to confirm the page loaded

### Step 3: Count Existing Objective Slots

1. From the snapshot, count textboxes with placeholder text containing "At the end of this lesson" or similar
2. Note: Studio starts NEW lessons with 3 empty objective textbox slots
3. Existing lessons may have 0-N filled slots from prior editing

### Step 4: Adjust Slot Count

**If objectives > existing slots:**
- Click "Add Learning Objective" button once for each additional slot needed
- Take a `browser_snapshot` after each click to get updated refs

**If existing slots > objectives:**
- Optionally click "Remove" buttons for empty extras (not strictly required)

### Step 5: Fill All Objectives

For each objective:
1. Get the textbox ref from the most recent snapshot
2. Use `browser_type` to fill the objective text into the textbox
3. These are standard `<input>` textboxes — Playwright's fill() works directly

**Important:** Always use refs from a fresh `browser_snapshot` — refs change between actions.

### Step 6: Fill Duration

1. Locate the duration input field (`input[name="duration"]`, role: spinbutton)
2. Use `browser_fill_form` or `browser_type` to enter the integer number of minutes
3. This is a numeric input — enter only the integer value (e.g., `45`)

### Step 7: Fill Summary

1. Locate the summary textarea (`textarea[name="summary"]`)
2. Use `browser_type` to fill the summary text (max 200 characters)
3. Placeholder text is "Add a summary of lesson concepts here."
4. Keep the summary concise — it appears in the course navigation

### Step 8: Save

1. Click the "Save" button (it becomes enabled after changes are made)
2. Wait briefly for the save to complete

### Step 9: Verify

1. Use `browser_snapshot` to confirm all fields are saved
2. The "Save" button should be disabled again (indicating changes were persisted)
3. Move to the next lesson

### Step 10: Write Module Scope File

If `module-N-scope.md` doesn't exist in the module folder, create it to persist the lesson scope metadata entered in Studio.

**File location:** `module-N-slug/module-N-scope.md`

**File format:**
```
# Module N: [Module Title] — Lesson Scope

## Studio Lesson Metadata

- **Lesson ID**: [lesson_id]
- **Duration**: [N] minutes
- **Summary**: [summary text, ≤200 chars]

## Learning Objectives Source

- **Odd modules (1-17)**: `lectures/lecture-1-*/lecture-1-*-overview.md` → Learning Objectives section
- **Even modules (2-18)**: `module-N-slug-objectives.md` (in this folder)
- **Case study modules (19-21)**: `lectures/lecture-1-*/lecture-1-*-overview.md` → Learning Objectives section
```

Key rules:
- Use the appropriate "Learning Objectives Source" line based on odd/even/case-study
- Duration should match what was entered in Studio
- Summary should match what was entered in Studio (≤200 chars)
- Skip if the file already exists with correct content

## Batch Processing Order

Process lessons in module order: 1, 2, 3, 4, ..., 21

Total: 21 lessons (9 odd + 9 even + 3 case study)

## Key Rules

- **Standard textboxes**: Objective fields are regular `<input>` textboxes, NOT Lexical editors
- **Dynamic slot count**: Always snapshot first and count existing slots — don't assume 3
- **Duration is numeric**: The duration field accepts only integer values (minutes)
- **Summary max length**: Summary must be 200 characters or fewer
- **Explicit save required**: Unlike Text atoms, lesson scope fields require clicking "Save"
- **Save button state**: Disabled = no changes / already saved; Enabled = unsaved changes
- **Fresh refs**: Always take a new snapshot before interacting with fields
- **Idempotent**: If a field already has the correct content, skip it

## Tool Reference

| Tool | Usage |
|---|---|
| `browser_navigate` | Navigate to the lesson scope URL |
| `browser_snapshot` | Get current page state, count slots, get field refs |
| `browser_click` | Click "Add Learning Objective", "Remove", "Save", "Cancel" |
| `browser_type` | Fill objective text, duration, or summary into fields |

## Troubleshooting

- **Save button not becoming enabled**: Ensure you actually typed content (not just clicked the field)
- **Wrong slot count**: Take a fresh snapshot — the page may have loaded with different state
- **Ref not found**: Refs change between actions; always use refs from the most recent snapshot
- **Summary too long**: Truncate to 200 characters max — Studio may silently truncate or reject longer values
