# Exercise Pattern Reference

## Directory Structure

Every exercise follows this flat structure inside a module folder in the solution repo:

```
module-X-descriptive-name/
  exercise/                          # Singular, not plural
    README.md                        # Brief overview (~10 lines) pointing to starter/ and solution/
    starter/                         # Student-facing files
      README.md                      # Console-first instructions with CLI in <details> sections
      student-[slug]-scripts.zip     # Student download: README.md + scripts/ (for Cloud9 upload)
      scripts/
        deploy.sh                    # SAM/CloudFormation deployment + traffic generation
        cleanup.sh                   # Comprehensive teardown (stack + student-created resources)
    solution/                        # Instructor/recording files
      README.md                      # Brief reference doc pointing to bash_scripts/ and instructor_guides/
      bash_scripts/
        deploy.sh                    # Identical to starter/scripts/deploy.sh
        cleanup.sh                   # Identical to starter/scripts/cleanup.sh
        verify_environment.sh        # Pre-recording setup and verification (instructor-only)
      instructor_guides/
        pre_recording_setup.md       # Pre-recording environment setup checklist
        detailed_script.md           # Recording script in inline style
        cli_commands.md              # CLI reference grouped by exercise task
```

## Naming Conventions

- **Module folders**: kebab-case (e.g., `module-12-setting-up-cloudwatch-alarms-with-sns-notifications`)
- **AWS resource prefixes**: `shopfast-` for application resources
- **Exercise Lambda prefixes**: `ex-` (e.g., `ex-notification-order-service`)
- **Stack names**: `shopfast-exercise-moduleX` (e.g., `shopfast-exercise-module12`)
- **SAM buckets**: `shopfast-sam-exercise-${ACCOUNT_ID}`
- **SNS topic pattern**: `shopfast-alerts-{severity}` (critical/warning/info)
- **Alarm names**: `ShopFast-{AlarmName}` (e.g., `ShopFast-HighErrorRate`)

## Structure Rules

1. **Singular `exercise/`** — NOT `exercises/`
2. **No concept nesting** — flat structure, no `concept1-foo/` subdirectories
3. **`starter/` and `solution/` are siblings** inside `exercise/`
4. **deploy.sh and cleanup.sh are identical** between starter/scripts/ and solution/bash_scripts/
5. **Every exercise has deploy AND cleanup** — lab environments persist across the course
6. **verify_environment.sh is instructor-only** — lives in solution/bash_scripts/ only, NOT in starter/scripts/

## File Relationships

```
exercise/README.md
  └── Points to: starter/ and solution/

starter/README.md
  ├── References: scripts/deploy.sh (for setup)
  ├── References: scripts/cleanup.sh (for teardown)
  └── Tasks mirror: solution/instructor_guides/cli_commands.md (task grouping)

starter/student-[slug]-scripts.zip
  ├── Contains: README.md (copy of starter/README.md)
  └── Contains: scripts/deploy.sh + cleanup.sh (copies of starter/scripts/)

solution/README.md
  ├── Points to: bash_scripts/ (deploy, cleanup, and verify scripts)
  └── Points to: instructor_guides/ (recording materials)

solution/bash_scripts/verify_environment.sh
  ├── Run after: ../../starter/scripts/deploy.sh
  ├── Verifies: CloudFormation stack, Lambda, SQS queue
  ├── Creates: exercise-specific resources (SNS topics, subscriptions)
  └── Generates: baseline traffic and smoke tests

solution/instructor_guides/pre_recording_setup.md
  ├── References: ../../starter/scripts/deploy.sh (for deployment)
  ├── References: ../bash_scripts/verify_environment.sh (for verification)
  └── Points to: detailed_script.md (for recording)

solution/instructor_guides/detailed_script.md
  └── References: pre_recording_setup.md (pre-recording checklist)

solution/instructor_guides/cli_commands.md
  └── Groups match: ../../starter/README.md tasks
```
