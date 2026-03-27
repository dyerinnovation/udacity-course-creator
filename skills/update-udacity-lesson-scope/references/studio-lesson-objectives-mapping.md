# Studio Lesson Scope — UI Mapping

## Navigation

| Element | Approach |
|---|---|
| Lesson scope URL | `https://studio.udacity.com/courses/22629701/lessons/{lesson_id}` |
| Page loads with | `?tab=overview` (default) |

## Objective Fields

| Element | Selector / Approach | Notes |
|---|---|---|
| Objective textboxes | Textboxes with placeholder "At the end of this lesson" | Count dynamically from snapshot |
| Add Learning Objective | `button "Add Learning Objective"` | Creates one new textbox slot per click |
| Remove objective | `button "Remove"` next to each textbox | Deletes that slot |

## Duration Field

| Element | Selector / Approach | Notes |
|---|---|---|
| Duration input | `input[name="duration"]` | Role: spinbutton; accepts integer minutes |

## Summary Field

| Element | Selector / Approach | Notes |
|---|---|---|
| Summary textarea | `textarea[name="summary"]` | Max 200 chars; placeholder: "Add a summary of lesson concepts here." |

## Save / Cancel

| Element | Selector / Approach | Notes |
|---|---|---|
| Save button | `button "Save"` | Disabled until changes made; click to persist |
| Cancel button | `button "Cancel"` | Reverts unsaved changes |

## Interaction Pattern

1. Navigate to lesson scope page
2. Take snapshot → count existing objective textboxes
3. Add/remove slots as needed to match objective count
4. Fill each textbox using `browser_type` (standard `<input>`, not Lexical)
5. Fill duration using `browser_type` (numeric `<input>`, spinbutton role)
6. Fill summary using `browser_type` (`<textarea>`, max 200 chars)
7. Click "Save"
8. Verify: snapshot → Save button should be disabled

## Notes

- Studio starts each NEW lesson with 3 empty objective textbox slots
- Existing lessons may have 0-N filled slots depending on prior editing
- "Add Learning Objective" adds one slot per click
- Must click "Save" explicitly (unlike Text atoms which auto-save)
- After Save, the button becomes disabled again — use this as verification
- Duration field accepts only integers (minutes)
- Summary has a 200-character maximum
