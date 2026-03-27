---
name: build-udacity-course-lesson-module
description: >
  Build complete module lecture folders for Udacity courses. Generates slide-based
  lecture scripts, quiz files, and module READMEs aligned with Course_Lessons.md
  skill IDs. Covers odd modules (3 lectures + 1 quiz) and case study modules
  (2 lectures, no quiz).
---

# Build Udacity Course Module

> **Note:** "Module" and "lesson" are interchangeable terms. This course uses "module" but other courses may use "lesson".

## Overview

Builds a complete, ready-to-record module folder containing lecture scripts, quizzes, and a module README for a Udacity AWS course. The output is a `module-X-slug/lectures/` directory with everything needed to produce lecture videos and associated quiz content.

Lectures are **concept-focused** — they teach the WHY behind AWS services and patterns. This is distinct from demos (which show HOW) and exercises (which let students PRACTICE).

## Module Types

- **Odd modules (1, 3, 5, 7, 9, 11, 13, 15, 17)**: 3 lectures + 1 quiz
- **Case study modules (19, 20, 21)**: 2 lectures, no quiz
- **Even modules (2, 4, 6, 8, 10, 12, 14, 16, 18)**: Demo + Exercise only — no lectures (use `build-udacity-course-demo` and `build-udacity-course-exercise` skills instead)

## Workflow

Follow these steps sequentially. Load the referenced file from `references/` when you reach the step that needs it.

### Step 1: Gather Module Context

Before writing any files, confirm or determine:
- **Module number** (odd 1-17, or case study 19-21)
- **Module title** — from `Course_Structure_Guidelines.md` (source of truth for titles and counts)
- **Module slug** — kebab-case (e.g., `module-1-introduction-to-root-cause-analysis`)
- **Skill IDs** — from `Course_Lessons.md` (e.g., 4.1.1, 4.2.1)
- **Lecture count** — 3 for odd modules, 2 for case study modules
- **Lecture titles** — from `Course_Structure_Guidelines.md`
- **Quiz** — 1 quiz for odd modules, 0 for case study modules
- **Concepts to teach** — from `Course_Lessons.md` "Teach Concept" entries
- **Concepts to verify** — from `Course_Lessons.md` "Verify Concept" entries (quiz)
- **Additional resources** — from `Course_Lessons.md` resource links

### Step 2: Scaffold Directory Structure

Run `scripts/scaffold_lesson.sh <module-folder-name>` (or `scripts/scaffold_lesson.sh <module-folder-name> --case-study` for modules 19-21) to create the directory tree, or create it manually. See **references/lesson-pattern.md** for the target structure. Each lecture becomes a folder with 4 files (overview, script, visual recommendation, studio resources). Quiz files live at `lectures/` top level (not in a `quizzes/` subfolder).

### Step 3: Write Module README.md

Module overview with lecture listing, skills, and resources. See **references/lecture-file-templates.md -> "Module README Template"**.

Key rules:
- Overview metadata must be bulleted: `- **Module**: ...`, `- **Type**: ...`
- List all lectures with titles and brief descriptions
- Include quiz reference (odd modules only)
- List all skill IDs covered in the module
- Include additional resource links from `Course_Lessons.md`
- Cross-reference related demo/exercise module (e.g., Module 1 lectures pair with Module 2 demo/exercise)

### Step 4: Write Lecture Files (4 Files Per Lecture)

Each lecture folder gets 4 files. See **references/lecture-script-guidelines.md** for the full writing guide and **references/lecture-file-templates.md** for all four templates.

For each lecture, create:

1. **Overview file** (`lecture-N-slug-overview.md`): Lecture Overview metadata, Learning Objectives (module-level outcomes), Key Concepts for Quiz, Additional Resources
2. **Script file** (`lecture-N-slug-script.md`): SLIDE N headers with narration text (one sentence per line) and `[click]` markers
3. **Visual recommendation file** (`lecture-N-slug-slide-visual-recommendation.md`): SLIDE N headers with `**Visual:**` blocks, `[click]` markers, and layout/icon descriptions
4. **Studio resources file** (`lecture-N-slug-studio-resources.md`): Exam Tips (3-4 tips for AWS Developer Associate exam) and Additional Resources (copied from overview, reorganized by type)

Key rules:
- **Folder-per-lecture format**: Each lecture is a folder with exactly 4 files (overview, script, visual, studio resources)
- **SLIDE counts must match** between script and visual files
- **5 minutes / 500-700 words** per lecture (script file only)
- **Conversational warm tone**: Write as if speaking aloud, not writing documentation
- **Short sentences**: Avoid run-on sentences; keep language accessible
- **Three-step process**: (1) Identify quiz concepts, (2) Write the script covering them, (3) Write module-level learning objectives
- **Learning Objectives section** (in overview file): Module-level outcomes using Bloom's taxonomy action verbs — all lectures in a module share the same objectives
- **Key Concepts for Quiz** (in overview file): Bridge section listing concepts the quiz should verify
- **Additional Resources** (in overview file): AWS documentation, white papers, case studies from `Course_Lessons.md`
- **No deploy/cleanup scripts**: Lectures are concept-focused, not infrastructure

### Step 5: Write Quiz File

