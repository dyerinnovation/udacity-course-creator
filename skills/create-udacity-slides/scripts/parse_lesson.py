#!/usr/bin/env python3
"""
Parse module/lesson markdown files into structured slide data.

Extracts slide content, visual descriptions, and speaker notes
from Udacity module (or lesson) markdown format.

Usage:
    python parse_lesson.py <markdown_path> [--output <json_path>]
"""

import argparse
import json
import re
import sys
from pathlib import Path
from dataclasses import dataclass, asdict
from typing import Optional


@dataclass
class SlideContent:
    """Represents a single slide's content."""
    slide_number: int
    title: str
    visual_description: str
    speaker_notes: str
    suggested_layout: str


@dataclass
class LessonMetadata:
    """Module/Lesson header information."""
    lesson_number: int  # module number (kept as lesson_number for API compatibility)
    lecture_number: int
    title: str
    duration: Optional[str] = None
    word_count_target: Optional[str] = None
    skills_covered: Optional[str] = None


@dataclass
class ParsedLesson:
    """Complete parsed lesson structure."""
    metadata: LessonMetadata
    slides: list[SlideContent]
    summary: list[str]
    quiz_concepts: list[str]


def determine_layout(visual_description: str) -> str:
    """Determine the best slide layout based on visual description."""
    visual_lower = visual_description.lower()

    # Title slide indicators
    if any(x in visual_lower for x in ['title slide', 'course title', 'centered on screen', 'dark blue gradient']):
        return 'TITLE'

    # Two-column/comparison indicators
    if any(x in visual_lower for x in ['split-screen', 'comparison', 'left side', 'right side', 'two column']):
        return 'TWO_COLUMN'

    # Three-column/pillar indicators
    if any(x in visual_lower for x in ['three pillars', 'three vertical', 'three column', 'triple']):
        return 'THREE_COLUMN'

    # Diagram indicators (use title-only layout with large visual area)
    if any(x in visual_lower for x in ['diagram', 'workflow', 'circular', 'architecture', 'flowchart', 'illustration']):
        return 'TITLE_ONLY'

    # Default to title and body for bullet/text content
    return 'TITLE_AND_BODY'


def parse_metadata(content: str) -> LessonMetadata:
    """Extract lesson metadata from the header."""
    # Extract module/lesson and lecture numbers from title (supports both "Module" and "Lesson")
    title_match = re.search(r'#\s*(?:Module|Lesson)\s*(\d+)\s*[—–-]\s*Lecture\s*(\d+):\s*(.+)', content)
    if title_match:
        lesson_num = int(title_match.group(1))
        lecture_num = int(title_match.group(2))
        title = title_match.group(3).strip()
    else:
        # Fallback parsing
        lesson_num = 0
        lecture_num = 0
        title_match = re.search(r'#\s*(.+)', content)
        title = title_match.group(1).strip() if title_match else "Untitled"

    # Extract overview items
    duration = None
    word_count = None
    skills = None

    duration_match = re.search(r'Duration:\s*(.+)', content)
    if duration_match:
        duration = duration_match.group(1).strip()

    word_match = re.search(r'Word Count.*?:\s*(.+)', content)
    if word_match:
        word_count = word_match.group(1).strip()

    skills_match = re.search(r'Skills Covered:\s*(.+)', content)
    if skills_match:
        skills = skills_match.group(1).strip()

    return LessonMetadata(
        lesson_number=lesson_num,
        lecture_number=lecture_num,
        title=title,
        duration=duration,
        word_count_target=word_count,
        skills_covered=skills
    )


