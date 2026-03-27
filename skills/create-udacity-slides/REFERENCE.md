# Udacity Brand Specifications

*Extracted from Udacity_Teaching_Slides_Guidelines.pptx*

## Color Palette

### Primary Colors
| Name | Hex | Usage |
|------|-----|-------|
| Udacity Blue | `#2015FF` | Primary accent, hyperlinks, CTAs |
| Dark Navy | `#171A53` | Headings, dark backgrounds |
| Near Black | `#0B0B0B` | Body text on light backgrounds |

### Secondary Colors
| Name | Hex | Usage |
|------|-----|-------|
| Teal | `#00C5A1` | Success states, secondary accent |
| Lime Green | `#BDEA09` | Highlights, attention |
| Light Blue | `#6597FF` | Charts, diagrams |
| Purple | `#B181FF` | Charts, diagrams |

### Neutrals
| Name | Hex | Usage |
|------|-----|-------|
| White | `#FFFFFF` | Backgrounds, text on dark |
| Off White | `#F6F6F6` | Card backgrounds |
| Light Gray | `#DBE2E8` | Borders, dividers |

## Typography

| Role | Font | Notes |
|------|------|-------|
| Headings | Arial | Bold weight for slide titles |
| Body | Arial | Regular weight for content |

### Recommended Sizes
- Slide Title: 32-44pt
- Section Headers: 24-28pt
- Body Text: 18-22pt
- Captions/Notes: 14-16pt

## Slide Layout Types

### 1. TITLE Slide (TITLE_1)
- Centered main title
- Optional subtitle below
- Use for: Lecture opener, section dividers

### 2. TITLE_AND_BODY (TITLE_AND_BODY_1_1)
- Title at top
- Body content area below
- Use for: Bullet point content, explanations

### 3. TITLE_ONLY (TITLE_ONLY_1_1_1)
- Title at top only
- Large canvas for visuals
- Use for: Diagrams, full-bleed images

### 4. TWO_COLUMN (TITLE_AND_BODY_1_1_1_3)
- Title at top
- Left body + Right body areas
- Use for: Comparisons, before/after

### 5. THREE_COLUMN (CUSTOM_11_1)
- Title at top
- Three equal body areas
- Use for: Three pillars, multi-concept slides

### 6. HALF_CARD
- Content on one side, visual on other
- Use for: Instructor content with supporting image

## Slide Type Mapping from Module Scripts

| Module Script Element | Recommended Layout |
|-----------------------|-------------------|
| Title Slide with icons | TITLE_1 with visual background |
| Split-screen comparison | TWO_COLUMN |
| Three pillars/concepts | THREE_COLUMN |
| Workflow/circular diagram | TITLE_ONLY with diagram |
| Architecture diagram | TITLE_ONLY with diagram |
| Bullet point content | TITLE_AND_BODY |
| Summary slide | TITLE_AND_BODY with bullets |

## Visual Style Guidelines

### Icons and Graphics
- Use AWS service icons where appropriate
- Flat design style
- Consistent icon sizing
- Color icons using brand palette

### Diagrams
- Clean lines with brand colors
- Arrow connections in Udacity Blue (#2015FF)
- Labels in Arial font
- White/Off-white backgrounds for clarity

### Backgrounds
- Dark blue gradient for title slides
- White/Off-white for content slides
- Avoid busy patterns

## Module Content Structure

Each lecture follows this pattern:

```
# Module X — Lecture Y: [Title]

## Lecture Overview
- Duration: ~5 minutes
- Word Count Target: 500-700 words
- Skills Covered: [Skill IDs]

---

## SLIDE 1: [Slide Title]
**Visual:** [Description of what should appear on slide]

**Script:** [Speaker notes - what instructor says]

---

[Additional slides follow same pattern]

---

## SUMMARY
[Bullet point recap]

---

## Key Concepts for Quiz
[List of concepts]
```

### Parsing Rules
1. Each `## SLIDE N:` section becomes one slide
2. `**Visual:**` describes the slide content and layout
3. `**Script:**` becomes speaker notes
4. `## SUMMARY` becomes a bullet-point recap slide
5. Quiz content is separate from slides