Udacity-format quiz covering all lecture concepts. See **references/lecture-file-templates.md -> "Quiz File Template"**. Skip this step for case study modules (19-21).

Key rules:
- **Question types**: Radio (single answer), Checkbox (multiple answers), Match (pairs) ONLY — no Task List or Free Response
- **Exactly 10 questions** per quiz
- **4-3-3 distribution**: Radio, Checkbox, Match — randomize which type gets 4
- **Radio**: 4 options, randomize correct answer position (1-4) — never always in position 1
- **Checkbox**: always 5 options, randomize correct count (1-5), randomize which positions are correct
- **Match**: 4 prompts, always exactly 2 decoy answers (meaningful distractors, never "None")
- **Every concept** from `Course_Lessons.md` "Verify Concept" entries must be covered
- **Feedback for every answer** — both correct and incorrect options include explanatory feedback
- **Scenario-based questions**: At least 2-3 questions should present a real-world scenario
- **Success messages** for Checkbox and Match types

### Step 6: Cross-Reference with Course_Lessons.md

Verify that every "Teach Concept" entry from `Course_Lessons.md` for this module is covered in the lecture scripts:
- Each concept should appear in at least one lecture
- Concepts should be taught with sufficient depth (not just mentioned)
- The quiz should verify the key concepts listed in each lecture's "Key Concepts for Quiz" section

### Step 7: Validate Skill Coverage

Check that all skill IDs listed in the module header in `Course_Lessons.md` are addressed:
- Map each skill ID to the lecture(s) that cover it
- Verify each skill ID appears in at least one lecture's "Skills Covered" metadata
- Confirm the quiz verifies the most important skill concepts

### Step 8: Final Review

Before marking the module complete, verify:

1. **Directory structure** matches the pattern in `references/lesson-pattern.md` (folder-per-lecture with 3 files each)
2. **Lecture count** is correct: 3 for odd modules, 2 for case study modules
3. **Quiz presence** is correct: 1 quiz at `lectures/` root for odd modules, 0 for case study modules
4. **Each lecture folder** has exactly 4 files: overview, script, visual recommendation, studio resources
5. **Word count** for each lecture script is approximately 500-700 words
6. **Slide count** per lecture is 5-7 slides; SLIDE counts match between script and visual files
7. **Visual descriptions** (in visual file) include `[click]` markers for progressive reveals
8. **Script narration** (in script file) aligns with visual build — `[click]` markers match
9. **Learning Objectives** (in overview file) use Bloom's taxonomy action verbs and are consistent across all lectures in the module
10. **Key Concepts for Quiz** (in overview file) lists concepts the quiz should test
11. **Additional Resources** (in overview file) include links from `Course_Lessons.md`
12. **Quiz covers all "Verify Concept"** entries from `Course_Lessons.md`
13. **Quiz has exactly 10 questions** with 4-3-3 Radio/Checkbox/Match distribution
14. **Radio correct positions vary** across questions (not all in position 1)
15. **Checkbox correct counts vary** across questions (not always the same number correct)
16. **Match questions have exactly 2 decoys** each (meaningful distractors, never "None")
17. **Skill IDs** in lecture metadata match `Course_Lessons.md` entries
18. **No infrastructure content** — no deploy.sh, cleanup.sh, or infrastructure scripts
19. **Tone** is conversational, warm, and accessible (not documentation-style)
20. **Studio resources file** has 3-4 lecture-specific exam tips with exam domain references
21. **Studio resources Additional Resources** section matches the overview file's resources, reorganized by type

## Key Rules (Always in Context)

1. **Concept-focused**: Lectures teach WHY, not HOW. They explain concepts, not walk through Console steps. Console walkthroughs belong in demos.
2. **Slide-based format**: Every lecture uses `SLIDE N: Title` sections. Script files have narration text (one sentence per line). Visual recommendation files have `**Visual:**` blocks. Progressive reveals use `[click]` markers. Studio resources files have Exam Tips and Additional Resources.
3. **5 minutes / 500-700 words**: Each lecture targets this duration and word count. Shorter is better than longer.
4. **Three-step writing process**: (1) Identify quiz concepts, (2) Write the script covering them, (3) Write module-level learning objectives.
5. **Conversational tone**: Write as if speaking to a friend who is learning. Avoid stiff, formal, or documentation-style language.
6. **Short sentences**: Each sentence should be easy to read aloud. If it feels too long, split it.
7. **Learning objectives**: The Learning Objectives section lists module-level outcomes using Bloom's taxonomy action verbs. All lectures within a module share the same objectives.
8. **Quiz alignment**: Every lecture's "Key Concepts for Quiz" section feeds into the quiz. The quiz must verify all listed concepts.
9. **Course_Structure_Guidelines.md = source of truth** for module counts, lecture counts, and titles.
10. **Course_Lessons.md = source of truth** for skill IDs, concepts, and additional resource links.
11. **No infrastructure**: Lectures have no deploy scripts, cleanup scripts, or AWS resource creation. That belongs in demos and exercises.
12. **Case study variation**: Case study modules (19-21) have 2 lectures instead of 3 and no quiz. They use scenario-based intros and are synthesis-focused.
