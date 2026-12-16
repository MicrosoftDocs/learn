You need to assess a disclosed application credential before you decide how to respond. Start by separating an attacker's tooling from the evidence of access to your environment.

## Separate acceleration from a new attack technique

ARTEX is an AI-enabled penetration testing framework that threat actors abuse. Treat the framework as a way to coordinate and accelerate offensive work, not as the name of one threat actor or a new vulnerability. An investigation still needs evidence of the techniques used, the permissions available, and the resources affected.

AI-driven activity can compress the time between discovery, credential use, and follow-on requests. That creates a coordination problem: an identity analyst's finding might need immediate review by a cloud responder. Waiting for certainty about the attacker's framework doesn't remove the need to contain confirmed unauthorized access.

The [ARTEX research report](https://www.microsoft.com/security/blog/2026/11/25/what-defenders-need-to-know-artex-agentic-ai-framework-threat-actors-abuse/) provides threat context. Use current research as an investigation input, not as proof that the same activity occurs in your tenant.

## Understand the agent loop

The following diagram summarizes Microsoft Threat Intelligence's description of how ARTEX coordinates its work.

:::image type="content" source="../media/artex-agent-architecture.png" alt-text="Diagram of the ARTEX agent loop: a threat actor sets scope, goals and planner agents direct workers, and a knowledge graph returns updates to the planner. At the stop condition, the reporter returns findings to the actor." lightbox="../media/artex-agent-architecture.png":::

Illustration based on [Microsoft Threat Intelligence: ARTEX AI agent architecture](https://www.microsoft.com/security/blog/2026/11/25/what-defenders-need-to-know-artex-agentic-ai-framework-threat-actors-abuse/#ai-agent-architecture).

The threat actor sets the target scope. The goals agent defines objectives, the planner issues tasks, and workers return findings to a shared knowledge graph. Each update can prompt another planning cycle until the goals are met or the time or step limit is reached. The reporter then documents confirmed findings for the actor. This feedback loop helps explain rapid retries and transitions between techniques. It doesn't establish that any particular tenant activity uses ARTEX.

## Identify the access path

Three access paths help you organize the evidence:

| Access path | What you investigate | Why it matters |
|---|---|---|
| Exposed application credential | Disclosure, application sign-ins, and subsequent resource operations | A copied secret can remain usable after someone removes it from a repository. |
| Trusted third-party application | Existing grants, service-principal activity, and credential changes | Previously authorized access can become an intrusion path if an application is compromised. |
| Exposed web application | Unexpected requests, application execution, and persistence evidence | A public entry point can lead to activity beyond the original application. |

This module's starting point is the first path. The other paths provide context, not additional investigations for this exercise.

## Investigate behavior without assuming attribution

An unusual sequence of requests, rapid transitions between operations, or retries after failures can justify investigation. None proves that AI or ARTEX causes the activity. Authorized automation can produce similar patterns.

Correlate events with application identity, permissions, time, resource, and approved maintenance. A source address or common command-line client alone doesn't establish attribution. Your next task is to determine what your identity and cloud records actually support.

## Keep urgency grounded in evidence

This threat area is business-critical, and response speed matters. Move quickly on confirmed unauthorized changes while you continue to separate confirmed facts from assumptions about impact or attribution.

> [!TIP]
> Pause and decide: Which single observation in your current incident queue would justify immediate containment planning, even before you can attribute the activity to a specific framework?
