::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=2b1772cf-b8d2-4b52-9317-fcc8f3b16772]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

A **classical bit** stores one value: 0 or 1. Two bits store one of four possible patterns: 00, 01, 10, or 11. Classical computers use patterns of bits to represent numbers, text, images, and other data.

A **qubit** also produces 0 or 1 when you measure it. But a qubit behaves very differently before and during measurement. To see why, start with the physics.

## Start with an experiment: quantized spin

Electrons behave like tiny magnets. This property is called **spin**. If an electron were an ordinary spinning ball of charge, its magnet could point in any direction, and a magnetic field could deflect it by any amount.

In the 1922 **Stern–Gerlach experiment**, physicists sent silver atoms through a specially shaped magnetic field. Each silver atom's magnetism comes almost entirely from a single outer electron. Classical physics predicted a continuous smear on the detector. Instead, the atoms landed in exactly two spots: one deflected up, one deflected down.

![Diagram of the Stern-Gerlach experiment.](../media/stern-gerlach-experiment.png)

This result reveals three ideas that underlie every qubit:

- **Quantization.** When you measure spin along any chosen direction, you get only one of two results: aligned with that direction ("up") or opposite to it ("down").
- **Repeatability.** Measure spin up along the vertical direction, then measure vertically again, and you get "up" again every time.
- **Disturbance.** Measure vertically and get "up," then measure horizontally. The result is left or right with equal probability. Now measure vertically again. The result is up *or* down with equal probability. The horizontal measurement erased the earlier vertical result.

![Diagram of quantization, repeatability, and disturbance.](../media/quantization-repeatability-disturbance.png)

The last point is important. In the quantum world, a measurement isn't a passive look at a value that was already there. It's an interaction that can change the system.

## True randomness

A tossed coin can seem random because its force, spin, and surrounding air currents are difficult to track. Classical computers often use deterministic formulas to generate sequences that appear random; these are called *pseudorandom* numbers.

Quantum measurement is different. When a qubit is prepared so that more than one measurement result is possible, quantum theory predicts the probability of each result, not a definite result for an individual measurement. You'll explore experiments that test certain alternative explanations in the unit on entanglement.

## A qubit has a quantum state

Any physical system with two distinguishable measurement results can serve as a qubit. Label one result **state 0** and the other **state 1**. For an electron, spin up could be 0 and spin down could be 1.

When you measure a qubit using a standard measurement, you receive a classical **measurement result** of 0 or 1:

- Measuring state 0 produces the result 0.
- Measuring state 1 produces the result 1.

A qubit can also be in a **superposition** of states 0 and 1, like the horizontally prepared electron measured vertically. Measuring a qubit in superposition can produce either result. The qubit's state determines the probability of each result. An equal superposition gives a 50% probability of measuring 0 and a 50% probability of measuring 1.

A superposition isn't the same as a classical bit whose value you don't know. Quantum gates can transform a superposition in ways that aren't possible with an ordinary random bit. The next unit demonstrates this difference.

## What measurement means in quantum mechanics

In everyday life and in classical computers, measuring something is passive. Checking a thermometer doesn't change the temperature, and reading a bit from memory doesn't change the bit. You simply find out a value that was already there.

In quantum mechanics, a **measurement** is a physical interaction between a quantum object and a much larger device, such as a magnet and detector screen, a laser and camera, or a microwave circuit. The interaction turns a delicate quantum state into a large, definite signal that you can record. In the Stern–Gerlach experiment, for example, the magnetic field pushes each atom up or down, and the spot it hits on the screen is the measurement result.

Every quantum measurement follows three rules:

1. **You choose the question.** A measurement always asks a specific question with a fixed set of possible answers. Turning the Stern–Gerlach magnet changes the question from "up or down?" to "left or right?" The standard measurement in a quantum computer asks, "Is the qubit 0 or 1?"
2. **The answer is one of the allowed results, chosen at random.** You always get exactly one answer, never something in between. If the qubit is in a superposition, which answer you get is random. The quantum state sets the probability of each answer.
3. **The measurement changes the state.** Afterward, the qubit is left in the state that matches the answer. Any superposition is gone. This is often called the **collapse** of the state. It's why measuring vertically, then horizontally, then vertically again gives a random final result.

If the qubit was already in the state that matches the result, an ideal measurement leaves it unchanged. The superposition described above is relative to the measurement basis.

Together, these rules have an important consequence: a single measurement can't reveal a qubit's full quantum state. You get one 0 or 1, and the information about the probabilities is lost. To learn the probabilities, you must prepare the same state many times and measure each fresh copy.

> [!NOTE]
> Physicists still debate how best to interpret what "really" happens during measurement. Fortunately, the three rules above are what matter for quantum computing, and they've been confirmed by countless experiments.

## Bits and qubits as physical objects

