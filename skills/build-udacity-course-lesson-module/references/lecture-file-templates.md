# Lecture File Templates

Templates for each file type in a Udacity module. Replace `[BRACKETED]` placeholders with module-specific content.

---

## Module README Template

`lectures/README.md` — Module overview with lecture listing, skills, and resources.

```markdown
# Module [N]: [Module Title]

## Overview

- **Module**: [N] - [Module Title]
- **Type**: [Lecture | Case Study]
- **Lectures**: [3 | 2]
- **Quiz**: [Yes | No]
- **Skills**: [4.X.X, 4.X.X, 4.X.X]

[1-2 sentence description of what this module covers and its importance in the course.]

## Lectures

### Lecture 1: [Lecture Title]
[1-2 sentence description of what this lecture covers.]
- **Folder**: `lecture-1-[slug]/`
- **Skills**: [4.X.X, 4.X.X]
- **Duration**: ~5 minutes

### Lecture 2: [Lecture Title]
[1-2 sentence description of what this lecture covers.]
- **Folder**: `lecture-2-[slug]/`
- **Skills**: [4.X.X, 4.X.X]
- **Duration**: ~5 minutes

### Lecture 3: [Lecture Title]
[1-2 sentence description of what this lecture covers.]
- **Folder**: `lecture-3-[slug]/`
- **Skills**: [4.X.X, 4.X.X]
- **Duration**: ~5 minutes

## Quiz

- **File**: `quiz-[slug].md`
- **Questions**: [N] questions
- **Concepts Verified**: [List of key concepts the quiz tests]

## Related Modules

- **Paired Demo/Exercise**: Module [N+1] — [Title] (students practice these concepts hands-on)
- **Prerequisites**: [Any prior modules that should be completed first]

## Additional Resources

### AWS White Papers
- [Title](URL) - Brief description.

### AWS Documentation
- [Title](URL) - Brief description.

### AWS Case Studies
- [Title](URL) - Brief description.
```

---

## Lecture Overview Template

`lectures/lecture-N-slug/lecture-N-slug-overview.md` — Lecture metadata, summary, quiz concepts, and resources.

```markdown
# Module [N] — Lecture [M]: [Lecture Title]

## Lecture Overview
- Duration: ~5 minutes
- Word Count Target: 500-700 words
- Skills Covered: [4.X.X, 4.X.X]

---

## Learning Objectives

At the end of this module, a student will be able to:

- [Outcome 1 using Bloom's taxonomy action verb — measurable and specific]
- [Outcome 2 using Bloom's taxonomy action verb — measurable and specific]
- [Outcome 3 using Bloom's taxonomy action verb — measurable and specific]
- [Outcome 4 using Bloom's taxonomy action verb — measurable and specific]

---

## Key Concepts for Quiz
- [Concept that should be verified in the quiz]
- [Another concept for quiz verification]
- [Another concept for quiz verification]
- [Another concept for quiz verification]
- [Another concept for quiz verification]

---

## Additional Resources

### AWS White Papers
- [Title](URL) - Brief description of relevance.

### AWS Documentation
- [Title](URL) - Brief description of relevance.

### AWS Case Studies
- [Title](URL) - Brief description of relevance.
```

---

## Lecture Script Template

`lectures/lecture-N-slug/lecture-N-slug-script.md` — SLIDE headers with script narration and `[click]` markers.

```markdown
# Module [N] — Lecture [M]: [Lecture Title] — Script

## SLIDE 1: Title Slide
[Opening narration — one sentence per line.]

[Welcome the learner, introduce the topic, set expectations.]

[2-4 sentences that hook the learner's attention.]

---

## SLIDE 2: [Core Concept Slide Title]
[Opening sentence for this concept.]

[click]

[Explanation of first visual element.]

[Each sentence on its own line, separated by blank lines.]

[2-3 sentences total.]

[click]

[Explanation of second visual element.]

[Each sentence on its own line, separated by blank lines.]

[2-3 sentences total.]

[click]

[Explanation of third visual element.]

[1-2 sentences that tie the elements together.]

---

## SLIDE 3: [Second Concept Slide Title]
[Narration following the same pattern — introduce, reveal, explain, connect.]

[One sentence per line, separated by blank lines.]

---

## SLIDE 4: [Third Concept or Example Slide Title]
[Narration that explains the visual progressively, aligned with click markers.]

[One sentence per line, separated by blank lines.]

---

## SLIDE 5: [Practical Application or Real-World Slide Title]
[Narration connecting concepts to real-world application.]

[Use case studies, examples, or practical scenarios.]

---

## SLIDE 6: [Optional — Additional Concept or Deeper Dive]
[Narration for optional sixth slide.]

[Only include if the topic warrants it.]

[Keep total within 500-700 words.]

---
```

