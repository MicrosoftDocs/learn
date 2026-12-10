::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=c64bc04e-4e15-4b64-9da1-10300c87892f]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Suppose you assess a payment service at Humongous Insurance. Its database runs in an approved region, but an auditor also asks who approves support access and who controls encryption keys. Region selection answers only part of the assessment.

## Separate location from sovereignty

If you select Azure regions for availability or latency, you already make data placement decisions. **Data residency** focuses on where data is stored and processed. **Data sovereignty** also considers applicable laws, access authority, operational controls, and evidence throughout the data lifecycle.

**Data privacy** concerns appropriate handling of personal data, including lawful use, minimization, and individual rights. These concepts overlap, but a privacy notice or regional deployment doesn't demonstrate every sovereignty control.

The following scenarios show why location isn't the only trigger. Treat the labels as requirements to investigate, not guarantees that apply to every service.

:::image type="content" source="../media/02-digital-sovereignty-scenarios.png" alt-text="Diagram showing sovereignty scenarios for regulation, AI processing, operator access restrictions, data residency, and continuity." lightbox="../media/02-digital-sovereignty-scenarios.png":::

## Examine five control domains

For the payment service, connect each requirement to a practical control:

- **Location:** Review primary storage, processing, replicas, backups, logs, and support data against approved boundaries.
- **Access and operations:** Define privileged access approval, oversight, and audit records rather than assuming location limits access.
- **Encryption and key custody:** Determine whether platform-managed keys, customer-managed keys, or externally held root keys meet the obligation.
- **Data in use:** Assess supported confidential computing when sensitive processing needs protection beyond storage and transport encryption.
- **Continuity and portability:** Identify dependencies, recovery objectives, and tested recovery or migration procedures.

Legal jurisdiction cuts across these domains. Involve legal and compliance specialists when interpreting obligations; technical location controls alone don't settle legal questions.

## Validate scope before making a claim

For European workloads, review the [EU Data Boundary](/privacy/eudb/eu-data-boundary-learn). It covers eligible services and specified data categories, with configuration requirements and limited transfers. Professional Services Data has a storage-at-rest commitment; don't assume identical processing commitments for every category.

At Humongous Insurance, retain configuration evidence, access records, and key ownership decisions alongside the residency assessment. Together, they support a broader sovereignty review.

Before reading on, identify one data category beyond the primary database that your assessment needs to include.

::: zone-end
