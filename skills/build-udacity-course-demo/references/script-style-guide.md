# Script Style Guide (Demos)

## Overview

The `demo-N-slug-recording-script.md` file is a recording script for Udacity demo videos (where `N` is the demo number and `slug` is the demo's short name). It guides the instructor through the demonstration while recording their screen.

## Three Core Rules

### Rule 1: Inline Actions

Actions flow naturally with narration. **Never** use "Say:"/"Actions:" blocks.

**WRONG (old format):**
```
**Say:**
> "Navigate to CloudWatch and find the log group."

**Actions:**
1. Search for CloudWatch in the console
2. Click Log groups in the sidebar
3. Click on the log group
```

**RIGHT (inline format):**
```
- Now let's take a look at our logs in CloudWatch.
- I'll search for CloudWatch in the console *show_searching*
- And click **Log groups** in the left sidebar
  - Here's our log group — I'll click into it to see the streams
```

### Rule 2: HOW not WHY

Walk through the steps. Assume the student knows the concepts from lectures. Don't re-explain.

**WRONG:**
```
SNS stands for Simple Notification Service. It's a fully managed pub/sub
messaging service that enables you to decouple microservices. Topics are
logical access points that act as communication channels...
```

**RIGHT:**
```
- First, let's create our SNS topics — one for each severity level.
- I'll navigate to SNS in the console
- Click **Topics** in the sidebar, then **Create topic**
```

Brief context is fine when it connects steps: "We need three topics because we'll route critical vs warning alerts differently." But don't lecture.

### Rule 3: Writing Style

- **One thought per line**: Every sentence gets its own bullet (`-`). Never write a paragraph as a single long line. Sub-points use indented bullets (`  -`).
- **First person**: "I'll click", "I'll type", "we'll navigate"
- **`-` bullets for actions and narration**, indented `-` for sub-steps and details
- **Visual cues**: `*show_searching*` for screen directions
- **Inline backticks** for exact values: `shopfast-demo-order-service`, `ShopFast-HighErrorRate`
- **Bold** for UI elements: **Create topic**, **Select metric**, **Alarms**
- **Prose for navigation**: Describe navigation steps as spoken actions, not breadcrumb paths. Write "I'll click **Logs** and then **Log groups**" instead of "**Logs** > **Log groups**". The `>` separator doesn't translate to spoken narration — the instructor is reading this script aloud.
- **Dropdown callouts**: Explicitly mention when interacting with a dropdown control. Write "I'll click the **Datapoints to alarm** dropdown and set it to `2` out of `2`" instead of just listing the value.
- **Timestamped headers**: `### [M:SS] Section Title`
- **Conversational tone**: Natural, not scripted-sounding

**WRONG (long single line):**
```
Alright, let's look at how CloudWatch Logs works — we'll filter log groups, search for specific error patterns, and use Logs Insights to run a query that counts errors by type. I'll walk through everything in the Console.
```

**RIGHT (one thought per bullet):**
```
- Alright, let's look at how CloudWatch Logs works.
- We'll filter log groups, search for specific error patterns, and run a Logs Insights query.
- I'll walk through everything in the Console.
```

## Canonical Example

From a demo introduction + first section:

```
### [0:00] Introduction

- In this demo, we'll explore CloudWatch Logs for our ShopFast application.
  - Filtering log groups to find our function's logs
  - Searching log streams for specific error patterns
  - Running a Logs Insights query to count errors by type
- I'll walk through everything in the Console.

---

### [0:20] Deploy Demo Environment

- Before we start, let's deploy our demo environment.
- I already have my **Cloud9** set up, so I'll run the deploy script: `bash ./demo-N-slug-infrastructure-build-scripts/deploy-demo-N-slug.sh`
- While that runs, here's what it sets up:
  - A Lambda function that simulates our order processing service
  - Some sample invocations to generate log data
- I'll pause here and come back once it's finished.

*[cut/pause]*

- And we're back — the deployment is complete.
  - We can see our Lambda function is active and we have log data to work with.

---

### [0:50] Section 1: Filter Log Groups

- Let's start by finding our function's logs.
- I'll navigate to **CloudWatch** in the AWS Console *show_searching*
- Click **Log groups** in the left sidebar
  - We can see several log groups here — let's filter for our function.
- I'll type `shopfast` in the filter box
  - There it is — `/aws/lambda/demo-order-service`
- I'll click into it to see the log streams
```

**Style characteristics demonstrated:**
- One thought per bullet — no long paragraph lines
- `-` bullets for main narration and actions
- Indented `-` for sub-steps and additional detail
- First person throughout ("I'll", "Let's", "We'll")
- `*show_searching*` is a visual cue for the presenter
- Brief context but no lecturing
- Backticks for exact values to type
- Bold for UI elements to click

## Script File Structure

```markdown
# Demo: Title - Detailed Script

**Duration**: ~X min | **Module**: N | **Demo**: M

---

## Script

### [0:00] Introduction

- In this demo, we'll [brief description of what we'll demonstrate].
  - [Specific thing 1]
  - [Specific thing 2]
  - [Specific thing 3]
- I'll walk through everything in the Console.

---

### [0:20] Deploy Demo Environment

- Before we start, let's deploy our demo environment.
  - [Brief Cloud9 + deploy walkthrough]
  - [Note what resources get created]

---

### [M:SS] Section Title

- Inline walkthrough content following the rules above.
  - Sub-steps use indented bullets.

---

### [M:SS] Next Section

- More content...

---

### [M:SS] Wrap-Up

- Brief recap of what was demonstrated.
  - Key takeaway 1
  - Key takeaway 2
- Include navigation instructions for each review step:
  - "Navigate to **[Service]** to see [what to verify]"

---

## Post-Recording Cleanup

\`\`\`bash
cd demo-N-slug-infrastructure-build-scripts
./cleanup-demo-N-slug.sh
\`\`\`
```

**Important structural rules:**
- Start directly with the Script sections — no "Pre-Recording" boilerplate
- End with Post-Recording Cleanup
- Duration estimate in the header (~5 min target)
- Timestamps are approximate — they help the presenter pace the recording

## Deploy Environment Pattern

Every recording script includes a deploy section after the introduction. Follow this pattern:

```
### [0:20] Deploy Demo Environment

- Before we start, let's deploy our demo environment.
- I already have my **Cloud9** set up, so I'll run the deploy script: `bash ./demo-N-slug-infrastructure-build-scripts/deploy-demo-N-slug.sh`
- While that runs, here's what it sets up:
  - [Bullet list of what the deploy script creates]
  - [e.g., "A Lambda function for our order processing service"]
  - [e.g., "Sample invocations to generate log data"]
- I'll pause here and come back once it's finished.

*[cut/pause]*

- And we're back — the deployment is complete.
  - [Brief review of what was deployed, confirming key resources]
```

Vary the opening transition ("Before we start...", "First, let's get our environment set up...", "Let's deploy our demo environment...") across demos, but always include:
1. The Cloud9 + deploy script command
2. A bullet list of what the script does
3. A pause for the script to run
4. A return confirming the deployment

## Video Feedback Rules

Four rules from solution video review. Apply these alongside the three core rules above.

### Rule 4: Clear Intro

Start with a 1-2 sentence summary of what we'll demonstrate. Jump right into the action.

**WRONG:**
```
Welcome to the demo for Module 4. In this demo, we're going to explore
CloudWatch Logs and learn about how to filter, search, and query your
application logs using the various tools available in the CloudWatch
console interface.
```

**RIGHT:**
```
- In this demo, we'll explore CloudWatch Logs for our ShopFast application.
  - Filtering log groups to find our function's logs
  - Searching log streams for specific error patterns
  - Running a Logs Insights query to count errors by type
- I'll walk through everything in the Console.
```

### Rule 5: Balanced Explanations

Explain clearly without over-explaining. Brief context connecting steps is good, but don't lecture.

**WRONG (over-explains):**
```
CloudWatch Logs Insights is a purpose-built query language that lets you
interactively search and analyze log data. It uses a pipe-delimited
syntax where each command processes the output of the previous command,
similar to Unix pipes...
```

**RIGHT (balanced, bulleted):**
```
- Now let's use Logs Insights to dig deeper.
  - It lets us run queries across all our log streams at once.
- I'll click **Logs Insights** in the left sidebar
```

### Rule 6: Casual Tone from Start

Be conversational from the very first words. Write like you're talking to a colleague.

**WRONG (stiff):**
```
In this demonstration, we will examine the CloudWatch Logs service and
explore its capabilities for log analysis and troubleshooting.
```

**RIGHT (casual, bulleted):**
```
- Alright, let's dive into CloudWatch Logs.
- We'll find our function's logs, search for errors, and run a quick Insights query.
- I'll walk through everything in the Console.
```

### Rule 7: Self-Contained

Never reference other demos, exercises, or lessons. Each demo recording stands alone.

**WRONG:**
```
Just like we saw in the last demo, I'll start by navigating to CloudWatch.
```

**WRONG:**
```
You'll get to practice this yourself in the exercise that follows.
```

**RIGHT:**
```
- I'll start by navigating to CloudWatch.
```

---

## Descriptive Code References

When introducing a code block, describe what the code does — never use vague references.

**WRONG:**
- I'll paste in this query:
- I'll run this command:

**RIGHT:**
- I'll run a query to count errors by type:
- I'll paste in a Logs Insights query that filters messages by ERROR:

**For queries pasted in the Console:**
- I'll paste in the query and explain each step:

**For CLI commands:**
- I'll paste in the command to invoke the function 10 times:

Every code block needs a prose lead-in that tells the viewer what the code accomplishes before they see it.

---

## Incremental Code Changes

When demos involve modifying code (live coding), show changes piece by piece rather than bulk paste:

**WRONG:**
```
- I'll select all the code and replace it with the updated version.
[Full code block]
```

**RIGHT:**
```
- First, let's add the import we need at the top.
  - I'll add `import boto3` right after the existing imports.
- Now let's update the handler function.
  - I'll add the DynamoDB client initialization.
[Small code snippet]
- And finally, let's add the error handling.
[Small code snippet]
```

Walk through each change, explain what it does, then move on to the next change.

---

## Handling CLI-Only Steps

Some operations (like batch Lambda invocations for testing) have no good Console equivalent. For these:

```
- I'll invoke our Lambda function 10 times with an error payload.
  - For batch invocations like this, the CLI is the way to go.

\`\`\`bash
for i in {1..10}; do
  aws lambda invoke \
    --function-name demo-order-service \
    --payload '{"trigger_error": true}' \
    --cli-binary-format raw-in-base64-out \
    response.json
  echo "Invocation $i complete"
done
\`\`\`

- All 10 invocations are done, each one throwing an error.
```

This is acceptable because there's no Console equivalent for batch invocations.

---

## Recording Feedback Rules

Three additional rules from recording session feedback.

### Rule 8: Transitional Intro Language

The sub-bullets in the Introduction section that describe what we'll do should flow naturally from one to the next using transition words. Don't start every bullet the same way.

**WRONG (standalone, repetitive):**
```
  - We'll create metric alarms for error rate and latency.
  - We'll set up an SNS topic with an SQS subscription.
  - We'll build a composite alarm.
  - And we'll trigger errors.
```

**RIGHT (flowing transitions):**
```
  - We'll start by creating metric alarms for error rate and latency.
  - Then we'll set up an SNS topic with an SQS subscription.
  - Next, we'll build a composite alarm.
  - And finally we'll trigger errors.
```

Vary the transitions naturally: "start by", "Then", "Next", "From there", "We'll use those to", "And finally". The goal is that one bullet flows into the next rather than each standing alone.

### Rule 9: Deploy Service Listing

When describing what the deploy script creates, list services as bullet points rather than cramming them into a single sentence.

**WRONG (single sentence):**
```
- The script is creating a Lambda function that publishes custom metrics using EMF, a DynamoDB table with product catalog data, and generating invocations across different product categories.
```

**RIGHT (bullet points):**
```
- As this is running let's talk through what the script is creating. The script is creating:
  - a Lambda function that publishes custom metrics using EMF
  - a DynamoDB table with product catalog data
  - and generating invocations across different product categories.
```

### Rule 10: Code Snippet Granularity

For live-coding demos with `demo_code/before/` and `demo_code/after/`, break code snippets into small pieces. Show only what is being replaced or added, and explain why each change matters.

**WRONG (full code dump):**
```
- I'll select all the code and replace it with the updated version.
[Full 50-line code block]
```

**RIGHT (targeted replacements):**
```
- First, let's add the cache data structure at the module level.
[3-5 line snippet]
- The cache is a dictionary that persists across warm invocations.

- Next, let's add the cache lookup in the handler.
[3-5 line snippet]
- We check the cache before touching DynamoDB — the X-Ray annotation tracks hit vs miss.
```

Each snippet should be 3-5 lines, with a prose explanation of what it replaces and why.
