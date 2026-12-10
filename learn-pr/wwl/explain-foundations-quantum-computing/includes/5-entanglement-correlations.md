::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=43d88eb4-4a74-44c3-aefb-c4ce0c4b1ffa]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

So far, you've worked with one qubit at a time. When qubits interact, a new kind of behavior appears. Physicists call it **entanglement**. Albert Einstein was so uncomfortable with its implications that he described it as "spooky action at a distance."

**Entanglement** is a relationship between qubits in which their joint quantum state can't be described as independent states for each qubit.

## A Bell pair

A **Bell pair** is a simple example of entanglement. For the Bell pair used in this unit, measuring both qubits in the standard basis produces either:

- 00, with 50% probability.
- 11, with 50% probability.

The individual results are random, but in an ideal experiment, the two results always match. They match even if the qubits are moved far apart before measurement.

## Prepare a Bell pair

Begin with two qubits in state 00:

1. Apply H to the first qubit. It is now in an equal superposition of 0 and 1.
2. Apply a **controlled-NOT** (*CNOT*) gate. The CNOT gate flips the second qubit (the *target*) if the first qubit (the *control*) is 1, and does nothing if the control is 0.

In the joint state, the component with control 0 leaves the target at 0, giving 00. The component with control 1 flips the target to 1, giving 11. The result is an equal superposition of 00 and 11, with amplitude +1/√2 for each.

![A two-qubit circuit that starts in state 00, applies H to the first qubit, applies CNOT with the first qubit as control and the second as target, and measures both. The possible results are 00 and 11, each with 50% probability.](../media/bell-pair-circuit.png)

*Repeating the experiment produces either 00 or 11. A small number of repetitions won't necessarily produce each result exactly half the time.*

## Understand the joint state

The Bell pair has a **joint quantum state**. YYou can describe each qubit on its own, but those individual descriptions don't capture the pair's full state and its correlations.

Entanglement isn't the same as superposition. Two qubits can each be in a superposition without being entangled. For example, applying H to each of two qubits in state 00 gives all four results, 00, 01, 10, and 11, each with 25% probability and no correlation between the results.

Entangled qubits don't always produce matching results. The correlations depend on the entangled state and on how the qubits are measured. For example, another Bell state is an equal superposition of 01 and 10. Measuring both qubits in the standard basis gives 01 or 10, each with 50% probability, so the two results always differ.

## Distinguish entanglement from classical correlation

A **correlation** is a statistical relationship between results. Classical bits can also be correlated. Imagine someone flips a coin, writes the result on two slips of paper, and seals them in two envelopes. Open the envelopes in different cities and the results always match. Nothing spooky has happened: the answer was decided in advance.

Matching results alone therefore don't prove entanglement. Could the Bell pair's correlations be explained by predetermined answers carried by the particles, like the envelopes? Physicist John Bell showed how to test a class of explanations like this.

## Test it: Bell's idea, simplified

Bell showed that certain models with predetermined answers and no faster-than-light influence place a limit on correlations between measurements. That limit is called a Bell inequality.

In a Bell test, researchers repeatedly prepare pairs of particles, send them to separate locations, and choose measurement settings on each side. They later compare the results and check whether the correlations violate a Bell inequality.

Experiments have observed violations consistent with quantum physics. Under the tests' assumptions, including that measurement choices are independent of any hidden variables, these results rule out local predetermined-answer explanations. This matters because the correlations can't be explained simply as matching answers carried apart in advance, like the envelopes. The tests don't rule out every possible hidden-variable theory or enable faster-than-light communication.

![A diagram of a simplified Bell test.](../media/bell-test-directions.png)

## Entanglement and communication

Alice can't choose her measurement result: it's random. In this Bell-pair example, Bob sees a random string of 0s and 1s when he looks only at his own results, regardless of what Alice does locally. Entanglement alone doesn't let Alice send him a chosen message.

Alice can send her result to Bob using ordinary communication. They can then compare their results and see the correlations. That message must travel at a speed that is not faster than light.

## Quantum teleportation

**Quantum teleportation** uses a shared entangled pair and a classical message to transfer a qubit's state to another qubit.

Teleportation:

- Transfers quantum information, not matter.
- Destroys the original state on the sender's side, so it doesn't create a copy. This is consistent with the no-cloning theorem.
- Requires a classical message of two bits from the sender to the receiver.

Because the receiver needs that classical message, quantum teleportation can't send information faster than light.

## Connect the layers: entanglement

| Layer | A Bell pair |
| --- | --- |
| **Physics** | Quantum systems can share a joint entangled state. Bell tests show that their correlations can't be explained by local predetermined answers under the tests' assumptions. |
| **Hardware** | Devices create entanglement using controlled interactions or shared quantum resources. For example, trapped ions can couple through shared vibrations, and superconducting qubits can couple through engineered circuit connections. Two-qubit gates are often harder to implement accurately than one-qubit gates. |
| **Software** | A quantum program can describe applying H to the first qubit and then CNOT to the pair. Software translates logical operations into operations supported by the hardware. |

A simulator can reproduce the predicted measurement statistics, but experiments with physical systems are needed to test those predictions against nature.

> ### Check your understanding
>
> If two qubits always give matching results when measured in the standard basis, does that alone prove they're entangled?
>
> **Answer:** No. Someone could use a shared random choice to prepare both qubits in state 0 or both in state 1, without entangling them. Researchers test correlations using appropriately chosen measurements, not just measurements in one basis.

::: zone-end
