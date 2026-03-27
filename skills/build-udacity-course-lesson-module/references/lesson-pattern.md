# Module Pattern Reference

## Directory Structure

Every module's lecture content follows this structure inside a module folder in the solution repo:

### Odd Modules (1, 3, 5, 7, 9, 11, 13, 15, 17) — 3 Lectures + 1 Quiz

```
module-X-descriptive-name/
  lectures/
    README.md                           # Module overview, lecture listing, skills, resources
    lecture-1-slug/                      # Folder-per-lecture
      lecture-1-slug-overview.md         # Overview + Summary + Key Concepts + Resources
      lecture-1-slug-script.md           # SLIDE headers + script narration (one sentence per line) + [click] markers
      lecture-1-slug-slide-visual-recommendation.md  # SLIDE headers + visual descriptions + [click]
      lecture-1-slug-studio-resources.md # Exam Tips + Additional Resources for Studio Text atoms
    lecture-2-slug/
      lecture-2-slug-overview.md
      lecture-2-slug-script.md
      lecture-2-slug-slide-visual-recommendation.md
      lecture-2-slug-studio-resources.md
    lecture-3-slug/
      lecture-3-slug-overview.md
      lecture-3-slug-script.md
      lecture-3-slug-slide-visual-recommendation.md
      lecture-3-slug-studio-resources.md
    quiz-slug.md                        # Udacity-format quiz covering all lectures
```

### Case Study Modules (19, 20, 21) — 2 Lectures, No Quiz

```
module-X-case-study-slug/
  lectures/
    README.md                           # Module overview, lecture listing, skills, resources
    lecture-1-slug/
      lecture-1-slug-overview.md
      lecture-1-slug-script.md
      lecture-1-slug-slide-visual-recommendation.md
      lecture-1-slug-studio-resources.md
    lecture-2-slug/
      lecture-2-slug-overview.md
      lecture-2-slug-script.md
      lecture-2-slug-slide-visual-recommendation.md
      lecture-2-slug-studio-resources.md
```

## Naming Conventions

- **Module folders**: kebab-case, prefixed with module number (e.g., `module-1-introduction-to-root-cause-analysis`)
- **Lecture folders**: `lecture-N-slug/` (e.g., `lecture-1-what-is-observability/`)
- **Lecture files**: Four files per lecture folder:
  - `lecture-N-slug-overview.md` — Overview, Summary, Key Concepts for Quiz, Additional Resources
  - `lecture-N-slug-script.md` — SLIDE headers with script narration (one sentence per line) and `[click]` markers
  - `lecture-N-slug-slide-visual-recommendation.md` — SLIDE headers with visual descriptions and `[click]` markers
  - `lecture-N-slug-studio-resources.md` — Exam Tips + Additional Resources for Udacity Studio Text atoms
- **Quiz files**: `quiz-slug.md` (e.g., `quiz-observability-fundamentals.md`) — lives at `lectures/` top level (not in a subfolder)
- **README**: Always `README.md` at the `lectures/` root
- **Slug derivation**: Take the lecture title, lowercase it, replace spaces with hyphens, remove articles and prepositions where they make the slug too long

## Examples

```
module-1-introduction-to-root-cause-analysis/
  lectures/
    README.md
    lecture-1-introduction-to-root-cause-analysis/
      lecture-1-introduction-to-root-cause-analysis-overview.md
      lecture-1-introduction-to-root-cause-analysis-script.md
      lecture-1-introduction-to-root-cause-analysis-slide-visual-recommendation.md
      lecture-1-introduction-to-root-cause-analysis-studio-resources.md
    lecture-2-logging-and-monitoring-systems-overview/
      lecture-2-logging-and-monitoring-systems-overview-overview.md
      lecture-2-logging-and-monitoring-systems-overview-script.md
      lecture-2-logging-and-monitoring-systems-overview-slide-visual-recommendation.md
      lecture-2-logging-and-monitoring-systems-overview-studio-resources.md
    lecture-3-common-http-error-codes-and-sdk-exceptions/
      lecture-3-common-http-error-codes-and-sdk-exceptions-overview.md
      lecture-3-common-http-error-codes-and-sdk-exceptions-script.md
      lecture-3-common-http-error-codes-and-sdk-exceptions-slide-visual-recommendation.md
      lecture-3-common-http-error-codes-and-sdk-exceptions-studio-resources.md
    quiz-root-cause-analysis-fundamentals.md

module-19-case-study-latency/
  lectures/
    README.md
    lecture-1-diagnosing-latency-microservices/
      lecture-1-diagnosing-latency-microservices-overview.md
      lecture-1-diagnosing-latency-microservices-script.md
      lecture-1-diagnosing-latency-microservices-slide-visual-recommendation.md
      lecture-1-diagnosing-latency-microservices-studio-resources.md
    lecture-2-logs-traces-dashboards-pinpoint-failures/
      lecture-2-logs-traces-dashboards-pinpoint-failures-overview.md
      lecture-2-logs-traces-dashboards-pinpoint-failures-script.md
      lecture-2-logs-traces-dashboards-pinpoint-failures-slide-visual-recommendation.md
      lecture-2-logs-traces-dashboards-pinpoint-failures-studio-resources.md
```

