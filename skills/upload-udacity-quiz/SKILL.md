---
name: upload-udacity-quiz
description: >
  Upload quiz content to Udacity Studio via Playwright browser automation. Parses quiz
  markdown files and enters questions into the Studio quiz editor using browser_evaluate
  with JavaScript for fast batch form filling.
---

# Upload Udacity Quiz via Playwright Browser Automation

## Overview

Automates the entry of quiz questions into Udacity Studio using Playwright browser tools. Reads quiz markdown files from the solution repo and enters each question through the Studio quiz editor UI using `browser_evaluate` with JavaScript for batch form filling. This approach is dramatically faster than individual UI interactions.

## Prerequisites

- Playwright MCP server is running
- Logged into Udacity Studio in the Playwright browser
- Quiz markdown file follows the standard format (10 questions, 4-3-3 Radio/Checkbox/Match)

## Workflow

### Step 1: Load Quiz Data
1. Read the quiz markdown file from the solution repo
2. Parse into structured question data (or use `scripts/quiz_to_json.py`)
3. Verify 10 questions with correct type distribution

### Step 2: Navigate to Quiz Page
1. Use `browser_navigate` to go to the correct module's quiz page in Studio
2. Use `browser_snapshot` to confirm the quiz editor is visible
3. Identify the current state (how many atoms already exist, editing mode, etc.)

### Step 3: Enter Each Question (repeat for all 10)

For each question, the entire atom creation + form fill can be done in a **single `browser_evaluate` call** using chained `setTimeout`s:

```
Click add atom -> 300ms -> Click Quiz -> 300ms -> Click type -> 400ms -> Click Create From Scratch -> 800ms -> Add response/pair slots -> 500ms -> Fill all fields via JS
```

#### 3a: Exit Editing Mode
Before adding a new atom, exit any current editing mode by clicking the page heading or an area outside the current atom.

Use `browser_click` with a snapshot ref on the page heading, or use `browser_evaluate`:
```javascript
document.querySelector('h1, h2, [data-testid="lesson-title"]')?.click();
```

#### 3b: Create Atom and Fill Form (Single browser_evaluate Call)

The full sequence in one JS evaluation:

```javascript
// Step 1: Click the last "Add atom" button
const addBtns = [...document.querySelectorAll('button[aria-label="add atom"]')];
addBtns[addBtns.length - 1]?.click();

setTimeout(() => {
  // Step 2: Click Quiz button
  document.querySelector('button[aria-label="Quiz"]')?.click();

  setTimeout(() => {
    // Step 3: Click the menu item for the question type
    const menuItems = [...document.querySelectorAll('[role="menuitem"]')];
    const typeItem = menuItems.find(el => el.textContent.includes('TYPE_TEXT'));
    typeItem?.click();

    setTimeout(() => {
      // Step 4: Click "Create From Scratch"
      const buttons = [...document.querySelectorAll('button')];
      const createBtn = buttons.find(b => b.textContent.includes('Create From Scratch'));
      createBtn?.click();

      setTimeout(() => {
        // Step 5: Add extra response/pair slots (click N times)
        // ... add slots logic here ...

        setTimeout(() => {
          // Step 6: Fill all fields using the JS fill pattern
          const fill = (name, value) => {
            const el = document.querySelector(`textarea[name="${name}"]`);
            if (el) {
              const setter = Object.getOwnPropertyDescriptor(
                window.HTMLTextAreaElement.prototype, 'value'
              ).set;
              setter.call(el, value);
              el.dispatchEvent(new Event('input', { bubbles: true }));
              el.dispatchEvent(new Event('change', { bubbles: true }));
            }
          };

          // Fill question text (no name attr - find via label)
          const qLabel = [...document.querySelectorAll('label')]
            .find(l => l.textContent.includes('Quiz question'));
          if (qLabel) {
            const qTextarea = qLabel.closest('div')?.querySelector('textarea');
            if (qTextarea) {
              const setter = Object.getOwnPropertyDescriptor(
                window.HTMLTextAreaElement.prototype, 'value'
              ).set;
              setter.call(qTextarea, 'QUESTION_TEXT');
              qTextarea.dispatchEvent(new Event('input', { bubbles: true }));
              qTextarea.dispatchEvent(new Event('change', { bubbles: true }));
            }
          }

          // Fill answers, feedback, etc. using fill() with name attributes
          fill('answers.0.text', 'ANSWER_0');
          fill('answers.0.incorrect_feedback', 'FEEDBACK_0');
          // ... repeat for all answers ...

          // Click correct answer radio/checkbox via JS
          // Radio: document.querySelector('input[name="answers.N.is_correct"]')
          //   .closest('.chakra-radio').click();
          // Checkbox: document.querySelector('input[name="answers.N.is_correct"]')
          //   .closest('.chakra-checkbox').click();

        }, 500); // Wait for slots to render
      }, 800); // Wait for Create From Scratch dialog
    }, 400); // Wait for type menu
  }, 300); // Wait for Quiz button menu
}, 300); // Wait for add atom
```