---

## Lecture Slide Visual Recommendation Template

`lectures/lecture-N-slug/lecture-N-slug-slide-visual-recommendation.md` — SLIDE headers with visual descriptions and `[click]` markers for progressive reveals.

```markdown
# Module [N] — Lecture [M]: [Lecture Title] — Slide Visual Recommendations

## SLIDE 1: Title Slide
**Visual:**
[Title text, background imagery, relevant icons or branding. Describe what the learner sees when the slide first appears.]

---

## SLIDE 2: [Core Concept Slide Title]
**Visual:**
- Initial: [What is visible when the slide first appears]
- [click]: [First element that appears or animates]
- [click]: [Second element that appears or animates]
- [click]: [Third element that appears or animates]

---

## SLIDE 3: [Second Concept Slide Title]
**Visual:**
- Initial: [Slide title visible]
- [click]: [First element]
- [click]: [Second element]
- [click]: [Third element]

---

## SLIDE 4: [Third Concept or Example Slide Title]
**Visual:**
- Initial: [Slide title visible]
- [click]: [First element — could be a diagram, code snippet, architecture]
- [click]: [Second element — annotations, highlights, callouts]
- [click]: [Third element — additional context or comparison]

---

## SLIDE 5: [Practical Application or Real-World Slide Title]
**Visual:**
- Initial: [Slide title visible]
- [click]: [Context or scenario setup]
- [click]: [Solution or approach]
- [click]: [Results or impact data]

---

## SLIDE 6: [Optional — Additional Concept or Deeper Dive]
**Visual:**
- Initial: [Slide title visible]
- [click]: [First element]
- [click]: [Second element]
- [click]: [Results or summary]

---
```

---

## Studio Resources Template

`lectures/lecture-N-slug/lecture-N-slug-studio-resources.md` — Exam tips and additional resources for Udacity Studio Text atoms.

```markdown
# Lecture Resources: [Lecture Title — topic name only, without "Module N — Lecture M:" prefix]

---

## Exam Tips

**AWS Developer Associate Exam Relevance:** [1-2 sentence context linking this lecture's topic to specific exam domain(s)]

- [Concrete, actionable exam study tip tied to this lecture's specific topic]
- [Highlight what AWS expects candidates to know about this topic]
- [Common exam pitfall or misconception to avoid]
- [Optional 4th tip for complex topics]

---

## Additional Resources

### AWS Documentation
- [Title](URL) - Brief description of relevance.

### AWS White Papers
- [Title](URL) - Brief description of relevance.

### AWS Case Studies
- [Title](URL) - Brief description of relevance.
```

> **Notes:**
> - Exam Tips must be specific to this lecture's content, not generic AWS advice.
> - Reference specific AWS exam domains (e.g., "Domain 5: Monitoring and Troubleshooting").
> - Additional Resources are copied from the overview file and reorganized into the 3 subsections. Omit any subsection that has no entries.
> - This file is uploaded as two separate Text atoms in Udacity Studio (Exam Tips first, then Additional Resources).

---

## Quiz File Template

`lectures/quiz-slug.md` — Udacity-format quiz with multiple question types.

### Radio Type (Single Correct Answer)

```markdown
## QUESTION [N]

Type: Radio

Question: "[Question text — clear, specific, scenario-based when possible]"

Answer 1: "[Plausible but incorrect answer]"
Correct: False
Feedback: "[Explain why this is incorrect. Guide the learner toward the right answer.]"

Answer 2: "[Another incorrect answer]"
Correct: False
Feedback: "[Explain the misconception. Reference the relevant lecture if helpful.]"

Answer 3: "[Correct answer]"
Correct: True
Feedback: "[Explain why this is correct. Reinforce the concept.]"

Answer 4: "[Another incorrect answer]"
Correct: False
Feedback: "[Explain why this is wrong. Provide a hint.]"
```

> **Note:** Randomize the correct answer position across questions. Never place the correct answer in the same position for all Radio questions.

### Checkbox Type (Multiple Correct Answers)

