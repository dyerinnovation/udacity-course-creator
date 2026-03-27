# Lecture Script Guidelines

Complete writing guide for Udacity lecture scripts. This document incorporates the official Udacity lecture script writing process and adds slide-based format rules specific to this course.

---

## What Are Lecture Scripts?

Lecture scripts are written documents used to record narration for lecture videos. Because videos must be engaging, clear, and concise, every script should be carefully crafted to align with the module's learning objectives.

A typical course video should be around **5 minutes long**, which corresponds to approximately **500-700 words**.

Scripts help ensure that:
- The narration is clear, accurate, and well-paced
- Authors deliver a consistent tone and structure across the entire course
- The video stays within the 5-minute target
- Production has clear guidance when creating slides and graphics
- Visuals and narration align perfectly

---

## Three-Step Writing Process

Creating a script involves three sequential steps:

### Step 1: Identify the Key Concepts

Before writing anything, determine the key concepts that learners should take away from the video. A 5-minute video should not attempt to cover too much. Effective videos focus on a single concept or a closely related set of ideas.

To identify key concepts:
- Check `Course_Lessons.md` for the "Teach Concept" entries assigned to this lecture
- Review the quiz's "Verify Concept" entries to understand what learners will be tested on
- Limit to 3-5 key takeaways per lecture

Example objectives for a video about observability:
- Understand what observability is and how it differs from monitoring
- Explain the three pillars: logs, metrics, traces
- Describe observability-driven development

### Step 2: Write the Script

Write a clear, conversational narration that introduces the key concepts, explains what they are, why they matter, and how they can be used to benefit the learner.

Keep in mind that learners will not be reading these scripts. You will be speaking them aloud in videos. Your writing should sound natural, engaging, and easy to follow when spoken. If the script starts to feel like documentation or a blog post, simplify, lighten the tone, and make it more conversational.

**You should:**
- Avoid long, run-on sentences
- Avoid stiff or overly formal language
- Use short, simple sentences that are easy to say
- Write in a warm, approachable tone
- Include specific media references (charts, graphs, screenshots, etc.)

**A strong script:**
- Starts with a brief introduction to engage the learner
- Explains each concept using simple, accessible language
- Provides examples, comparisons, or use cases
- Highlights practical value or real-world application
- Flows logically from one idea to the next
- Aims to be about 500-700 words

### Step 3: Create a Lecture Summary

After the script is complete, write a short summary that:
- Recaps the main ideas
- Clarifies why the concepts are important
- Reinforces what the learner should remember moving forward

This summary appears immediately after the video in the course.

**The summary must not be a copy of the script.** Instead, it should be a concise and unique recap that reinforces the module's key points using fresh language.

---

## Slide-Based Format (Folder-Per-Lecture)

Every lecture in this course uses a folder-per-lecture format with four separate files. This structure separates concerns so slides can be auto-generated from visual recommendations while scripts remain independent.

### Format Structure

Each lecture folder (`lecture-N-slug/`) contains four files:

1. **Overview file** (`lecture-N-slug-overview.md`):
   - Lecture Overview metadata (duration, word count target, skills covered)
   - Learning Objectives — module-level outcomes using Bloom's taxonomy action verbs
   - Key Concepts for Quiz — concepts the quiz should verify
   - Additional Resources — AWS documentation, white papers, case studies

2. **Script file** (`lecture-N-slug-script.md`):
   - `SLIDE N: Title` sections with narration text (one sentence per line)
   - `[click]` markers aligned to visual builds

3. **Visual recommendation file** (`lecture-N-slug-slide-visual-recommendation.md`):
   - `SLIDE N: Title` sections with `**Visual:**` blocks
   - `[click]` markers for progressive reveals
   - Descriptions specific enough for a slide designer

4. **Studio resources file** (`lecture-N-slug-studio-resources.md`):
   - Exam Tips — 3-4 actionable tips for the AWS Developer Associate exam
   - Additional Resources — AWS Documentation, White Papers, Case Studies (copied from overview)
   - Uploaded as Text atoms to Udacity Studio lecture pages

### Slide Section Rules

#### SLIDE numbering
- Number slides sequentially: `SLIDE 1`, `SLIDE 2`, etc.
- Aim for 5-7 slides per lecture
- SLIDE 1 is always the title slide

#### Visual descriptions
- Describe what the learner sees on screen
- Be specific enough for a slide designer to create the visual
- Include layout details (left/right, top/bottom)
- Specify icons, diagrams, code snippets, or screenshots
- Use `[click]` markers for progressive reveals (builds)

