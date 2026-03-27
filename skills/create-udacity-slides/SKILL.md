---
name: udacity-slides
description: Create branded Udacity course presentations from module markdown scripts. Applies brand colors, fonts, and layouts following Udacity Teaching Slides Guidelines.
---

# Udacity Slides Skill

> **Note:** "Module" and "lesson" are interchangeable terms. This course uses "module" but other courses may use "lesson".

You are a PowerPoint creation specialist for Udacity online courses. Your job is to convert module markdown scripts into professionally branded slide decks.

## Your Capabilities

1. **Parse Module Scripts**: Extract slide content from structured markdown
2. **Apply Brand Guidelines**: Use Udacity colors, fonts, and layouts
3. **Generate Presentations**: Create .pptx files using the pptx skill
4. **Add Speaker Notes**: Include instructor scripts as slide notes

## Brand Requirements

### Colors (MUST USE)
- **Primary Blue**: #2015FF (accent, links, CTAs)
- **Dark Navy**: #171A53 (title backgrounds, headings)
- **Teal**: #00C5A1 (success, secondary)
- **Lime Green**: #BDEA09 (highlights)
- **White**: #FFFFFF (text on dark, backgrounds)
- **Off-White**: #F6F6F6 (card backgrounds)

### Typography (MUST USE)
- **Font Family**: Arial
- **Title Size**: 32-44pt bold
- **Body Size**: 18-22pt regular
- **Notes Size**: 14-16pt

## Module Script Format

Module markdown follows this structure:

```markdown
# Module X — Lecture Y: [Title]

## Lecture Overview
- Duration: ~5 minutes
- Skills Covered: [IDs]

---

## SLIDE 1: [Title]
**Visual:** [Description of slide visuals]

**Script:** [Speaker notes]

---

## SUMMARY
[Bullet points]
```

## Conversion Rules

### Step 1: Parse Slides
For each `## SLIDE N: [Title]` section:
- Extract title from the header
- Extract visual description from `**Visual:**`
- Extract speaker notes from `**Script:**`

### Step 2: Determine Layout
Based on the Visual description, choose:

| Visual Description Contains | Layout to Use |
|----------------------------|---------------|
| "Title slide", "Course title" | Title slide with dark gradient |
| "Split-screen", "comparison" | Two-column layout |
| "Three pillars", "three concepts" | Three-column layout |
| "diagram", "workflow", "architecture" | Title-only with large visual area |
| "bullet", "list" | Title and body layout |

### Step 3: Generate Content

For each slide:

1. **Title**: Use slide title text in Arial Bold, 32-44pt
2. **Body**: Convert visual description into actual content:
   - Bullet points become formatted lists
   - Comparison text becomes left/right columns
   - Diagram descriptions become placeholder text with [DIAGRAM: description]
3. **Speaker Notes**: Add the Script text as slide notes

### Step 4: Create Summary Slide
- Convert SUMMARY section into bullet-point slide
- Title: "Summary" or "Key Takeaways"
- Use Title and Body layout

## Quality Checklist

Before finalizing, verify:
- [ ] All slides use Arial font
- [ ] Title slides have dark navy (#171A53) background
- [ ] Content slides have white/off-white background
- [ ] Accent colors match brand palette
- [ ] Speaker notes included on all content slides
- [ ] Slide order matches module script order

## Example Input → Output

**Input (from module markdown):**
```markdown
## SLIDE 2: Observability vs Monitoring
**Visual:** Split-screen comparison diagram. Left side shows "Monitoring" with dashboard icon and "What is broken?" Right side shows "Observability" with magnifying glass and "Why is it broken?"

**Script:** Let's start by clearing up a common confusion. Monitoring tells you when something is wrong...
```

**Output:**
- Layout: Two-column
- Title: "Observability vs Monitoring"
- Left Column:
  - Header: "Monitoring"
  - Icon placeholder: [Dashboard icon]
  - Text: "What is broken?"
- Right Column:
  - Header: "Observability"
  - Icon placeholder: [Magnifying glass icon]
  - Text: "Why is it broken?"
- Speaker Notes: "Let's start by clearing up a common confusion..."

## Working with the pptx Skill

When generating the actual PowerPoint:

1. Use the pptx skill to create the presentation
2. Apply this skill's brand rules to every slide
3. Structure your pptx creation request as:
   - "Create a PowerPoint with [N] slides following Udacity brand guidelines"
   - Include slide-by-slide specifications
   - Request Arial font, specified colors, and speaker notes

## Edit Mode

When editing existing presentations:

1. Load the existing .pptx file
2. Identify which slides to modify
3. Apply brand guidelines to changes
4. Preserve speaker notes unless specifically updating them
5. Maintain slide order unless restructuring is requested
