# Demo Pattern Reference

## Directory Structure

Every demo follows this structure inside a module folder in the solution repo:

```
module-X-descriptive-name/
  demos/
    demo-N-slug/                        # e.g., demo-1-filtering-cloudwatch-logs
      README.md                         # Overview, objectives, AWS resources, links
      demo-N-slug-recording-script.md   # Inline-style recording script
      demo-N-slug-infrastructure-build-scripts/
        deploy-demo-N-slug.sh           # Self-contained deployment + traffic generation
        cleanup-demo-N-slug.sh          # Idempotent teardown
        templates/                      # CloudFormation/SAM YAML (if needed)
      demo_code/                        # Only if demo involves live coding
        before/                         # Code state at start of demo
        after/                          # Code state after demo modifications
```

## Naming Conventions

- **Module folders**: kebab-case (e.g., `module-4-navigating-cloudwatch-logs`)
- **Demo folders**: `demo-N-slug` (e.g., `demo-1-filtering-cloudwatch-logs`)
- **AWS resource prefixes**: `shopfast-demo-` for all demo resources
- **Stack names**: `shopfast-demo-moduleX` (e.g., `shopfast-demo-module4`)
- **SAM buckets**: `shopfast-sam-demo-${ACCOUNT_ID}`
- **Lambda prefixes**: `demo-` (e.g., `demo-order-service`)

## Structure Rules

1. **No student-facing content** — demos are instructor-only (no starter/, no student zips)
2. **Single recording script** — `demo-N-slug-recording-script.md` at the demo root level
3. **Self-contained deploy** — inline all utilities in deploy.sh, no `_shared/` references
4. **Every demo has deploy AND cleanup** — lab environments persist across the course
5. **demo_code/ is optional** — only needed when the demo involves modifying or writing code
6. **templates/ is optional** — only needed if deploy.sh references external CloudFormation files (prefer inline in deploy.sh)

## File Relationships

```
demo-N-slug/
  README.md
    ├── References: demo-N-slug-infrastructure-build-scripts/deploy-demo-N-slug.sh (for setup)
    ├── References: demo-N-slug-infrastructure-build-scripts/cleanup-demo-N-slug.sh (for teardown)
    └── Links to: paired exercise (if applicable)

  demo-N-slug-recording-script.md
    ├── References: demo-N-slug-infrastructure-build-scripts/deploy-demo-N-slug.sh (deploy walkthrough section)
    ├── References: demo_code/ (if live coding)
    └── Ends with: Post-Recording Cleanup section

  demo-N-slug-infrastructure-build-scripts/deploy-demo-N-slug.sh
    ├── May reference: templates/ (if external templates exist)
    └── Generates: traffic/data for the demo

  demo-N-slug-infrastructure-build-scripts/cleanup-demo-N-slug.sh
    └── Removes: everything created by deploy.sh + demo resources
```

## Differences from Exercise Pattern

| Aspect | Exercise | Demo |
|--------|----------|------|
| Student content | starter/ with README, scripts, zip | None |
| Resource prefix | `shopfast-exercise-` | `shopfast-demo-` |
| Stack name | `shopfast-exercise-moduleX` | `shopfast-demo-moduleX` |
| Duration | 30-45 min (student), ~10 min (recording) | ~5 min |
| Recording scripts | pre_recording_setup.md + detailed_script.md + cli_commands.md | demo-N-slug-recording-script.md only |
| Intro pattern | "In this exercise you were tasked with..." | "In this demo, we'll..." |
| verify_environment.sh | Yes (instructor-only) | No (deploy.sh is sufficient) |
| Code changes | TODO-scaffolded in deploy | before/after in demo_code/ |
