You now apply the evidence and workflow decisions to a synthetic investigation. Spend about 2 minutes on each round, including feedback. Choose an answer and give a short reason before you read the model rationale.

> [!IMPORTANT]
> All evidence and Perception findings here are synthetic teaching examples, not actual logs or product output. No tenant or tools are required. These rounds organize your reasoning, not the order of an operational response. Urgent containment doesn't wait for detection tuning or an agent session.

Use the six events from the evidence unit:

| Events | Supplied evidence |
|---|---|
| E1 and E2 | APP-A has a disclosed credential. Separately, an administrator performs approved maintenance on APP-B. |
| E3 and E4 | SP-A has a failed sign-in followed by a successful sign-in to Azure Resource Manager from SOURCE-1. |
| E5 | SP-A adds a credential to APP-A. The application owner confirms that this change isn't approved. |
| E6 | SP-A reads vault resource metadata through Azure Resource Manager. |

The evidence window is 09:00 through 09:10 UTC. Vault data-plane logs aren't available in the supplied evidence. APP-A, SP-A, and SOURCE-1 are teaching labels, not actual identifiers.

## Preparation checkpoint: Before E1

Imagine that the team receives trusted new ARTEX reporting before any of the six events, with no active incident. **Protect against a threat** provides exposure findings, detection proposals, and ranked fixes.

**Your decision:** Which output do you send to the detection engineer, and what must the engineer verify before activation?

**Model rationale:** Send the **Detection Authoring draft KQL detections**, with the threat behaviors and supporting evidence they aim to cover. The engineer checks required data availability and scope, tests normal and suspicious samples, tunes the queries, and assesses expected alert volume. For this exercise, use the six supplied events only as a reasoning check: can the proposal distinguish SP-A's suspicious activity from E2's unrelated approved APP-B maintenance? This is not a live query test.

Obtain detection-lead approval before any operational save. The [Perception quickstart](/security/agentic-security/perception-soc-quickstart#step-2-add-threat-led-work) states that saving a rule activates it. Don't save or activate a production rule for this learning activity.

**Your record:** Name the output owner and one required test or approval.

Now return to the supplied events. Preparation doesn't replace urgent response to E5.

## Round 1: Assess the impact

A simulated Perception finding states: "No secrets were accessed." Which assessment best fits the supplied evidence?

- **A:** The finding establishes that the vault's secrets are safe because E6 concerns metadata.
- **B:** E5 establishes an unauthorized credential change, but secret access remains unresolved.
- **C:** E4 establishes that the attacker exports all secrets available to the application.

**Model rationale:** B is supported. E5 warrants response, while E6 records a metadata operation rather than a secret read. A treats missing data-plane evidence as proof of safety. C confuses successful authentication with subsequent data access. Neither conclusion is justified. The failed sign-in in E3 also doesn't establish safety once E4 records success.

**Your record:** State one supported finding, its event number, and one unresolved impact question.

## Round 2: Review the detection proposal

A simulated detection proposal says: "Alert on every service-principal sign-in from SOURCE-1." What should the detection engineer do?

- **A:** Activate the proposal immediately because the source appears in suspicious activity.
- **B:** Discard identity-based detection because approved maintenance also changes credentials.
- **C:** Request tuning and test correlated identity and resource behavior before activation.

**Model rationale:** C is the best next step. A source-only rule can miss a changed source and generate noise. Test the proposal against normal and suspicious samples, confirm available data, and assess expected alert volume. A skips validation and approval. B overlooks the distinction between unrelated approved APP-B maintenance and the unapproved APP-A change.

The [Perception quickstart](/security/agentic-security/perception-soc-quickstart#step-2-add-threat-led-work) states that saving a rule activates it. Reviewing a proposal isn't permission to save it in production.

**Your record:** Note the tuning request and one test that the detection lead needs before approval.

## Round 3: Choose an authorized response handoff

The incident lead authorizes an identity responder to contain SP-A's unauthorized access. Which handoff best addresses the evidence?

- **A:** Assign containment and credential cleanup now, with an owner and verification requirements.
- **B:** Delete APP-A immediately, then decide whether its configuration contains useful evidence.
- **C:** Leave SP-A unchanged until an analyst proves that ARTEX performs the activity.

**Model rationale:** A addresses confirmed unauthorized activity without requiring framework attribution. The responder preserves relevant evidence without delaying authorized containment, coordinates credential removal or rotation with the application owner, and checks for other persistence. B risks disrupting the application before you preserve configuration and assess dependencies. C delays response to E5 despite the owner's confirmation.

**Your record:** Name the receiving owner and one verification item, such as a reviewed credential inventory plus follow-up access evidence.

The handoff starts response work. In the next unit, you evaluate what demonstrates containment and recovery rather than treating an assigned task as a completed fix.