```markdown
## QUESTION [N]

Type: Checkbox

Question: "[Question text — use 'Select all that apply' phrasing]"

Answer 1: "[Incorrect answer]"
Correct: False
Feedback: "[Explain why this is not correct.]"

Answer 2: "[Correct answer]"
Correct: True
Feedback: "[Brief explanation of why this is correct.]"

Answer 3: "[Correct answer]"
Correct: True
Feedback: "[Brief explanation of why this is correct.]"

Answer 4: "[Incorrect answer]"
Correct: False
Feedback: "[Explain why this is not correct.]"

Answer 5: "[Correct answer]"
Correct: True
Feedback: "[Brief explanation of why this is correct.]"

Success Message: "[Shown when all correct answers are selected. Reinforce the key learning.]"
```

> **Note:** Always use exactly 5 options. Randomize the correct count (1-5) and which positions are correct across Checkbox questions.

### Match Type (Pair Matching)

```markdown
## QUESTION [N]

Type: Match

Question: "[Instruction to match items — e.g., 'Match each service with its primary purpose:']"

Prompt Section Title: "[Left column header]"
Answer Section Title: "[Right column header]"

Prompt 1: "[Item to match]"
Answer 1: "[Matching pair]"
Feedback: "[Explain the connection.]"

Prompt 2: "[Item to match]"
Answer 2: "[Matching pair]"
Feedback: "[Explain the connection.]"

Prompt 3: "[Item to match]"
Answer 3: "[Matching pair]"
Feedback: "[Explain the connection.]"

Prompt 4: "[Item to match]"
Answer 4: "[Matching pair]"
Feedback: "[Explain the connection.]"

Decoy Answers: "Decoy text 1", "Decoy text 2"

Success Message: "[Shown when all matches are correct.]"
```

> **Note:** Always include exactly 2 decoy answers that are plausible but don't match any prompt. Never use "None" as a decoy.

### Complete Quiz File Structure

```markdown
# Module [N] Quiz: [Quiz Title]

---

## QUESTION 1

Type: Radio

[Full question content following the Radio template above]

---

## QUESTION 2

Type: Checkbox

[Full question content following the Checkbox template above]

---

## QUESTION 3

Type: Match

[Full question content following the Match template above]

---

[Continue with exactly 10 total questions, using 4-3-3 Radio/Checkbox/Match distribution (randomize which type gets 4)]

---

## QUESTION 10

Type: Radio

[Final question]
```

---

## Template Usage Notes

### Lecture File Notes

1. **Four files per lecture**: Each lecture folder contains overview, script, visual recommendation, and studio resources files.
2. **Slide count**: Aim for 5-7 slides per lecture. Title slide + 3-4 content slides + 1 real-world example + optional deeper dive.
3. **Click markers**: Each slide should have 2-4 `[click]` markers for progressive reveals. The script and visual files must have matching SLIDE counts.
4. **Word count**: Total script text (excluding Visual descriptions, Learning Objectives, and metadata) should be 500-700 words.
5. **Visual descriptions**: Be specific enough that a slide designer could create the slide. Include layout (left/right), icons, colors, and animation order.
6. **Real-world slides**: At least one slide per lecture should connect concepts to real-world use (case studies, scenarios, analogies).
7. **Overview file**: Contains metadata + learning objectives + quiz concepts + resources — everything except narration and visual descriptions.
8. **Studio resources file**: Contains exam tips and additional resources, uploaded as Text atoms in Udacity Studio. Exam tips are generated from the lecture's script and overview. Additional resources are copied from the overview file.

### Quiz Notes

1. **Question count**: Exactly 10 questions per quiz.
2. **Type distribution**: 4-3-3 split of Radio/Checkbox/Match. Randomize which type gets the extra question.
3. **Radio rules**: Always 4 options. Randomize correct answer position (1-4) across questions.
4. **Checkbox rules**: Always 5 options. Randomize correct count (1-5) and positions across questions.
5. **Match rules**: Always 4 prompts. Always exactly 2 decoy answers (meaningful distractors, never "None").
6. **No other types**: Do not use Task List or Free Response questions.
7. **Scenario questions**: At least 2-3 questions should present a real-world scenario rather than testing definitions.
8. **Feedback quality**: Every answer option needs specific, educational feedback. Never use generic responses.
9. **Success messages**: Checkbox and Match types require a Success Message.
10. **Concept coverage**: Map each question to the concept it verifies from `Course_Lessons.md`.
11. **Quiz location**: Quiz file lives at `lectures/` top level (not in a subfolder).
