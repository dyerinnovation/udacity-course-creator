# Studio Quiz UI Mapping (Playwright/JS Evaluation Approach)

Reference for how quiz markdown fields map to Udacity Studio's quiz editor UI elements using Playwright `browser_evaluate` with JavaScript.

## Adding a Question (Atom Creation)

1. Exit editing mode: click page heading or area outside current atom
2. Click last "Add atom" button: `button[aria-label="add atom"]` (use last one on page)
3. Click Quiz button: `button[aria-label="Quiz"]`
4. Click question type menu item: `[role="menuitem"]` containing type text
5. Click "Create From Scratch": `button` containing text "Create From Scratch"
6. Add extra response/pair slots as needed
7. Fill all fields via JS using textarea name attributes

## Textarea Name Attributes (for Form Filling)

### Radio and Checkbox Questions

| Field | Name Attribute | Notes |
|---|---|---|
| Quiz question | _(no name attr)_ | Find via label text "Quiz question" -> parent -> textarea |
| Response N text | `answers.N.text` | N is 0-indexed |
| Response N feedback | `answers.N.incorrect_feedback` | Label changes to "Correct answer feedback" when selected |
| Response N correct (radio) | _(no name attr)_ | Find radio as sibling of `answers.N.text` textarea; click `.chakra-radio` wrapper. **QUIRK:** Marking correct clears the feedback field — re-fill feedback AFTER marking. |
| Response N correct (checkbox) | _(no name attr)_ | Find checkbox as sibling of `answers.N.text` textarea; click `.chakra-checkbox` wrapper if not already checked. |
| Success message (Checkbox only) | `correctFeedback` | |

### Matching Quiz Questions

| Field | Name Attribute | Notes |
|---|---|---|
| Quiz question | _(no name attr)_ | Find via label text "Quiz question" -> parent -> textarea |
| Prompt section title | `conceptsLabel` | Left column header |
| Answer section title | `answersLabel` | Right column header |
| Prompt N text | `concepts.N.text` | N is 0-indexed |
| Answer N text | `concepts.N.correct_answer.text` | N is 0-indexed |
| Pair N feedback | `concepts.N.default_concept_feedback` | N is 0-indexed |
| Decoy answer N | `decoyAnswers.N.text` | N is 0-indexed |
| Success message | `correctFeedback` | |
| Quiz question | `prompt` | Alternative to label-search approach |

## JS Fill Pattern

Use the native HTMLTextAreaElement value setter with input + change event dispatch to fill textarea fields:

```javascript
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
```

### Filling the Quiz Question (No Name Attribute)

The quiz question textarea does not have a name attribute. Find it via the "Quiz question" label:

```javascript
const fillQuestion = (text) => {
  const label = [...document.querySelectorAll('label')]
    .find(l => l.textContent.includes('Quiz question'));
  if (label) {
    const textarea = label.closest('div')?.querySelector('textarea');
    if (textarea) {
      const setter = Object.getOwnPropertyDescriptor(
        window.HTMLTextAreaElement.prototype, 'value'
      ).set;
      setter.call(textarea, text);
      textarea.dispatchEvent(new Event('input', { bubbles: true }));
      textarea.dispatchEvent(new Event('change', { bubbles: true }));
    }
  }
};
```

### Clicking Radio/Checkbox (Chakra UI Workaround)

Chakra UI renders custom overlays on top of native radio/checkbox inputs, blocking Playwright's native click. Use JS to click the Chakra wrapper instead:

```javascript
// Radio (select one correct answer)
const radioInput = document.querySelector('input[name="answers.N.is_correct"]');
radioInput?.closest('.chakra-radio')?.click();

// Checkbox (select multiple correct answers)
const checkboxInput = document.querySelector('input[name="answers.N.is_correct"]');
checkboxInput?.closest('.chakra-checkbox')?.click();
```

## Button Selectors

