# Script Style Guide

## Overview

The `detailed_script.md` file is a recording script for Udacity solution videos. It guides the instructor through the exercise walkthrough while recording their screen.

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
- **Inline backticks** for exact values: `shopfast-alerts-critical`, `ShopFast-HighErrorRate`
- **Bold** for UI elements: **Create topic**, **Select metric**, **Alarms**
- **Prose for navigation**: Describe navigation steps as spoken actions, not breadcrumb paths. Write "I'll click **Logs** and then **Log groups**" instead of "**Logs** > **Log groups**". The `>` separator doesn't translate to spoken narration — the instructor is reading this script aloud.
- **Dropdown callouts**: Explicitly mention when interacting with a dropdown control. Write "I'll click the **Datapoints to alarm** dropdown and set it to `2` out of `2`" instead of just listing the value.
- **Timestamped headers**: `### [M:SS] Section Title`
- **Conversational tone**: Natural, not scripted-sounding

**WRONG (long single line):**
```
Alright, let's build out our notification alerts — three SNS topics, a couple of CloudWatch alarms, and a composite alarm that ties them together. I'll walk through everything in the Console, and as always, CLI commands are available alongside the exercise instructions if you prefer that route.
```

**RIGHT (one thought per bullet):**
```
- Alright, let's build out our notification alerts.
- We'll create three SNS topics, a couple of CloudWatch alarms, and a composite alarm that ties them together.
- I'll walk through everything in the Console.
  - CLI commands are available alongside the exercise instructions if you prefer that route.
```

## Canonical Example

From the Module 12 reference implementation (Introduction + Section 1):

```
### [0:00] Introduction

- In this exercise, you were tasked with building out your notification alerts.
  - Creating three SNS topics for different severity levels
  - Setting up CloudWatch alarms to detect high error rates
  - Combining alarms into a composite alarm
- I'll walk through everything in the Console.
  - CLI commands are available alongside the exercise instructions if you prefer that route.

---

### [0:40] Section 1: Create SNS Topics

- Let's create SNS topics for different severity levels.
  - This lets us route critical alerts differently from warnings.

- I'll navigate to **SNS** in the AWS Console *show_searching*
- Click **Topics** in the left sidebar
- Then click **Create topic**
  - I'll select **Standard** type
  - And enter the name: `shopfast-alerts-critical`
  - Leave everything else as defaults
  - Click **Create topic**

- We get the topic ARN right here at the top.
- Let's create the warning and info topics too.
```

**Style characteristics demonstrated:**
- One thought per bullet — no long paragraph lines
- `-` bullets for main narration and actions
- Indented `-` for sub-steps and additional detail
- First person throughout ("I'll", "Let's", "We'll")
- `*show_searching*` is a visual cue for the presenter
- Brief context ("This lets us route...") but no lecturing
- Backticks for exact values to type
- Bold for UI elements to click

## Script File Structure

```markdown
# Exercise Recording: Title - Detailed Script

**Duration**: ~X min | **Module**: N | **Exercise**: 1 - Title

---

## Script

### [0:00] Introduction

- Brief intro — what we'll build in this exercise.
- One thought per bullet. 1-2 sentences max.

---

### [0:30] Deploy Infrastructure

- (Required in every exercise) Brief Cloud9 + deploy walkthrough.
  - Navigate to Cloud9, upload the exercise zip, unzip, and run deploy.sh.
  - Note what resources get created.

---

### [M:SS] Section Title

- Inline walkthrough content following the rules above.
  - Sub-steps use indented bullets.

---

### [M:SS] Next Section

- More content...

---

### [M:SS] Wrap-Up

- Brief recap of what was built.
  - List the key things created.
- Include navigation instructions for each review step:
  - "Navigate to **[Service]** to see [what to verify]"
  - This helps students follow along and verify their own work.

---

## Post-Recording Cleanup

\`\`\`bash
cd starter/scripts
./cleanup.sh
\`\`\`
```

**Important structural rules:**
- NO "Pre-Recording" section with boilerplate about having things ready — that goes in solution/README.md
- Start directly with the Script sections
- End with Post-Recording Cleanup
- Duration estimate in the header
- Timestamps are approximate — they help the presenter pace the recording

## Deploy Infrastructure Pattern

Every recording script includes a deploy section after the introduction. Follow this pattern:

```
### [0:30] Deploy Infrastructure

- Before we dig in, let's get our exercise environment set up.
- I already have my **Cloud9** set up, so I'll just run the deploy script: `bash ./scripts/deploy.sh`
- As this script runs, let's talk about what it does:
  - [Bullet list of what the deploy script creates]
  - [e.g., "Creates a Lambda function for our order processing service"]
  - [e.g., "Sets up a DynamoDB table with sample products"]
  - [e.g., "Generates 20 invocations to populate CloudWatch with log data"]
- I'll pause here as the script runs and come back when it's completed.

*[cut/pause]*

- And we're back — as we can see in the console, the **[service name]** is up and running.
  - [Brief review of what was deployed, confirming key resources]
```