## Structure Rules

1. **Lectures directory is `lectures/`** — singular. This is the container for all lecture content.
2. **Folder-per-lecture** — each lecture is a folder containing exactly 4 files (overview, script, visual recommendation, studio resources). Lecture content is NOT a single file.
3. **Quiz at lectures/ root** — quiz files live directly in `lectures/`, not in a `quizzes/` subfolder.
4. **No infrastructure** — lectures have no deploy.sh, cleanup.sh, or infrastructure/ directory. Infrastructure belongs in demos and exercises.
5. **No student-facing content** — lecture scripts are instructor-only. There are no starter/ or student zip files.
6. **Single quiz per module** — odd modules have exactly one quiz file; case study modules have none.
7. **README at lectures/ root** — the module README lives at `lectures/README.md`, not at the module folder root (that level may contain demos/ and exercise/ from other skills).
8. **Lecture numbering is sequential** — `lecture-1-`, `lecture-2-`, `lecture-3-` regardless of the overall course lecture count.
9. **Four files per lecture folder** — overview (metadata + summary + resources), script (narration), visual recommendation (slide visuals), studio resources (exam tips + additional resources for Studio). No more, no less.

## File Relationships

```
lectures/
  README.md
    |-- Lists all lectures with titles and descriptions
    |-- Lists skill IDs covered
    |-- Links to: paired demo/exercise module
    |-- Links to: additional resources from Course_Lessons.md

  lecture-N-slug/
    lecture-N-slug-overview.md
      |-- Lecture Overview metadata (duration, word count, skills)
      |-- Learning Objectives section with module-level Bloom's taxonomy outcomes
      |-- Key Concepts for Quiz section bridges to quiz content
      |-- Additional Resources section has relevant AWS links
    lecture-N-slug-script.md
      |-- SLIDE headers with script narration
      |-- [click] markers aligned to visual builds
    lecture-N-slug-slide-visual-recommendation.md
      |-- SLIDE headers with visual descriptions
      |-- [click] markers for progressive reveals
      |-- Descriptions specific enough for slide designers
    lecture-N-slug-studio-resources.md
      |-- Exam Tips section with AWS Developer Associate exam study advice
      |-- Additional Resources section (AWS Documentation, White Papers, Case Studies)
      |-- Content uploaded as Text atoms to Udacity Studio lecture pages

  quiz-slug.md
    |-- Verifies concepts from all lectures
    |-- Aligned with Course_Lessons.md "Verify Concept" entries
```

## How Modules Fit Together

Modules in this course come in pairs:
- **Odd modules** (1, 3, 5, ..., 17) contain lectures + quiz (concept learning)
- **Even modules** (2, 4, 6, ..., 18) contain demo + exercise (hands-on practice)

Each odd module's concepts are practiced in the following even module. For example:
- Module 1 (lectures about observability) pairs with Module 2 (demo/exercise using CloudWatch Logs)
- Module 3 (lectures about Logs Insights, X-Ray) pairs with Module 4 (demo/exercise building queries)

Case study modules (19-21) combine lectures with a demo in the same module — they do not pair with a following module.

## Differences from Demo/Exercise Patterns

| Aspect | Lecture Module | Demo | Exercise |
|--------|---------------|------|----------|
| Content type | Concept scripts (WHY) | Walkthrough scripts (HOW) | Student practice (DO) |
| Infrastructure | None | deploy.sh + cleanup.sh | deploy.sh + cleanup.sh |
| Student content | None | None | starter/ + student zip |
| Format | Folder-per-lecture (4 files) | Inline timestamped | Inline timestamped |
| Duration | ~5 min per lecture | ~5 min total | ~10 min recording |
| Quiz | Yes (odd modules) | No | No |
| Files per lecture | 4 (overview, script, visual, studio resources) | 4-5 files | 8-10 files |