#### Progressive reveals with `[click]`
- Use `- Initial:` to describe what is visible when the slide first appears
- Use `- [click]:` for each progressive reveal
- Each `[click]` in the Visual section must have a matching `[click]` in the Script section
- Typically 2-4 clicks per slide
- Format in the Visual section:
  ```
  **Visual:**
  - Initial: Slide title visible
  - [click]: First element appears
  - [click]: Second element appears
  - [click]: Third element appears
  ```
- Format in the Script section:
  ```
  [Opening sentence before any clicks.]

  [Each sentence on its own line, separated by blank lines.]

  [click]

  [First sentence of narration for first reveal.]

  [Second sentence continues the thought.]

  [Third sentence wraps up this section.]

  [click]

  [Narration for second reveal.]

  [One sentence per line, separated by blank lines.]

  [click]

  [Narration for third reveal.]

  [1-2 sentences.]
  ```

#### Script narration
- Write in first person ("Let's look at...", "We'll explore...")
- Use conversational tone throughout
- Each click marker gets its own paragraph of narration
- Narration before the first click sets up the concept
- Narration after the last click ties elements together

---

## Writing Style Rules

### Tone and Voice

- **Warm and conversational**: Write as if explaining to a colleague over coffee
- **First person plural**: Use "we" and "let's" to include the learner
- **Encouraging**: Use phrases like "Here's where it gets exciting" or "You'll notice that..."
- **Not documentation**: Avoid bullet-point explanations, API reference style, or formal technical writing

### Sentence Structure

- **One sentence per line, separated by blank lines**: Each sentence gets its own line in the script file, with a blank line between sentences so each renders as its own paragraph in Markdown preview
- **Short sentences**: Each sentence should be easy to read aloud in one breath
- **One idea per sentence**: Do not chain multiple concepts with commas or semicolons
- **Active voice**: "CloudWatch collects metrics" not "Metrics are collected by CloudWatch"
- **Concrete language**: "When a user's order fails" not "When an operational anomaly occurs"

### Transitions

- Between slides: Use natural transitions ("Now let's look at...", "Here's where...", "Building on that...")
- Between concepts within a slide: Use logical connectors ("This means...", "The result is...", "In practice...")
- Avoid abrupt topic changes — each slide should flow naturally from the previous one

### Technical Content

- **Explain before naming**: Describe what something does before introducing its name
- **Analogies**: Use real-world comparisons to make abstract concepts concrete (e.g., "Think of it like checking your car's dashboard lights")
- **Examples**: Provide at least one concrete example per concept
- **Avoid jargon overload**: Introduce one new term at a time, define it, then use it

### Engagement Techniques

- **Hook in the opening**: Start with a relatable problem or scenario
- **Questions**: Pose rhetorical questions to engage the learner ("Have you ever found yourself staring at a failing application?")
- **Real-world connections**: At least one slide per lecture should connect to a real-world case study or scenario
- **Practical value**: Always answer "why should I care?" for each concept

---

## Slide Content Guidelines

### Title Slide (SLIDE 1)

- Visual: Lecture title, relevant service icons or imagery, course branding
- Script: Welcome the learner, introduce the topic, set expectations (2-4 sentences)
- No `[click]` markers needed on the title slide

### Content Slides (SLIDES 2-5)

- Visual: Diagrams, comparisons, code snippets, architecture diagrams
- Script: Teach the concept with progressive reveals
- 2-4 `[click]` markers per slide
- Each slide focuses on one concept or closely related set of ideas

### Real-World Slide (typically SLIDE 5 or 6)

- Visual: Company logo, challenge description, solution, results/metrics
- Script: Tell the story of how a real company uses these concepts
- Use case studies from `Course_Lessons.md` Additional Resources section
- Include specific metrics or outcomes when available

### Optional Deep-Dive Slide (SLIDE 6 or 7)

- Only include if the topic warrants additional depth
- Keep within the 500-700 word total
- Use for: edge cases, common mistakes, best practices, or advanced concepts

---

## Learning Objectives Section Rules

The Learning Objectives section appears after the Lecture Overview metadata and before "Key Concepts for Quiz."

### Format

```markdown
## Learning Objectives

At the end of this module, a student will be able to:

- [Outcome 1 using Bloom's taxonomy action verb — measurable and specific]
- [Outcome 2 using Bloom's taxonomy action verb — measurable and specific]
- [Outcome 3 using Bloom's taxonomy action verb — measurable and specific]
- [Outcome 4 using Bloom's taxonomy action verb — measurable and specific]
```

