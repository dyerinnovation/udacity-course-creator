# Udacity Course Creator Plugin

A Claude Code plugin that provides skills for building Udacity course content: exercises, demos, lectures, and slide decks.

> **Note:** "Module" and "lesson" are interchangeable terms. This course uses "module" but other courses may use "lesson".

## Skills Included

### build-udacity-course-lesson-module

Build complete lecture folders for Udacity courses. Generates slide-based lecture scripts (5-minute, 500-700 words), quiz files, and module READMEs with AWS resource links. Follows the official Lecture Script Guidelines for conversational narration.

**Usage:** Ask Claude to build or scaffold lectures for any module.

### build-udacity-course-exercise

Build complete exercise folders for Udacity courses. Generates the full folder structure (starter/, solution/), Console-first student README, deploy/cleanup scripts, inline-style detailed recording script, and CLI commands reference.

**Usage:** Ask Claude to build or scaffold a hands-on exercise for any module.

### build-udacity-course-demo

Build complete demo folders for Udacity courses. Generates inline-style recording scripts, deploy/cleanup infrastructure, and README with AWS resource links. Also converts old Say:/Actions: format to inline style.

**Usage:** Ask Claude to build or scaffold a demo for any module.

### create-udacity-slides

Convert module markdown scripts into professionally branded Udacity PowerPoint presentations. Applies brand colors, fonts, and layouts following Udacity Teaching Slides Guidelines.

**Usage:** Ask Claude to create slides from a module markdown script.

### upload-udacity-quiz

Upload quiz content to Udacity Studio via Playwright browser automation. Parses quiz markdown files and enters questions into the Studio quiz editor.

**Usage:** Ask Claude to upload a quiz to Studio.

### upload-udacity-lecture-resources

Upload Exam Tips and Additional Resources to Udacity Studio lecture pages as Text atoms via Playwright browser automation. Reads `studio-resources.md` files and creates two Markdown-mode Text atoms per lecture page.

**Usage:** Ask Claude to upload lecture resources to Studio.

### update-udacity-lesson-scope

Update lesson scope fields (learning objectives, duration, and summary) in Udacity Studio via Playwright browser automation. Handles dynamic objective slot counts, numeric duration input, and character-limited summary textarea with explicit save.

**Usage:** Ask Claude to update lesson scope fields in Studio.

## Installation

Add this plugin to your Claude Code configuration:

```json
{
  "plugins": [
    {
      "path": "skills/udacity-course-creator"
    }
  ]
}
```

Or reference it in your `.claude/settings.json` or project-level `CLAUDE.md`.

## Structure

```
udacity-course-creator/
  .claude-plugin/
    plugin.json              # Plugin manifest
  skills/
    build-udacity-course-lesson-module/
      SKILL.md               # Module/lecture skill definition
      references/            # Templates, patterns, script guidelines
      scripts/               # scaffold_lesson.sh
    build-udacity-course-exercise/
      SKILL.md               # Exercise skill definition
      references/            # Templates, patterns, style guide
      scripts/               # scaffold_exercise.sh
    build-udacity-course-demo/
      SKILL.md               # Demo skill definition
      references/            # Templates, patterns, style guide
      scripts/               # scaffold_demo.sh
    create-udacity-slides/
      SKILL.md               # Slides skill definition
      brand_data.json        # Udacity brand colors/fonts
      REFERENCE.md           # Slide layout reference
      EXAMPLES.md            # Example conversions
      scripts/               # Helper scripts
    upload-udacity-quiz/
      SKILL.md               # Quiz upload skill definition
      references/            # Studio quiz UI mapping
    upload-udacity-lecture-resources/
      SKILL.md               # Lecture resources upload skill definition
      references/            # Studio text atom mapping, lecture page URLs
    update-udacity-lesson-scope/
      SKILL.md               # Lesson scope update skill definition
      references/            # Studio scope UI mapping, lesson objectives data
  README.md                  # This file
  CHANGELOG.md               # Version history
```
