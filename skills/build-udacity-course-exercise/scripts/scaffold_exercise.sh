#!/bin/bash
#
# scaffold_exercise.sh - Create directory structure for a new Udacity exercise
#
# Usage: scaffold_exercise.sh <module-folder-name>
# Example: scaffold_exercise.sh module-12-setting-up-cloudwatch-alarms-with-sns-notifications
#
# Creates the standard exercise folder structure:
#   <module-folder-name>/exercise/{README.md, starter/{README.md, scripts/}, solution/{README.md, bash_scripts/, instructor_guides/}}
#

set -e

if [ -z "$1" ]; then
    echo "Usage: scaffold_exercise.sh <module-folder-name>"
    echo "Example: scaffold_exercise.sh module-12-setting-up-cloudwatch-alarms-with-sns-notifications"
    exit 1
fi

MODULE_DIR="$1"

echo "Creating exercise structure for: ${MODULE_DIR}"

# Create directory structure
mkdir -p "${MODULE_DIR}/exercise/starter/scripts"
mkdir -p "${MODULE_DIR}/exercise/solution/bash_scripts"
mkdir -p "${MODULE_DIR}/exercise/solution/instructor_guides"

# Create placeholder files
touch "${MODULE_DIR}/exercise/README.md"
touch "${MODULE_DIR}/exercise/starter/README.md"
touch "${MODULE_DIR}/exercise/starter/scripts/deploy.sh"
touch "${MODULE_DIR}/exercise/starter/scripts/cleanup.sh"
touch "${MODULE_DIR}/exercise/solution/README.md"
touch "${MODULE_DIR}/exercise/solution/bash_scripts/deploy.sh"
touch "${MODULE_DIR}/exercise/solution/bash_scripts/cleanup.sh"
touch "${MODULE_DIR}/exercise/solution/bash_scripts/verify_environment.sh"
touch "${MODULE_DIR}/exercise/solution/instructor_guides/pre_recording_setup.md"
touch "${MODULE_DIR}/exercise/solution/instructor_guides/detailed_script.md"
touch "${MODULE_DIR}/exercise/solution/instructor_guides/cli_commands.md"

# Make scripts executable
chmod +x "${MODULE_DIR}/exercise/starter/scripts/deploy.sh"
chmod +x "${MODULE_DIR}/exercise/starter/scripts/cleanup.sh"
chmod +x "${MODULE_DIR}/exercise/solution/bash_scripts/deploy.sh"
chmod +x "${MODULE_DIR}/exercise/solution/bash_scripts/cleanup.sh"
chmod +x "${MODULE_DIR}/exercise/solution/bash_scripts/verify_environment.sh"

echo ""
echo "Created:"
find "${MODULE_DIR}" -type f | sort | while read f; do
    echo "  $f"
done
echo ""
echo "Next: Fill in the files following the templates in references/file-templates.md"
echo "Note: The student zip (student-*-scripts.zip) is created by the skill after all files are written (Step 10)."