Vary the opening transition ("Before we dig in...", "Before we start...", "First, let's get our environment set up...") across exercises, but always include:
1. The Cloud9 + deploy script command
2. A bullet list of what the script does
3. A pause for the script to run
4. A return confirming the deployment

## Video Feedback Rules

Four rules from solution video review. Apply these alongside the three core rules above.

### Rule 4: Clear Intro

Start with a 1-2 sentence summary of what we'll build. Students already know the context from lectures — jump right into the action.

**WRONG:**
```
Welcome to the exercise for Module 12. In this exercise, your task was to create
a notification alert system for the ShopFast application using SNS topics and
CloudWatch Alarms. I will walk through the solution in the console but as always
the CLI commands are available alongside the exercise instructions.
```

**RIGHT:**
```
- In this exercise, you were tasked with building out your notification alerts.
  - Creating three SNS topics for different severity levels
  - Setting up CloudWatch alarms to detect high error rates
  - Combining alarms into a composite alarm
- I'll walk through everything in the Console.
  - CLI commands are available alongside the exercise instructions if you prefer that route.
```

### Rule 5: Balanced Explanations

Explain clearly without over-explaining. Brief context connecting steps is good ("We need three topics because we'll route critical vs warning alerts differently"), but don't lecture or over-justify design choices.

**WRONG (over-explains):**
```
A few things to note — we set OK actions too, so we get notified when the alarm
recovers. That closes the incident loop. And we chose "treat missing data as not
breaching" so if there's no data, we assume everything is fine. This avoids false
alarms during low-traffic periods.
```

**RIGHT (balanced, bulleted):**
```
- We also set an OK action so we know when it recovers.
- And "treat missing data as not breaching" keeps us from getting false alarms during quiet periods.
```

### Rule 6: Casual Tone from Start

Be conversational from the very first words. Avoid stiff, scripted-sounding delivery — especially in the introduction. Write like you're talking to a colleague, not reading a script.

**WRONG (stiff):**
```
In this exercise, your task was to create a notification alert system for the
ShopFast application using SNS topics and CloudWatch Alarms. I will walk through
the solution in the console but as always the CLI commands are available in the
course Studio.
```

**RIGHT (casual, bulleted):**
```
- Alright, let's build out our notification alerts.
- We'll create three SNS topics, a couple of CloudWatch alarms, and a composite alarm that ties them together.
- I'll walk through everything in the Console.
  - CLI commands are available alongside the exercise instructions if you prefer that route.
```

### Rule 7: Self-Contained

Never reference other exercises, lessons, or future work. Each exercise recording stands alone — students may watch them out of order, or revisit individual videos later.

**WRONG:**
```
These commands will be especially helpful when you get to your project.
```

**WRONG:**
```
Just like we did in the last exercise, I'll start by navigating to CloudWatch.
```

**WRONG:**
```
This time, instead of using email, we'll subscribe an SQS queue.
```

**RIGHT:**
```
I'll start by navigating to CloudWatch.
```

**RIGHT:**
```
We'll subscribe an SQS queue to verify that notifications are being delivered.
```

---

## Descriptive Code References

When introducing a code block, describe what the code does — never use vague references like "this query" or "this command."

**WRONG:**
- I'll paste in this query:
- I'll run this command:

**RIGHT:**
- I'll run a query to count errors by type:
- I'll paste in a Logs Insights query that filters messages by ERROR:
- I'll copy in the command from the instructions to invoke the function 10 times.

**For queries pasted in the Console:**
- I'll paste in the query and explain each step:

**For CLI commands from the exercise instructions:**
- I'll paste in the command provided with the exercise instructions:

Every code block needs a prose lead-in that tells the viewer what the code accomplishes before they see it.

---

## Handling CLI-Only Steps

Some operations (like batch Lambda invocations for testing) have no good Console equivalent. For these:

```
I'll invoke our Lambda function 10 times with an error payload. For batch invocations like this, the CLI is the way to go.

\`\`\`bash
for i in {1..10}; do
  aws lambda invoke \
    --function-name ex-notification-order-service \
    --payload '{"trigger_error": true}' \
    --cli-binary-format raw-in-base64-out \
    response.json
  echo "Invocation $i complete"
done
\`\`\`

All 10 invocations are done, each one throwing an error.
```

This is acceptable because there's no Console equivalent for batch invocations.

---

## Including Solution Code for Paste Steps

When the recording involves the instructor pasting solution code into the Lambda Console editor (or any code replacement), include the **full code block inline** in the detailed_script.md. Do not rely on references like "paste from the exercise instructions" — the instructor needs the code at hand during recording.

```
- I'll select all the code in `lambda_function.py` and replace it with the updated version.

\`\`\`python
[Full solution code here — copied from starter/README.md]
\`\`\`

- Let me walk through what changed.
```

The code block should match the solution code in `starter/README.md` exactly.
