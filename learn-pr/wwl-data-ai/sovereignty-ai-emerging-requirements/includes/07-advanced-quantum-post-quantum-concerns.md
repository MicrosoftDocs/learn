::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=ef8425c8-ec12-4236-b84f-8650b91a52fd]

> [!TIP]
> For more information, see the **Text and images** tab.

::: zone-end

::: zone pivot="text"

## Learning objectives

By the end of this unit, you’ll be able to:

- Explain why quantum risk is now a sovereign AI architecture concern, not a distant research topic
- Identify where post-quantum cryptography (PQC) affects AI data, model, and operations lifecycles
- Build a phased quantum-safety plan aligned to a **2030 quantum-safe readiness target**
- Define governance evidence for crypto agility and quantum-transition assurance

## Why quantum matters now for sovereign AI

Sovereign AI systems often hold long-lived sensitive data, strategic models, and decision artifacts. Even if practical cryptanalytic quantum capability is not broadly operational today, “harvest now, decrypt later” risk means data captured now may be exposed later if protected only by vulnerable cryptography.

For regulated and sovereign contexts, this turns quantum readiness into a present-day risk-management requirement.

## Quantum risk surfaces in AI workloads

- **Data at rest and in transit**

  Prompts, grounding stores, embeddings, logs, and output archives may require long confidentiality lifetimes.
- **Identity and trust chains**

  Certificates, signatures, service-to-service authentication, and software provenance controls depend on cryptographic primitives.
- **Model supply chain and artifact integrity**

  Model weights, adapters, packages, and deployment bundles need durable authenticity guarantees.
- **Operational evidence and audit records**

  Signed logs and compliance artifacts must remain verifiable over long retention periods.

## Post-quantum priorities for sovereign AI programs

- **Crypto inventory and dependency mapping first**

  Identify where classical public-key cryptography is used across AI and platform components.
- **Crypto agility by design**

  Ensure systems can rotate algorithms, keys, certs, and protocols without major redesign.
- **Risk-tiered migration sequencing**

  Move high-impact, long-lived confidentiality workloads first; lower-risk paths can phase later.
- **Hybrid transition patterns**

  Use staged approaches where classical + PQC mechanisms coexist during transition windows.
- **Governance integration**

  Treat PQC readiness as part of sovereignty controls, not a standalone security side project.

## Quantum-safe readiness model for 2030

Use a practical four-phase model:

1. **2026–2027: Discover and classify**

   Complete crypto dependency inventory, classify AI workloads by confidentiality lifetime and mission impact, and identify priority migration candidates.
2. **2027–2028: Pilot and harden**

   Pilot PQC/hybrid controls in selected sovereign AI workloads, validate interoperability, and test performance/latency impacts.
3. **2028–2029: Scale and enforce**

   Expand quantum-safe baselines across regulated workloads, enforce procurement and architecture standards for crypto agility, and retire non-compliant patterns.
4. **By 2030: Operational quantum safety posture**

   Achieve enterprise-level ability to run sovereign AI workloads with policy-enforced quantum-safe or approved hybrid cryptographic controls, with auditable evidence.

## Advanced sovereign AI topics to pair with PQC

- **Confidential computing + PQC planning** for defence-in-depth on sensitive inference
- **Key sovereignty and external key management strategy** under crypto-transition constraints
- **Cross-boundary federation and identity modernization** for quantum-safe trust chains
- **Long-term evidence verifiability** for regulated audit retention periods
- **Resilience drills** that test crypto-rotation and certificate rollover under incident conditions

## Common pitfalls

- Treating quantum as a 2030-only problem and delaying inventory work
- Focusing on encryption at rest while ignoring identity/certificate dependencies
- Running pilots without migration criteria tied to workload risk
- Assuming vendor defaults automatically satisfy sovereign obligations
- Lacking evidence that crypto agility works in production operations

## Minimum evidence set for quantum-safe sovereign AI governance

- Cryptography dependency register for AI workloads
- Workload risk tiers with confidentiality-lifetime rationale
- PQC/hybrid migration roadmap with decision records
- Test evidence for interoperability, performance, and rollback
- Policy baselines enforcing approved crypto patterns
- Residual-risk sign-off for exceptions and transition gaps

## Recommended references

- [Sovereign CAF executive strategy (decision framing)](/azure/cloud-adoption-framework/sovereignty/executive-strategy)
- [Microsoft Sovereign Cloud overview](/azure/azure-sovereign-clouds/microsoft-sovereign-cloud)
- [Sovereign Public Cloud capabilities (security and key-control context)](/azure/azure-sovereign-clouds/public/sovereign-public-cloud-capabilities)
- [Foundry Local on Azure Local (sovereign AI runtime context)](/azure/azure-sovereign-clouds/private/foundry-local/overview)
- [Purview Compliance Manager assessments (assurance tracking context)](/purview/compliance-manager-assessments)

## Key takeaway

Quantum and post-quantum readiness is now a core sovereign AI responsibility: start with crypto visibility and agility now, then execute a risk-tiered migration so high-impact workloads can meet a defensible **2030 quantum-safe operating posture**.

## Knowledge check

What is the most defensible way to address quantum risk in sovereign AI programs?

A. Wait for universal quantum-safe defaults before making changes

B. Apply PQC only to data-at-rest encryption and defer identity modernization

C. Start now with crypto inventory, prioritize high-impact/long-lifetime AI workloads, implement crypto-agile hybrid transition patterns, and target auditable quantum-safe readiness by 2030

D. Treat quantum as relevant only to research workloads, not operational AI systems

**Answer: C.** Start with inventory and crypto agility, prioritize long-lived sensitive workloads, and validate transition controls with auditable evidence. The 2030 target is the phased planning model described in this unit.

::: zone-end