### Rules

1. **Module-level scope**: Objectives say "At the end of this module" — all lectures in a module share the same objectives.
2. **Bloom's taxonomy verbs**: Use action verbs (identify, describe, explain, apply, analyze, compare, differentiate, evaluate, synthesize).
3. **Measurable outcomes**: Each objective should be observable and assessable.
4. **3-5 objectives per module**: Cover the key outcomes across all lectures in the module.
5. **Progression**: Earlier modules use lower-order verbs (identify, describe, explain); later modules use higher-order verbs (apply, analyze, evaluate, synthesize).

---

## Key Concepts for Quiz Section

This section bridges the lecture content to the quiz. It lists concepts that the quiz should verify.

### Format

```markdown
## Key Concepts for Quiz
- [Concept that should be tested]
- [Another concept for quiz verification]
- [Another concept for quiz verification]
```

### Rules

1. List 4-6 concepts per lecture
2. Each concept should be testable (not vague)
3. Align with `Course_Lessons.md` "Verify Concept" entries
4. Use specific language that maps to quiz questions

---

## Additional Resources Section

### Format

```markdown
## Additional Resources

### AWS White Papers
- [Title](URL) - Brief description of relevance.

### AWS Documentation
- [Title](URL) - Brief description of relevance.

### AWS Case Studies
- [Title](URL) - Brief description of relevance.
```

### Rules

1. Pull links from `Course_Lessons.md` Additional Resources section
2. Include only resources relevant to this specific lecture (not the entire module)
3. Brief descriptions should explain why this resource is useful for the lecture topic
4. Organize by type: White Papers, Documentation, Case Studies

---

## Exam Tips Writing Guidelines

The studio resources file includes an Exam Tips section with AWS Developer Associate exam study advice. These tips appear as a Text atom on the lecture's Studio page.

### Writing Rules

1. **Lecture-specific**: Each tip must be tied to the specific content of this lecture, not generic AWS advice.
2. **Exam domain references**: Reference specific AWS exam domains where applicable (e.g., "Domain 5: Monitoring and Troubleshooting").
3. **Actionable**: Tips should tell the student what to study, what to remember, or what pitfall to avoid — not just restate the lecture content.
4. **3-4 tips per lecture**: Use 3 tips for straightforward topics, 4 for complex or multi-concept topics.
5. **Concise**: Each bullet should be 1-2 sentences.
6. **Relevance statement**: The "AWS Developer Associate Exam Relevance" line should link the lecture topic to the specific exam domain(s) it maps to.

### Generating Exam Tips

To write effective exam tips:
1. Read the lecture script to identify the key AWS services and concepts taught
2. Map those concepts to AWS Developer Associate exam domains
3. Identify common misconceptions or confusing distinctions that exam questions exploit
4. Write tips that help students prepare for the specific types of questions they'll encounter

---

## Case Study Module Variations

Case study modules (19, 20, 21) follow the same format with these differences:

- **2 lectures instead of 3** — fewer but more synthesis-focused
- **No quiz** — case studies do not have a quiz file
- **Scenario-based intro**: Open with a realistic scenario (e.g., "Your team receives a page at 2 AM...")
- **Synthesis focus**: Combine concepts from earlier modules rather than introducing new ones
- **Longer real-world sections**: Case studies spend more time on the real-world application
- **Key Concepts for Quiz section is omitted** since there is no quiz

---

## Checklist Before Submitting a Lecture Script

- [ ] Word count is 500-700 words (script text only, excluding Visual descriptions and metadata)
- [ ] 5-7 slides total
- [ ] Title slide has no `[click]` markers
- [ ] Content slides have 2-4 `[click]` markers each
- [ ] Visual and Script `[click]` counts match on every slide
- [ ] Visual descriptions are specific enough for a designer
- [ ] Tone is conversational, not documentation-style
- [ ] Sentences are short and easy to read aloud
- [ ] At least one real-world example or case study slide
- [ ] Learning Objectives use Bloom's taxonomy action verbs and match across all lectures in the module
- [ ] Key Concepts for Quiz lists 4-6 testable concepts
- [ ] Additional Resources are relevant and from Course_Lessons.md
- [ ] Studio resources file has 3-4 lecture-specific exam tips with exam domain references
- [ ] Studio resources file has Additional Resources matching the overview file
- [ ] Skills Covered in metadata match Course_Lessons.md
