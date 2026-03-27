# Udacity Slides - Examples

Real examples from Module 1: Introduction to Observability

## Example 1: Title Slide

### Input (Module Markdown)
```markdown
## SLIDE 1: Title Slide
**Visual:** Course title "What is Observability?" centered on screen with AWS observability service icons (CloudWatch, X-Ray, CloudTrail) arranged in a semi-circle below. Dark blue gradient background.

**Script:**
Welcome to Troubleshooting and Optimization in AWS. My name is Jonathan Dyer, and I'm excited to guide you through this course...
```

### Output Specification
```json
{
  "slide_number": 1,
  "layout": "TITLE",
  "background": "gradient_dark_navy",
  "content": {
    "title": "What is Observability?",
    "subtitle": null,
    "visuals": [
      {"type": "icon", "name": "CloudWatch", "position": "bottom-left"},
      {"type": "icon", "name": "X-Ray", "position": "bottom-center"},
      {"type": "icon", "name": "CloudTrail", "position": "bottom-right"}
    ]
  },
  "speaker_notes": "Welcome to Troubleshooting and Optimization in AWS..."
}
```

### PowerPoint Result
- Dark navy (#171A53) gradient background
- Title "What is Observability?" in white Arial Bold 44pt, centered
- Three AWS service icons in semi-circle below title
- Full speaker script in notes pane

---

## Example 2: Two-Column Comparison

### Input (Module Markdown)
```markdown
## SLIDE 2: Observability vs Monitoring
**Visual:** Split-screen comparison diagram. Left side shows "Monitoring" with a simple dashboard icon and the text "What is broken?" Right side shows "Observability" with a magnifying glass over interconnected nodes and the text "Why is it broken?" Arrow connecting both sides showing evolution.

**Script:**
Let's start by clearing up a common confusion. Monitoring and observability are related, but they're not the same thing.

Monitoring tells you when something is wrong. It answers the question: "Is my system healthy?"

Observability goes deeper. It answers the question: "Why is my system behaving this way?"
```

### Output Specification
```json
{
  "slide_number": 2,
  "layout": "TWO_COLUMN",
  "background": "white",
  "content": {
    "title": "Observability vs Monitoring",
    "left_column": {
      "header": "Monitoring",
      "visual": {"type": "icon", "name": "dashboard"},
      "text": "What is broken?"
    },
    "right_column": {
      "header": "Observability",
      "visual": {"type": "icon", "name": "magnifying_glass_nodes"},
      "text": "Why is it broken?"
    },
    "connector": {"type": "arrow", "label": "evolution"}
  },
  "speaker_notes": "Let's start by clearing up a common confusion..."
}
```

### PowerPoint Result
- White background
- Title at top in Dark Navy (#171A53) Arial Bold 36pt
- Left column: "Monitoring" header, dashboard icon, question text
- Right column: "Observability" header, magnifying glass icon, question text
- Arrow connecting columns with "evolution" label
- Accent elements in Udacity Blue (#2015FF)

---

## Example 3: Three Pillars/Columns

### Input (Module Markdown)
```markdown
## SLIDE 3: The Three Pillars of Observability
**Visual:** Three vertical pillars illustration labeled "Logs," "Metrics," and "Traces." Each pillar has an icon: scroll/document for logs, line chart for metrics, and connected dots/timeline for traces. Below each pillar, 2-3 bullet points describing what each provides.

**Script:**
Observability stands on three pillars: logs, metrics, and traces. Each one gives you a different lens into your system's behavior.

Logs are detailed records of discrete events. Metrics are numerical measurements over time. Traces follow a single request as it travels through your distributed system.
```

### Output Specification
```json
{
  "slide_number": 3,
  "layout": "THREE_COLUMN",
  "background": "white",
  "content": {
    "title": "The Three Pillars of Observability",
    "columns": [
      {
        "header": "Logs",
        "visual": {"type": "icon", "name": "scroll_document"},
        "bullets": [
          "Detailed event records",
          "What happened and when",
          "Error messages and context"
        ]
      },
      {
        "header": "Metrics",
        "visual": {"type": "icon", "name": "line_chart"},
        "bullets": [
          "Numerical measurements",
          "Trends over time",
          "Aggregated statistics"
        ]
      },
      {
        "header": "Traces",
        "visual": {"type": "icon", "name": "connected_timeline"},
        "bullets": [
          "Request journey tracking",
          "Cross-service visibility",
          "Latency breakdown"
        ]
      }
    ]
  },
  "speaker_notes": "Observability stands on three pillars..."
}
```

### PowerPoint Result
- White background
- Title at top
- Three equal columns with pillar design
- Each column: colored header, icon, bullet points
- Columns colored with Teal, Blue, Purple accents

---

## Example 4: Diagram Slide

### Input (Module Markdown)
```markdown
## SLIDE 4: Observability-Driven Development
**Visual:** Circular workflow diagram showing: "Write Code" → "Deploy" → "Observe" → "Learn" → "Improve" → back to "Write Code". Center of circle contains text "Continuous Feedback Loop". Small icons at each stage.

**Script:**
Here's where observability gets exciting: observability-driven development. Instead of waiting for production problems to surface, you build observability into your applications from the start.
```

### Output Specification
```json
{
  "slide_number": 4,
  "layout": "TITLE_ONLY",
  "background": "white",
  "content": {
    "title": "Observability-Driven Development",
    "diagram": {
      "type": "circular_workflow",
      "center_text": "Continuous Feedback Loop",
      "steps": [
        {"label": "Write Code", "icon": "code"},
        {"label": "Deploy", "icon": "rocket"},
        {"label": "Observe", "icon": "eye"},
        {"label": "Learn", "icon": "lightbulb"},
        {"label": "Improve", "icon": "arrow_up"}
      ],
      "connections": "arrows_clockwise"
    }
  },
  "speaker_notes": "Here's where observability gets exciting..."
}
```

### PowerPoint Result
- White background
- Title at top
- Large circular diagram in center
- Each step as a node with icon
- Arrows connecting in clockwise direction
- Center text in Udacity Blue

---

## Example 5: Summary Slide

### Input (Module Markdown)
```markdown
## SUMMARY

In this lecture, we introduced observability as a foundational concept:

- **Observability vs Monitoring:** Monitoring tells you something is wrong; observability helps you understand why
- **Three Pillars:** Logs (event records), Metrics (numerical trends), and Traces (request journeys)
- **Observability-Driven Development:** Build instrumentation into your code from the start
- **Distributed Systems:** Modern cloud architectures require observability to effectively troubleshoot
```

### Output Specification
```json
{
  "slide_number": 6,
  "layout": "TITLE_AND_BODY",
  "background": "white",
  "content": {
    "title": "Summary",
    "bullets": [
      {
        "bold_prefix": "Observability vs Monitoring:",
        "text": "Monitoring tells you something is wrong; observability helps you understand why"
      },
      {
        "bold_prefix": "Three Pillars:",
        "text": "Logs (event records), Metrics (numerical trends), and Traces (request journeys)"
      },
      {
        "bold_prefix": "Observability-Driven Development:",
        "text": "Build instrumentation into your code from the start"
      },
      {
        "bold_prefix": "Distributed Systems:",
        "text": "Modern cloud architectures require observability to effectively troubleshoot"
      }
    ]
  },
  "speaker_notes": null
}
```

### PowerPoint Result
- White background
- "Summary" title at top
- Four bullet points with bold key terms
- Consistent spacing and alignment
- Check marks or bullet icons in Teal (#00C5A1)

---

## Full Lecture Slide Deck Structure

For Lecture 1 "What is Observability?":

| Slide | Title | Layout | Key Visual |
|-------|-------|--------|------------|
| 1 | What is Observability? | TITLE | AWS icons, dark gradient |
| 2 | Observability vs Monitoring | TWO_COLUMN | Comparison diagram |
| 3 | Three Pillars of Observability | THREE_COLUMN | Pillar icons |
| 4 | Observability-Driven Development | TITLE_ONLY | Circular workflow |
| 5 | Why Observability Matters | TITLE_ONLY | Architecture diagram |
| 6 | Summary | TITLE_AND_BODY | Bullet points |

Total: 6 slides per ~5 minute lecture
