# Lesson Objectives Data — All 21 Modules

Course ID: `22629701`
Base URL: `https://studio.udacity.com/courses/22629701/lessons/{lesson_id}`

## Odd Modules (from lecture-1 overview files)

### Module 1: Introduction to Root Cause Analysis (Lesson 22629703)
- Differentiate between monitoring and observability in cloud applications
- Identify the three pillars of observability: logs, metrics, and traces
- Explain how observability-driven development creates a continuous feedback loop
- Describe common HTTP error codes and AWS SDK exceptions used in troubleshooting
- **Duration**: 30 minutes
- **Summary**: Learn the foundations of root cause analysis, monitoring vs observability, the three pillars of observability, and how to interpret HTTP errors and SDK exceptions.

### Module 3: Logs Insights and X-Ray Service Maps (Lesson 22629705)
- Write CloudWatch Logs Insights queries to filter, aggregate, and visualize log data
- Interpret AWS X-Ray service maps to identify latency bottlenecks and error patterns
- Explain how log-trace correlation connects individual requests across distributed services
- Describe how code analysis tools (CodeGuru, DevOps Guru) provide automated debugging insights
- **Duration**: 30 minutes
- **Summary**: Write CloudWatch Logs Insights queries, interpret X-Ray service maps, correlate logs with traces, and use code analysis tools for debugging.

### Module 5: Custom Metrics and Dashboards (Lesson 24102631)
- Explain how Embedded Metric Format (EMF) enables custom metrics without separate API calls
- Describe dashboard best practices including layout, time ranges, and alert integration
- Identify the four golden signals of monitoring: latency, traffic, errors, and saturation
- List techniques for anomaly detection using CloudWatch anomaly detection bands
- **Duration**: 30 minutes
- **Summary**: Create custom metrics with Embedded Metric Format, build CloudWatch dashboards, apply the four golden signals, and configure anomaly detection.

### Module 7: Logging, Observability, and Tracing (Lesson 24102633)
- Differentiate between logging, monitoring, and observability in distributed systems
- Describe structured logging formats and their advantages over unstructured logs
- Explain distributed tracing concepts including trace IDs, spans, and propagation
- Identify strategies for handling sensitive data in logs and traces
- **Duration**: 30 minutes
- **Summary**: Distinguish logging, monitoring, and observability; implement structured logging and distributed tracing while handling sensitive data properly.

### Module 9: Metrics, Annotations, and Tracing (Lesson 24102635)
- Differentiate between standard CloudWatch metrics and custom application metrics
- Apply annotations and metadata to X-Ray traces for enhanced debugging
- Analyze trace data to identify performance bottlenecks across service boundaries
- Compare auto-instrumentation and manual instrumentation approaches for AWS services
- **Duration**: 30 minutes
- **Summary**: Compare standard and custom metrics, add X-Ray annotations and metadata, analyze traces, and choose between auto and manual instrumentation.

### Module 11: Alerts and Notifications (Lesson 24102637)
- Apply a two-tier alerting strategy using warning and critical thresholds
- Analyze deployment events and operational changes using CloudWatch Events and EventBridge
- Compare notification routing patterns including fan-out, filtering, and escalation
- Differentiate between metric-based alerts and event-driven notifications
- **Duration**: 30 minutes
- **Summary**: Design two-tier alerting strategies, configure deployment event alerts, set up notification routing, and compare metric vs event-based alerts.

### Module 13: Caching Fundamentals (Lesson 24102639)
- Compare caching strategies including write-through, write-behind, and cache-aside patterns
- Apply CloudFront cache behaviors to optimize content delivery for different request types
- Differentiate between DAX (DynamoDB Accelerator) and ElastiCache for database caching
- Analyze cache hit ratios and TTL settings to optimize cache effectiveness
- **Duration**: 30 minutes
- **Summary**: Explore caching strategies like write-through and cache-aside; compare CloudFront, DAX, and ElastiCache; and measure cache hit ratios.

### Module 15: Concurrency and Profiling (Lesson 24102641)
- Differentiate between concurrency and parallelism in serverless architectures
- Apply right-sizing techniques to optimize Lambda memory and timeout configurations
- Analyze application performance using AWS profiling tools (X-Ray, CloudWatch)
- Compare scaling strategies including provisioned concurrency and reserved concurrency
- **Duration**: 30 minutes
- **Summary**: Understand concurrency vs parallelism, right-size Lambda memory and timeout, use profiling tools, and apply scaling strategies.

