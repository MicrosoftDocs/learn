With Azure AI Content Safety integrated into your Azure OpenAI deployment, you gain three distinct control layers: Microsoft-managed default filters, custom severity thresholds, and organization-specific blocklists. Each layer addresses different governance requirements, working together to create comprehensive content protection aligned with your business policies.

Microsoft-managed default filters provide baseline protection for supported Azure OpenAI models without requiring custom configuration. Applicability varies by model and API; for example, embeddings and audio APIs don't use the same text-filtering configuration. You can customize filtering, with approval required for certain changes such as disabling completion filters. While the Microsoft Default guardrail itself isn't editable, you can create a custom configuration and assign it to supported deployments.

## Configure custom content filter thresholds

Custom filter thresholds let you adjust the strictness of content blocking for each harm category independently. Different applications have different risk profiles. A healthcare education application might block only high-severity violence after testing representative clinical content, while a children's education app blocks low-, medium-, and high-severity content. Create a configuration in the Foundry portal and assign it to the relevant model deployments. In the new Foundry experience, use **Build** > **Guardrails**.

Configure the hate and fairness, sexual, violence, and self-harm categories using named severity levels rather than numeric Content Safety API scores. Blocking only high-severity content is least restrictive; blocking medium and high is the default; blocking low, medium, and high is most restrictive. Content classified as safe isn't blocked by these category filters. Evaluate representative examples to check false positives and false negatives instead of assuming a particular phrase always receives the same classification.

At the same time, you can configure different thresholds for prompts versus completions. Some organizations apply stricter filtering to model outputs than to user inputs, reasoning that they control what the model generates but not what users submit. Others use identical settings for both directions, preferring consistent policy enforcement regardless of content origin. Your choice depends on whether you prioritize preventing users from seeing harmful content (strict output filtering) or preventing users from submitting harmful requests (strict input filtering). Most compliance-focused deployments choose the stricter of the two thresholds for both directions to minimize risk.

Once configured, custom filters apply to new requests without requiring deployment restarts or application updates. You can adjust thresholds iteratively as you observe real-world usage patterns, tightening restrictions if you see policy violations or relaxing them if false positives impact user experience. Response-body annotations include detected severity levels, allowing you to identify threshold adjustments that would have blocked problematic content while maintaining legitimate functionality. This data-driven approach helps security engineers balance safety requirements against operational needs.



## Implement custom blocklists for organization-specific terms

Beyond category-based severity filtering, custom blocklists provide exact-match or regex-based blocking for terms and patterns unique to your organization. While content filters catch broad harmful patterns, blocklists target content that violates your specific policies but might not trigger category-level detection. Common blocklist use cases include competitor brand names, internal project code names, regulated terminology in financial or healthcare contexts, and deprecated product names that shouldn't appear in customer-facing communications.

You create blocklists as shared resources within your Azure OpenAI account, then associate them with a content-filter configuration assigned to one or more deployments. Each blocklist supports up to 10,000 terms using exact matching or regular expression patterns. Set `isRegex` to `true` for regex patterns and test the intended matches, including case sensitivity. A blocking prompt-list match can return HTTP 400 even when category scores are safe. A completion-list match can stop generation with a `content_filter` finish reason in an HTTP 200 response.


Building on this concept, blocklists help detect terms that require special handling. Suppose your organization uses internal code names for unreleased products or maintains lists of regulated terminology. Configure a completion blocklist to block matching output, and test variations; a blocklist isn't a comprehensive data-loss prevention control. Compliance officers typically maintain these lists, updating them as projects launch or regulatory requirements change. In Foundry, **Build** > **Guardrails** > **Blocklists** supports CSV upload. Use the management REST API for programmatic updates.

Blocklists and category filters provide complementary controls; don't rely on an undocumented evaluation order or assume a blocklist match always skips classification. In the standalone Azure AI Content Safety text API, the blocklist short-circuit option determines whether category analysis continues after a match. Azure OpenAI's integrated content-filter behavior is configured through its own policies and blocklists.

## Layer multiple protection mechanisms

The most robust content safety configurations combine default filters, custom thresholds, and multiple blocklists addressing different policy domains. For example, a financial services deployment might maintain separate blocklists for competitor products (managed by marketing), regulatory terminology (managed by compliance), and internal account identifiers (managed by security). Each list evolves independently based on its domain requirements, while all three apply simultaneously to every request. This separation of concerns allows different stakeholders to maintain their relevant policies without coordinating updates across teams.

With this approach, prompt shields add a fourth protection layer targeting adversarial attacks rather than content categories. While content filters and blocklists focus on what content contains, prompt shields detect how users structure prompts to bypass safety measures. Jailbreak attempts use social engineering techniques like role-playing or hypothetical scenarios to make models ignore their instructions. Document injection embeds malicious prompts within uploaded files that might escape initial detection. Enabling prompt shields adds specialized detection for these attack patterns, creating defense-in-depth protection against sophisticated adversaries. Evaluate these protections for both public-facing and internal tools: trusted employees can still submit content from untrusted documents or other external sources.

:::image type="content" source="../media/layered-content-safety-architecture-azure.png" alt-text="Diagram showing a layered content safety architecture for Azure OpenAI production deployments.":::


*Layered content safety architecture for Azure OpenAI production deployments*


## Additional resources

- [Configure content filters for Azure OpenAI](/azure/ai-services/openai/how-to/content-filters) - Step-by-step guidance for creating and applying custom content filter configurations
- [Manage custom blocklists for Azure OpenAI](/azure/foundry/openai/how-to/use-blocklists) - Create lists and associate them with content-filter configurations

