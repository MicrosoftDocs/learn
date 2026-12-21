When you deploy Azure OpenAI models for customer-facing applications, you need guardrails that prevent harmful content from reaching users. Traditional approaches rely on post-deployment monitoring and manual review, often discovering policy violations only after damage occurs. Azure AI Content Safety shifts this protection upstream by analyzing every prompt and response in real-time, blocking harmful content before it affects your business operations.


With severity levels assigned, the service compares detected levels against your configured thresholds. If a prompt meets a blocking threshold, Azure OpenAI returns an HTTP 400 content-filter error rather than sending it to the model. The error body can include filtering metadata in `innererror.content_filter_result`. Output filters evaluate generated content; a blocked Chat Completions output can return HTTP 200 with a `content_filter` finish reason instead of a complete response. This bidirectional protection addresses harmful content in both user input and model output.

## Content harm categories and detection scope

Each harm category targets specific content patterns that pose compliance or reputational risks. Understanding these categories helps you configure appropriate thresholds for your deployment scenario. The following table describes what each category detects and typical job scenarios where administrators adjust settings:

| Content category | Detection scope | Severity range | Job scenario |
|-----------------|-----------------|----------------|-------------|
| Hate and fairness | Attacks or uses pejorative language targeting identity groups based on race, ethnicity, nationality, gender, sexual orientation, religion, immigration status, disability, or other protected characteristics | Safe, low, medium, high | A customer service administrator configures filters to prevent discriminatory language in chatbot responses, ensuring compliance with corporate diversity policies and reducing legal risk |
| Sexual content | Describes sexual activity, sexual services, erotic content, or abuse. Includes references to child sexual exploitation or abuse materials | Safe, low, medium, high | An education platform security engineer blocks sexually explicit content to maintain a safe learning environment and comply with child protection regulations |
| Violence | Depicts death, injury, physical harm, weapons, or graphic descriptions of violent events. Includes content glorifying terrorism or violent extremism | Safe, low, medium, high | A public-facing AI application operations lead filters violent content to prevent traumatizing users and protect brand reputation |
| Self-harm | Describes or encourages self-inflicted injury, suicide, or eating disorders. Includes content that romanticizes or provides instructions for self-harm | Safe, low, medium, high | A mental health application administrator configures strict filters to prevent harmful suggestions to vulnerable users and ensure responsible AI deployment |

These severity levels describe the classifier's assessment, not numeric slider positions. Blocking low-, medium-, and high-severity content is the strictest configuration. Blocking only high-severity content is less restrictive. Safe content is annotated but never blocked by these category filters. The default configuration blocks medium- and high-severity content for both prompts and completions. Adjust settings based on representative tests and business requirements.

## Integration architecture with Azure OpenAI

Azure OpenAI integrates content filtering without requiring application code changes. Configured input filters evaluate prompts before model processing, and configured output filters evaluate generated completions. Deployment-level filtering applies regardless of whether clients use REST APIs, SDKs, or the Foundry playground.

Filtering adds processing overhead that depends on the workload and configuration. Measure latency with representative prompts and streaming settings rather than assuming a fixed range. API response bodies include content-filter annotations, such as `prompt_filter_results` and `content_filter_results` in Chat Completions, showing detected severity levels and filtering outcomes. Use these annotations to audit filtering decisions and refine thresholds based on real-world usage patterns.

Beyond automated category detection, Azure AI Content Safety provides prompt shields that detect jailbreak attempts and document injection attacks. Jailbreak prompts try to manipulate models into ignoring safety instructions through role-playing scenarios or encoded instructions. Document injection embeds malicious content within legitimate-looking documents that users upload for analysis. Prompt shields operate independently from content category filters, providing an additional security layer that protects against adversarial prompt engineering techniques. Security engineers typically enable prompt shields for public-facing deployments where users have direct prompt access, adding defense-in-depth protection for high-risk scenarios.

:::image type="content" source="../media/content-safety-request-response-flow.png" alt-text="Diagram showing an Azure AI Content Safety request and response flow using the Azure OpenAI Service.":::


*Azure AI Content Safety request and response flow with Azure OpenAI Service*


## Additional resources

- [Content Safety harm categories reference](/azure/ai-services/content-safety/concepts/harm-categories) - Detailed definitions and examples for each content category
- [Prompt shields documentation](/azure/ai-services/content-safety/concepts/jailbreak-detection) - Technical guidance on configuring prompt shields for jailbreak and injection attacks