The differences aren't only abstract. Bits and qubits are built in very different ways.

| | Classical bit | Qubit |
| --- | --- | --- |
| **Physical form** | A voltage in a transistor circuit, involving many electrons. | A single quantum system, such as one electron's spin, two energy levels of one ion, or the lowest energy states of a tiny superconducting circuit. |
| **Reading it** | Reading doesn't change the value. | Measurement produces 0 or 1 and can change the state. |
| **Copying it** | Copy freely. | An unknown quantum state can't be copied. This is called the **no-cloning theorem**. |
| **Environment** | Robust at room temperature. Small disturbances are easily corrected. | Fragile. Heat, vibration, and stray fields gradually destroy the quantum state, a process called **decoherence**. |
| **Possible states** | 0 or 1. | 0, 1, or any superposition, but every measurement still gives only 0 or 1. |

Classical bits in many electronic circuits are represented by voltage levels, and the circuits are designed to distinguish those levels reliably despite small disturbances. A qubit's power comes from preserving the delicate behavior of a single quantum system, which is exactly what makes qubits hard to build

## Apply gates and measure results

A **quantum gate** changes a qubit's state. It doesn't reveal that state. Measurement produces a classical result and can also change the state. In a broad sense, preparation, gates, and measurement are all operations on a quantum system, but measurement is distinct from an ordinary quantum gate.

A basic quantum experiment follows three steps:

1. Prepare one or more qubits.
2. Apply quantum gates.
3. Measure the qubits.

Classical software can then collect and process the measurement results.

![Diagram showing the steps of a quantum experiment: prepare a qubit, apply quantum gates, measure the qubit, and obtain a classical result of 0 or 1.](../media/prepare-gate-measure.png)

### Example: the X gate

One simple quantum gate is the X gate. A classical NOT operation flips a bit: 0 becomes 1, and 1 becomes 0. The X gate similarly flips the basic states of a qubit:

| State before X | State after X | Measurement result |
| --- | --- | --- |
| State 0 | State 1 | Always 1 |
| State 1 | State 0 | Always 0 |

For the basic states 0 and 1, X behaves like the classical NOT operation. But X also acts on superpositions, which a classical bit can't represent. It swaps the amplitudes for 0 and 1. For example, a qubit with a 90% chance of measuring 0 and a 10% chance of measuring 1 becomes a qubit with a 10% chance of measuring 0 and a 90% chance of measuring 1.

Notice that applying X doesn't tell you anything about the qubit. It only changes the state. You still need a measurement to get a result.

For example, in some trapped-ion qubits, a carefully timed pulse of light can drive a transition between the two energy levels used to represent 0 and 1. Other qubit types can implement X differently. You'll explore physical implementations in the unit "Connect physics, hardware, and software." A quantum program describes the logical X operation; the hardware-specific controls implement it.

### Measurement in an experiment

In an ideal standard measurement, the qubit is left in the state that matches the result. If the result is 0 and no gate changes the qubit afterward, measuring it again also produces 0. This matches the repeatability of the Stern–Gerlach experiment.

To estimate the measurement probabilities of a superposition, repeat the entire experiment with a freshly prepared qubit each time. A 50% probability means that many repetitions should produce roughly equal numbers of 0 and 1 results. A small sample won't necessarily divide exactly in half.

## Connect the layers: a quantum random bit

| Layer | A quantum random bit |
| --- | --- |
| **Physics** | A spin prepared horizontally and then measured vertically is up or down with equal probability. |
| **Hardware** | The control system prepares a qubit in state 0, applies a control pulse that rotates it into an equal superposition, and then measures it. |
| **Software** | AA quantum program describes the steps: prepare a qubit in state 0, apply the Hadamard gate (H), and measure the qubit. |

![Diagram of a quantum random bit described in three layers.](../media/quantum-random-bit.png)

The software describes logical steps; hardware carries them out using controls that depend on the physical device. You'll study the H gate in the next unit.

If these steps are repeated many times, each time with a freshly prepared state, about half of the ideal results are 0 and about half are 1. A simulator can model this distribution, and a quantum device can produce measurement results from a physical qubit.

> [!NOTE]
> A simulator typically uses pseudorandom numbers to imitate measurements, while measuring a qubit on quantum hardware can produce truly random outcomes.

> ### Check your understanding
>
> After measuring 0, can you measure the unchanged qubit again to discover another stored value?
>
> ***Answer:** No. In an ideal experiment, the next measurement also produces 0. To collect another result from the original superposition, you must prepare the state again and repeat the experiment.*

> Why can't you make several copies of a qubit's unknown state and measure each copy to learn the state exactly?
>
> ***Answer:** The no-cloning theorem says that an unknown quantum state can't be copied. You can only learn about a state by preparing it many times and measuring each fresh preparation.*

::: zone-end
