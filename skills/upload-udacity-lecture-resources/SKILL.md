---
name: upload-udacity-lecture-resources
description: >
  Upload Exam Tips and Additional Resources to Udacity Studio lecture pages as Text atoms
  via Playwright browser automation. Reads studio-resources.md files and creates two
  Markdown-mode Text atoms per lecture page.
---

# Upload Udacity Lecture Resources via Playwright Browser Automation

## Overview

Automates the entry of Exam Tips and Additional Resources into Udacity Studio as Text atoms on lecture pages. Reads `studio-resources.md` files from each lecture folder in the solution repo and creates two Text atoms per lecture page using Playwright browser tools.

## Prerequisites

- Playwright MCP server is running
- Logged into Udacity Studio in the Playwright browser
- `studio-resources.md` files exist in the lecture folders (created by `build-udacity-course-lesson-module` skill)

## Workflow

### Step 1: Load Resource Data

1. Read the `studio-resources.md` file from the target lecture folder
2. Split content into two sections:
   - **Exam Tips section**: Everything from `## Exam Tips` up to (but not including) `## Additional Resources`
   - **Additional Resources section**: Everything from `## Additional Resources` to end of file
3. Verify both sections exist and contain content

### Step 2: Navigate to Lecture Page

1. Look up the page URL from **references/lecture-page-urls.md**
2. Use `browser_navigate` to go to the lecture page in Studio
3. Use `browser_snapshot` to confirm the page loaded and identify existing atoms

### Step 3: Add Exam Tips Text Atom

1. **Exit editing mode**: Click the page heading (`h1`)
2. **Click last "Add atom"**: Click the last `button` with text "Add atom" on the page
3. **Click "Text"**: Click the "Text" button in the content type menu
4. **Switch to Markdown**: Click the "Markdown" button
5. **Fill content**: Use `browser_type` with the textbox ref, passing the Exam Tips section markdown
6. **Exit editing**: Click the page heading to exit and trigger auto-save
7. **Verify**: `browser_snapshot` to confirm the atom rendered correctly

### Step 4: Add Additional Resources Text Atom

1. **Click last "Add atom"**: Click the last `button` with text "Add atom" (now after the Exam Tips atom)
2. **Click "Text"**: Click the "Text" button
3. **Switch to Markdown**: Click the "Markdown" button
4. **Fill content**: Use `browser_type` with the textbox ref, passing the Additional Resources section markdown
5. **Exit editing**: Click the page heading
6. **Verify**: `browser_snapshot` to confirm both atoms visible

### Step 5: Final Verification

1. Use `browser_snapshot` to verify both Text atoms are visible on the page
2. Confirm atom ordering: Exam Tips appears before Additional Resources
3. Move to next lecture page

## Content Splitting

The `studio-resources.md` file contains both sections. Split them as follows:

```
# Lecture Resources: [Title]    ← Skip this line (not included in either atom)

---                             ← Skip

## Exam Tips                    ← START of Exam Tips atom content
...                             ← Include everything through the next ---

---                             ← Skip

## Additional Resources         ← START of Additional Resources atom content
...                             ← Include everything to end of file
```

Each atom gets its section heading (`## Exam Tips` or `## Additional Resources`) as the first line.

## Atom Order on Each Lecture Page

1. (Video atom — added separately by user)
2. **Exam Tips** (Text atom — added first)
3. **Additional Resources** (Text atom — added second)

## Batch Processing Order

Process module-by-module, lectures in order within each module:

1. Module 1 (3 lectures)
2. Module 3 (3 lectures)
3. Module 5 (3 lectures)
4. Module 7 (3 lectures)
5. Module 9 (3 lectures)
6. Module 11 (3 lectures)
7. Module 13 (3 lectures)
8. Module 15 (3 lectures)
9. Module 17 (3 lectures)
10. Module 19 (2 lectures) — case study
11. Module 20 (2 lectures) — case study
12. Module 21 (2 lectures) — case study

Total: 33 lectures × 2 atoms = 66 Text atoms

## Key Rules

- **Markdown mode required**: Always switch to Markdown mode before filling content
- **Playwright fill()**: Use `browser_type` (which uses Playwright's `fill()`) to insert content into the Lexical editor — direct DOM manipulation does NOT work
- **Exit editing between atoms**: Always exit editing mode before adding the next atom
- **Auto-save**: Studio auto-saves after exiting editing mode; no explicit save needed
- **Verify with snapshots**: Use `browser_snapshot` after each atom to confirm correct rendering
- **Atom ordering matters**: Exam Tips must be added BEFORE Additional Resources

## Tool Reference

| Tool | Usage |
|---|---|
| `browser_navigate` | Navigate to the lecture page URL |
| `browser_snapshot` | Get current page state for verification |
| `browser_click` | Click buttons (Add atom, Text, Markdown, heading) |
| `browser_type` | Fill markdown content into the Lexical editor |
| `browser_hover` | Hover over atom to reveal toolbar (for deletion) |

## Troubleshooting

- **Editor not entering Markdown mode**: Take a snapshot, look for the "Markdown" button ref, click it
- **Content not filling**: Ensure the textbox ref is from a fresh snapshot (refs change between actions)
- **Atom not rendering correctly**: Exit editing mode, take a snapshot, verify the rendered HTML structure
- **Wrong atom order**: Delete atoms and re-add in correct order (Exam Tips first)