#### 3c: Verify Entry
After each question, use `browser_snapshot` to verify the atom was created and fields are populated correctly.

### Step 4: Final Verification
1. Use `browser_snapshot` to verify all 10 question atoms are visible
2. Click "Classroom Preview" to verify the student view
3. Report any discrepancies

## Question Type Entry Details

### Radio Questions
1. Exit editing mode (click heading)
2. Click last "Add atom" button (`aria-label="add atom"`)
3. Click Quiz button (`aria-label="Quiz"`)
4. Click "Radio (single correct answer)" menu item
5. Click "Create From Scratch"
6. Click "+ Add Response" **twice** (form starts with 2 slots, need 4 total)
7. Fill all fields via JS:
   - Question text: find via "Quiz question" label -> parent -> textarea
   - Answer text: `answers.N.text` (N = 0-3)
   - Answer feedback: `answers.N.incorrect_feedback` (N = 0-3)
   - Correct answer: click `.chakra-radio` wrapper for the correct answer's `answers.N.is_correct` input

### Checkbox Questions
1. Exit editing mode (click heading)
2. Click last "Add atom" button
3. Click Quiz button
4. Click "Checkbox (multiple correct answers)" menu item
5. Click "Create From Scratch"
6. Click "+ Add Response" **3 times** (form starts with 2 slots, need 5 total)
7. Fill all fields via JS:
   - Question text: find via "Quiz question" label -> parent -> textarea
   - Answer text: `answers.N.text` (N = 0-4)
   - Answer feedback: `answers.N.incorrect_feedback` (N = 0-4)
   - Correct answers: click `.chakra-checkbox` wrapper for each correct answer's `answers.N.is_correct` input
   - Success message: `correct_feedback`

### Match Questions
1. Exit editing mode (click heading)
2. Click last "Add atom" button
3. Click Quiz button
4. Click "Matching Quiz" menu item
5. Click "Create From Scratch"
6. Click "+ Add Matching Pair" **twice** (form starts with 2 pairs, need 4 total)
7. Click "+ Add Decoy Answer" **once** (form starts with 1 decoy, need 2 total)
8. Fill all fields via JS:
   - Question text: find via "Quiz question" label -> parent -> textarea
   - Prompt section title: `prompt_section_title`
   - Answer section title: `answer_section_title`
   - Prompt text: `concepts.N.concept` (N = 0-3)
   - Answer text: `concepts.N.answer` (N = 0-3)
   - Pair feedback: `concepts.N.default_concept_feedback` (N = 0-3)
   - Decoy answers: `decoyAnswers.N.text` (N = 0-1)
   - Success message: `correct_feedback`

## Key Rules

- **Use `browser_evaluate` for batch operations**: Fill all fields in a single JS call rather than individual tool calls
- **Chakra UI overlays**: Checkboxes and radios MUST be clicked via JS (`.closest('.chakra-checkbox').click()` or `.closest('.chakra-radio').click()`) because Chakra UI overlays block Playwright's native click
- **Native value setter**: Text fields require the native HTMLTextAreaElement value setter pattern with input + change event dispatch
- **setTimeout chains**: Use 300-800ms delays between UI actions to allow React to re-render
- **Exit editing mode**: Always exit editing mode before adding a new atom
- **Verify with snapshots**: Use `browser_snapshot` after each question to confirm correct entry
- **Auto-save**: Studio auto-saves after field changes; no explicit save needed
- **Atom deletion**: Hover over a rendered (non-editing) atom to reveal a toolbar with a "Delete atom" button

## Tool Reference

| Tool | Usage |
|---|---|
| `browser_navigate` | Navigate to the quiz page URL |
| `browser_evaluate` | Execute JS to create atoms and fill forms in batch |
| `browser_click` | Click snapshot refs for initial navigation only |
| `browser_snapshot` | Get current page state for verification |
| `browser_press_key` | Keyboard shortcuts if needed |