### Module 17: Messaging and Event-Driven (Lesson 24102643)
- Compare SQS and SNS messaging patterns for different use cases
- Apply subscription filter policies to route messages based on attributes
- Analyze event-driven architecture patterns for decoupled microservices
- Differentiate between synchronous and asynchronous communication patterns
- **Duration**: 30 minutes
- **Summary**: Compare SQS and SNS, configure subscription filter policies, design event-driven architectures, and choose sync vs async patterns.

## Even Modules (from module-N-slug-objectives.md — to be read after creation)

> Note: These objectives will be created by Stream A agents. Read the actual files once created.

| Module | Lesson ID | Source File | Duration | Summary |
|---|---|---|---|---|
| 2 | 22629704 | `module-2-*/module-N-slug-objectives.md` | 30 | Debug application failures hands-on using CloudWatch Logs to trace errors and interpret SDK error outputs in a serverless environment. |
| 4 | 22629706 | `module-4-*/module-N-slug-objectives.md` | 30 | Build and run CloudWatch Logs Insights queries to search, filter, and analyze log data for troubleshooting application issues. |
| 6 | 24102632 | `module-6-*/module-N-slug-objectives.md` | 30 | Create a CloudWatch dashboard with custom metrics to visualize application health and performance in real time. |
| 8 | 24102634 | `module-8-*/module-N-slug-objectives.md` | 30 | Implement structured JSON logging in a Lambda function to improve log searchability and enable automated analysis. |
| 10 | 24102636 | `module-10-*/module-N-slug-objectives.md` | 30 | Enable distributed tracing across Lambda and API Gateway using AWS X-Ray to visualize request flows and identify bottlenecks. |
| 12 | 24102638 | `module-12-*/module-N-slug-objectives.md` | 30 | Set up CloudWatch alarms with SNS notifications to detect anomalies and alert your team when thresholds are breached. |
| 14 | 24102640 | `module-14-*/module-N-slug-objectives.md` | 30 | Implement caching in a serverless application using DAX or ElastiCache to reduce latency and improve response times. |
| 16 | 24102642 | `module-16-*/module-N-slug-objectives.md` | 30 | Profile a Lambda function and tune its concurrency and memory settings to optimize performance and reduce costs. |
| 18 | 24102644 | `module-18-*/module-N-slug-objectives.md` | 30 | Implement SNS subscription filter policies to route messages selectively and reduce unnecessary processing in event-driven systems. |

## Case Study Modules (from lecture-1 overview files)

### Module 19: Case Study — Diagnosing Latency in Microservices (Lesson 24337926)
- Analyze real-world latency case studies to identify root causes in microservice architectures
- Evaluate latency-reduction strategies using CloudWatch, X-Ray, and custom dashboards
- Synthesize logs, traces, and dashboards to build a comprehensive diagnostic picture
- Apply structured diagnostic frameworks to systematically resolve performance issues
- **Duration**: 15 minutes
- **Summary**: Diagnose real-world microservices latency issues using diagnostic frameworks and apply targeted latency-reduction strategies.

### Module 20: Case Study — Observability in Distributed Applications (Lesson 24337929)
- Analyze enterprise observability strategies for complex distributed applications
- Evaluate tiered storage approaches for managing observability data at scale
- Synthesize structured logging, distributed tracing, and automation for production systems
- Apply chaos engineering principles to validate observability coverage
- **Duration**: 15 minutes
- **Summary**: Explore enterprise observability patterns including tiered storage strategies and chaos engineering for distributed applications.

### Module 21: Case Study — Improving Performance of a High-Traffic API (Lesson 24337932)
- Analyze high-traffic API performance bottlenecks using metrics and traces
- Evaluate caching, concurrency, and messaging optimization strategies
- Synthesize multiple optimization techniques into a coherent performance improvement plan
- Apply measurement-driven optimization to validate performance gains
- **Duration**: 15 minutes
- **Summary**: Optimize a high-traffic API using caching, concurrency, and messaging strategies guided by measurement-driven decision making.