| Button | Selector | Notes |
|---|---|---|
| Add atom | `button[aria-label="add atom"]` | Use **last** one on page |
| Quiz | `button[aria-label="Quiz"]` | Opens question type menu |
| Type selection | `[role="menuitem"]` containing type text | e.g., "Radio (single correct answer)" |
| Create From Scratch | `button` containing "Create From Scratch" | In creation dialog |
| Add Response | `button` containing "Add Response" | For Radio/Checkbox |
| Add Matching Pair | `button` containing "Add Matching Pair" | For Match |
| Add Decoy Answer | `button` containing "Add Decoy Answer" | For Match |
| Delete atom | "Delete atom" button in atom toolbar | Hover over rendered atom to reveal |

## Markdown -> UI Field Mapping

### Radio

| Markdown Field | Textarea Name / Selector |
|---|---|
| `Question: "..."` | "Quiz question" label -> parent -> textarea |
| `Answer N: "..."` | `answers.{N-1}.text` |
| `Correct: True` on Answer N | Click `.chakra-radio` for `answers.{N-1}.is_correct` |
| `Feedback: "..."` on Answer N | `answers.{N-1}.incorrect_feedback` |

### Checkbox

| Markdown Field | Textarea Name / Selector |
|---|---|
| `Question: "..."` | "Quiz question" label -> parent -> textarea |
| `Answer N: "..."` | `answers.{N-1}.text` |
| `Correct: True` on Answer N | Click `.chakra-checkbox` for `answers.{N-1}.is_correct` |
| `Feedback: "..."` on Answer N | `answers.{N-1}.incorrect_feedback` |
| `Success Message: "..."` | `correctFeedback` |

### Match

| Markdown Field | Textarea Name / Selector |
|---|---|
| `Question: "..."` | "Quiz question" label -> parent -> textarea |
| `Prompt Section Title: "..."` | `conceptsLabel` |
| `Answer Section Title: "..."` | `answersLabel` |
| `Prompt N: "..."` | `concepts.{N-1}.text` |
| `Answer N: "..."` | `concepts.{N-1}.correct_answer.text` |
| `Feedback: "..."` on Prompt N | `concepts.{N-1}.default_concept_feedback` |
| `Decoy Answers: "...", "..."` | `decoyAnswers.0.text`, `decoyAnswers.1.text` |
| `Success Message: "..."` | `correctFeedback` |

## Atom Creation + Fill in One browser_evaluate Call

The entire sequence can be combined into a single `browser_evaluate` call using chained `setTimeout`s:

```
Click "add atom" button
  -> 300ms -> Click "Quiz" button
  -> 300ms -> Click type menu item
  -> 400ms -> Click "Create From Scratch"
  -> 800ms -> Click "Add Response" / "Add Matching Pair" / "Add Decoy Answer" (repeat as needed)
  -> 500ms -> Fill all textareas + click correct answer radio/checkbox
```

This dramatically reduces the number of tool calls from ~20+ per question down to 1-3.

## Atom Deletion

To delete an existing atom:
1. Exit editing mode (click outside the atom)
2. Hover over the rendered atom to reveal a toolbar
3. Click the "Delete atom" button in the toolbar

## Key Behaviors

- **Auto-save**: Studio auto-saves after each field edit. There is no explicit "Save" button.
- **setTimeout delays**: React needs time to re-render between UI actions. Use 300-800ms delays.
- **Native value setter required**: Direct `.value = ` assignment does NOT trigger React state updates. Must use the native HTMLTextAreaElement prototype setter with event dispatch.
- **Chakra UI overlays**: Playwright's native click cannot reach radio/checkbox inputs due to Chakra UI custom rendering. Always use the JS `.closest('.chakra-radio').click()` / `.closest('.chakra-checkbox').click()` pattern.
- **Response slots**: Radio and Checkbox forms start with 2 response slots. Match forms start with 2 pairs and 1 decoy. Add more before filling.
