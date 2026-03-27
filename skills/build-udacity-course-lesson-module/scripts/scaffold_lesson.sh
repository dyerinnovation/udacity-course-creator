#!/bin/bash
#
# scaffold_lesson.sh - Create directory structure for a new Udacity module
#
# Usage:
#   scaffold_lesson.sh <module-folder-name>                  # Odd module (3 lectures + 1 quiz)
#   scaffold_lesson.sh <module-folder-name> --case-study     # Case study (2 lectures, no quiz)
#
# Examples:
#   scaffold_lesson.sh module-1-introduction-to-root-cause-analysis
#   scaffold_lesson.sh module-19-case-study-latency --case-study
#
# Creates the standard module lecture folder structure:
#   <module-folder-name>/lectures/{README.md, lecture-N-placeholder/, [quiz-placeholder.md]}
#
# Each lecture folder contains 3 placeholder files:
#   lecture-N-placeholder-overview.md
#   lecture-N-placeholder-script.md
#   lecture-N-placeholder-slide-visual-recommendation.md
#

set -e

# ── Parse Arguments ──────────────────────────────────────────────────────

CASE_STUDY=false

if [ -z "$1" ]; then
    echo "Usage: scaffold_lesson.sh <module-folder-name> [--case-study]"
    echo ""
    echo "Options:"
    echo "  --case-study    Create case study structure (2 lectures, no quiz)"
    echo ""
    echo "Examples:"
    echo "  scaffold_lesson.sh module-1-introduction-to-root-cause-analysis"
    echo "  scaffold_lesson.sh module-19-case-study-latency --case-study"
    exit 1
fi

MODULE_DIR="$1"

# Check for --case-study flag in any argument position
for arg in "$@"; do
    if [ "$arg" = "--case-study" ]; then
        CASE_STUDY=true
    fi
done

# ── Determine Structure ──────────────────────────────────────────────────

if [ "$CASE_STUDY" = true ]; then
    LECTURE_COUNT=2
    MODULE_TYPE="Case Study"
else
    LECTURE_COUNT=3
    MODULE_TYPE="Odd (Lecture)"
fi

LECTURES_DIR="${MODULE_DIR}/lectures"

echo "Creating module structure for: ${MODULE_DIR}"
echo "  Type: ${MODULE_TYPE}"
echo "  Lectures: ${LECTURE_COUNT}"
if [ "$CASE_STUDY" = false ]; then
    echo "  Quiz: Yes"
else
    echo "  Quiz: No"
fi
echo ""

# ── Create Directory Structure ───────────────────────────────────────────

mkdir -p "${LECTURES_DIR}"

# Create lecture folders (folder-per-lecture with 3 files each)
for i in $(seq 1 $LECTURE_COUNT); do
    LECTURE_SLUG="lecture-${i}-placeholder"
    mkdir -p "${LECTURES_DIR}/${LECTURE_SLUG}"
done

# ── Create Placeholder Files ─────────────────────────────────────────────

# Module README
cat > "${LECTURES_DIR}/README.md" << 'EOF'
# Module [N]: [Module Title]

## Overview

- **Module**: [N] - [Module Title]
- **Type**: [Lecture | Case Study]
- **Lectures**: [N]
- **Quiz**: [Yes | No]
- **Skills**: [4.X.X, 4.X.X]

[Description placeholder]

## Lectures

[Lecture listing placeholder]

## Additional Resources

[Resources placeholder]
EOF

# Lecture folders with 3 files each
for i in $(seq 1 $LECTURE_COUNT); do
    LECTURE_SLUG="lecture-${i}-placeholder"
    LECTURE_DIR="${LECTURES_DIR}/${LECTURE_SLUG}"

    # Overview file
    cat > "${LECTURE_DIR}/${LECTURE_SLUG}-overview.md" << EOF
# Module [N] — Lecture ${i}: [Lecture Title]

## Lecture Overview
- Duration: ~5 minutes
- Word Count Target: 500-700 words
- Skills Covered: [4.X.X]

---

## Learning Objectives

At the end of this module, a student will be able to:

- [Outcome placeholder]

---

## Key Concepts for Quiz
- [Concept placeholder]

---

## Additional Resources
- [Resource placeholder]
EOF

    # Script file
    cat > "${LECTURE_DIR}/${LECTURE_SLUG}-script.md" << EOF
# Module [N] — Lecture ${i}: [Lecture Title] — Script

## SLIDE 1: Title Slide
[Opening narration placeholder.]
[One sentence per line.]

---
EOF

    # Visual recommendation file
    cat > "${LECTURE_DIR}/${LECTURE_SLUG}-slide-visual-recommendation.md" << EOF
# Module [N] — Lecture ${i}: [Lecture Title] — Slide Visual Recommendations

## SLIDE 1: Title Slide
**Visual:**
[Title and imagery placeholder]

---
EOF
done

# Quiz file at lectures/ root (odd modules only)
if [ "$CASE_STUDY" = false ]; then
    cat > "${LECTURES_DIR}/quiz-placeholder.md" << 'EOF'
# Module [N] Quiz: [Quiz Title]

---

## QUESTION 1

Type: Radio

Question: "[Question placeholder]"

Answer 1: "[Answer placeholder]"
Correct: True
Feedback: "[Feedback placeholder]"

Answer 2: "[Answer placeholder]"
Correct: False
Feedback: "[Feedback placeholder]"
EOF
fi

# ── Print Results ────────────────────────────────────────────────────────

echo "Created:"
find "${LECTURES_DIR}" -type f | sort | while read f; do
    echo "  $f"
done

echo ""
echo "Directories:"
echo "  ${LECTURES_DIR}/                     (lecture folders and README)"
for i in $(seq 1 $LECTURE_COUNT); do
    echo "  ${LECTURES_DIR}/lecture-${i}-placeholder/  (3 lecture files)"
done

echo ""
echo "Next steps:"
echo "  1. Rename lecture-N-placeholder/ folders with descriptive slugs"
echo "  2. Rename the 3 files inside each folder to match the folder slug"
if [ "$CASE_STUDY" = false ]; then
    echo "  3. Rename quiz-placeholder.md with a descriptive slug"
    echo "  4. Fill in files following the templates in references/lecture-file-templates.md"
    echo "  5. Follow the writing guide in references/lecture-script-guidelines.md"
else
    echo "  3. Fill in files following the templates in references/lecture-file-templates.md"
    echo "  4. Follow the writing guide in references/lecture-script-guidelines.md"
fi
