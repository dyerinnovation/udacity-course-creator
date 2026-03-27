# Changelog

## [1.4.0] - 2026-03-15

### Added
- `update-udacity-lesson-scope` skill: Update lesson scope fields (objectives, duration, summary) in Udacity Studio via Playwright browser automation. Supports dynamic objective slot management, numeric duration input, character-limited summary, and explicit save verification.
- Module objectives step added to `build-udacity-course-demo` and `build-udacity-course-exercise` skills

## [1.3.0] - 2026-03-15

### Added
- `upload-udacity-lecture-resources` skill: Upload Exam Tips and Additional Resources to Udacity Studio lecture pages as Text atoms via Playwright browser automation. Supports Markdown-mode Lexical editor with `fill()` pattern.

### Changed
- `build-udacity-course-lesson-module` skill: Updated from 3 files to 4 files per lecture folder (added `studio-resources.md` for Exam Tips and Additional Resources)

## [1.1.0] - 2026-02-27

### Added
- `build-udacity-course-lesson-module` skill (renamed from `build-udacity-course-lesson`): Slide-based lecture scripts, quiz files, module READMEs with AWS resource links. 8-step workflow covering concept-focused lectures (500-700 words, ~5 min), Udacity quiz format, and cross-referencing with Course_Lessons.md.

## [1.0.0] - 2026-02-26

### Added
- `build-udacity-course-exercise` skill: Console-first exercise folders with SAM deploy, inline recording scripts, CLI reference
- `build-udacity-course-demo` skill: Demo folders with inline recording scripts, deploy/cleanup infrastructure, old-format conversion
- `create-udacity-slides` skill: Module markdown to Udacity-branded PowerPoint presentations
- Claude Code plugin packaging with .claude-plugin/plugin.json manifest
