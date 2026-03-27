#!/bin/bash
#
# scaffold_demo.sh - Create directory structure for a new Udacity demo
#
# Usage: scaffold_demo.sh <module-folder-name> <demo-slug>
# Example: scaffold_demo.sh module-4-navigating-cloudwatch-logs filtering-cloudwatch-logs
#
# Creates the standard demo folder structure:
#   <module-folder-name>/demos/demo-1-<demo-slug>/{README.md, demo-N-slug-recording-script.md, demo-N-slug-infrastructure-build-scripts/, demo_code/}
#

set -e

if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: scaffold_demo.sh <module-folder-name> <demo-slug>"
    echo "Example: scaffold_demo.sh module-4-navigating-cloudwatch-logs filtering-cloudwatch-logs"
    exit 1
fi

MODULE_DIR="$1"
DEMO_SLUG="$2"

# Determine demo number by counting existing demos
DEMO_NUM=1
if [ -d "${MODULE_DIR}/demos" ]; then
    EXISTING=$(ls -d "${MODULE_DIR}/demos/demo-"* 2>/dev/null | wc -l | tr -d ' ')
    DEMO_NUM=$((EXISTING + 1))
fi

DEMO_DIR="${MODULE_DIR}/demos/demo-${DEMO_NUM}-${DEMO_SLUG}"

echo "Creating demo structure for: ${DEMO_DIR}"

# Create directory structure
INFRA_DIR="${DEMO_DIR}/demo-${DEMO_NUM}-${DEMO_SLUG}-infrastructure-build-scripts"
mkdir -p "${INFRA_DIR}"
mkdir -p "${DEMO_DIR}/demo_code/before"
mkdir -p "${DEMO_DIR}/demo_code/after"

# Create placeholder files
touch "${DEMO_DIR}/README.md"
touch "${DEMO_DIR}/demo-${DEMO_NUM}-${DEMO_SLUG}-recording-script.md"
touch "${INFRA_DIR}/deploy-demo-${DEMO_NUM}-${DEMO_SLUG}.sh"
touch "${INFRA_DIR}/cleanup-demo-${DEMO_NUM}-${DEMO_SLUG}.sh"

# Make scripts executable
chmod +x "${INFRA_DIR}/deploy-demo-${DEMO_NUM}-${DEMO_SLUG}.sh"
chmod +x "${INFRA_DIR}/cleanup-demo-${DEMO_NUM}-${DEMO_SLUG}.sh"

echo ""
echo "Created:"
find "${DEMO_DIR}" -type f | sort | while read f; do
    echo "  $f"
done
echo ""
echo "Directories (for optional content):"
echo "  ${INFRA_DIR}/   (deploy/cleanup scripts, CloudFormation/SAM YAML if needed)"
echo "  ${DEMO_DIR}/demo_code/before/            (code state at start of demo)"
echo "  ${DEMO_DIR}/demo_code/after/             (code state after demo modifications)"
echo ""
echo "Next: Fill in the files following the templates in references/demo-file-templates.md"