def parse_slides(content: str) -> list[SlideContent]:
    """Extract all slide sections from the markdown."""
    slides = []

    # Find all SLIDE sections
    slide_pattern = r'##\s*SLIDE\s*(\d+):\s*(.+?)(?=\n)(.*?)(?=##\s*SLIDE|\n##\s*SUMMARY|$)'
    matches = re.findall(slide_pattern, content, re.DOTALL | re.IGNORECASE)

    for match in matches:
        slide_num = int(match[0])
        title = match[1].strip()
        slide_content = match[2]

        # Extract Visual description
        visual_match = re.search(r'\*\*Visual:\*\*\s*(.+?)(?=\*\*Script:|$)', slide_content, re.DOTALL)
        visual = visual_match.group(1).strip() if visual_match else ""

        # Extract Script (speaker notes)
        script_match = re.search(r'\*\*Script:\*\*\s*(.+?)(?=---|$)', slide_content, re.DOTALL)
        script = script_match.group(1).strip() if script_match else ""

        # Determine layout
        layout = determine_layout(visual)

        slides.append(SlideContent(
            slide_number=slide_num,
            title=title,
            visual_description=visual,
            speaker_notes=script,
            suggested_layout=layout
        ))

    return slides


def parse_summary(content: str) -> list[str]:
    """Extract summary bullet points."""
    summary_items = []

    summary_match = re.search(r'##\s*SUMMARY\s*(.+?)(?=##|$)', content, re.DOTALL | re.IGNORECASE)
    if summary_match:
        summary_content = summary_match.group(1)
        # Find all bullet points (- or *)
        bullets = re.findall(r'[-*]\s+(.+?)(?=\n[-*]|\n\n|$)', summary_content, re.DOTALL)
        summary_items = [b.strip().replace('\n', ' ') for b in bullets]

    return summary_items


def parse_quiz_concepts(content: str) -> list[str]:
    """Extract quiz concept list."""
    concepts = []

    concepts_match = re.search(r'##\s*Key Concepts.*?Quiz\s*(.+?)(?=##|$)', content, re.DOTALL | re.IGNORECASE)
    if concepts_match:
        concepts_content = concepts_match.group(1)
        bullets = re.findall(r'[-*]\s+(.+?)(?=\n[-*]|\n\n|$)', concepts_content, re.DOTALL)
        concepts = [b.strip() for b in bullets]

    return concepts


def parse_lesson(markdown_path: str) -> ParsedLesson:
    """Main function to parse a complete lesson markdown file."""
    content = Path(markdown_path).read_text(encoding='utf-8')

    metadata = parse_metadata(content)
    slides = parse_slides(content)
    summary = parse_summary(content)
    quiz_concepts = parse_quiz_concepts(content)

    return ParsedLesson(
        metadata=metadata,
        slides=slides,
        summary=summary,
        quiz_concepts=quiz_concepts
    )


def to_dict(parsed: ParsedLesson) -> dict:
    """Convert ParsedLesson to dictionary for JSON serialization."""
    return {
        'metadata': asdict(parsed.metadata),
        'slides': [asdict(s) for s in parsed.slides],
        'summary': parsed.summary,
        'quiz_concepts': parsed.quiz_concepts,
        'slide_count': len(parsed.slides),
        'has_summary': len(parsed.summary) > 0
    }


def main():
    parser = argparse.ArgumentParser(description='Parse module/lesson markdown into structured slide data')
    parser.add_argument('markdown_path', help='Path to the module/lesson markdown file')
    parser.add_argument('--output', '-o', help='Output JSON file path', default=None)

    args = parser.parse_args()

    md_path = Path(args.markdown_path)
    if not md_path.exists():
        print(f"Error: File not found: {md_path}", file=sys.stderr)
        sys.exit(1)

    print(f"Parsing module: {md_path}")

    parsed = parse_lesson(str(md_path))
    result = to_dict(parsed)

    if args.output:
        output_path = Path(args.output)
        with open(output_path, 'w') as f:
            json.dump(result, f, indent=2)
        print(f"JSON saved to: {output_path}")
    else:
        print("\n--- Parsed Module Structure ---")
        print(json.dumps(result, indent=2))

    # Summary
    print(f"\n--- Parse Summary ---")
    print(f"Module: {parsed.metadata.lesson_number}, Lecture: {parsed.metadata.lecture_number}")
    print(f"Title: {parsed.metadata.title}")
    print(f"Slides: {len(parsed.slides)}")
    print(f"Summary points: {len(parsed.summary)}")
    print(f"Quiz concepts: {len(parsed.quiz_concepts)}")

    for slide in parsed.slides:
        print(f"  Slide {slide.slide_number}: {slide.title} [{slide.suggested_layout}]")

    return result


if __name__ == '__main__':
    main()
