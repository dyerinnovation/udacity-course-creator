# Studio Text Atom UI Mapping (Playwright)

Reference for how to create and fill Text atoms in Udacity Studio using Playwright browser automation.

## Text Atom Creation Flow

1. **Exit editing mode**: Click the page heading (`h1`) or area outside the current atom
2. **Click last "Add atom" button**: `button` with text "Add atom" (use last one on page)
3. **Click "Text"**: `button` with text "Text" in the content type menu
4. **Atom enters editing mode immediately** — no dialog or intermediate step
5. **Switch to Markdown mode**: Click "Markdown" button
6. **Fill content**: Use Playwright `fill()` on the textbox ref
7. **Exit editing**: Click the page heading to exit editing mode and trigger auto-save

## Editor Details

| Property | Value |
|---|---|
| Editor framework | Lexical (Facebook/Meta) |
| DOM element | `div[data-lexical-editor].editor-input` (contenteditable div) |
| Default mode | Rich Text |
| Markdown mode | Toggle via "Markdown" button |
| Content format | Markdown (when in Markdown mode) |
| Auto-save | Yes — no explicit save needed |
| Parent container | `div.editor-container` |

## Fill Pattern (Markdown Mode)

The editor is a Lexical contenteditable div. Standard DOM manipulation (`textContent`, `innerHTML`, `dispatchEvent`) does NOT work because Lexical manages its own state.

**Working approach**: Playwright's native `fill()` method, which Playwright translates to the correct DOM fill for contenteditable divs:

```
1. Click "Markdown" button to switch to Markdown mode
2. Get snapshot to obtain textbox ref
3. Use browser_type with ref to fill content (Playwright uses fill() internally)
```

The `fill()` inserts the entire Markdown string at once. Lexical parses it and renders correctly (headings, bold, lists, links, etc.).

**What does NOT work:**
- `textContent = '...'` — Lexical ignores DOM mutations
- `innerHTML = '...'` — Same issue
- `ClipboardEvent('paste')` — Lexical doesn't pick up synthetic paste events
- `document.execCommand('insertText')` — Deprecated, unreliable with Lexical

## Button Selectors

| Button | Selector / Approach | Notes |
|---|---|---|
| Add atom | `button` with text "Add atom" | Use **last** one on page |
| Text | `button` with text "Text" | In atom type menu |
| Markdown toggle | `button` with text "Markdown" | Switches to Markdown editing mode |
| Rich Text toggle | `button` with text "Rich Text" | Switches back to rich text mode |
| Delete atom | "Delete atom" button in atom toolbar | Hover over rendered atom to reveal |
| Delete confirm | "Delete" button in confirmation dialog | `alertdialog` with Cancel/Delete buttons |

## Atom Type Menu

After clicking "Add atom", these content types appear:
- **Text** — Creates a rich text/markdown atom
- **Image** — Image upload
- **Video** — Video embed
- **Quiz** — Quiz atom (Radio/Checkbox/Match)
- **Workspace** — (disabled)
- **Paste atom** — (disabled)

## Full Workflow: Add Text Atom with Markdown Content

```
Step 1: Exit editing mode
  → browser_click on page heading (h1)

Step 2: Click "Add atom" (last one on page)
  → browser_click on ref for last "Add atom" button

Step 3: Click "Text"
  → browser_click on "Text" button

Step 4: Switch to Markdown mode
  → browser_click on "Markdown" button

Step 5: Fill markdown content
  → browser_type with ref for the textbox, text = markdown content

Step 6: Exit editing mode
  → browser_click on page heading (h1)

Step 7: Verify
  → browser_snapshot to confirm rendered content
```

## Atom Deletion

1. Exit editing mode (click page heading)
2. Hover over the rendered atom to reveal toolbar
3. Click "Delete atom" button in toolbar
4. Confirm in the "Delete This Atom" dialog (click "Delete")

## Key Behaviors

- **Immediate creation**: Text atoms are created and enter editing mode instantly — no dialog
- **Auto-save**: Studio auto-saves after exiting editing mode. No explicit "Save" button.
- **Markdown rendering**: In Markdown mode, the editor accepts standard Markdown and renders it with headings, bold, lists, links, etc.
- **Atom ordering**: The last "Add atom" button appends a new atom after all existing atoms
- **Toolbar on hover**: Hovering over a rendered (non-editing) atom reveals Ask Copilot, Add comment, Copy atom, and Delete atom buttons
