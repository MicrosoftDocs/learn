::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=dc3b147e-e7a9-4b73-ab89-5ca36b50bf69]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

In the previous unit, you saw that a qubit can be in a superposition and that measuring it gives a random result. If that were the whole story, a qubit would be little more than a coin toss. This unit shows what makes superposition different: **interference**.

## Start with an experiment: three polarizing filters

Light is a convenient place to see quantum behavior, because a single particle of light, a **photon**, can act as a qubit. A photon's **polarization** is the direction in which its electric field vibrates. A polarizing filter, like the lens in polarized sunglasses, passes light polarized along its axis and blocks light polarized at right angles to it.

Try this sequence of experiments:

1. Place a vertical filter in a beam of light. Some light passes through, and it's now vertically polarized.
2. Add a horizontal filter behind it. No light gets through. The two filters are "crossed."
3. Now slide a third filter, tilted at 45°, *between* the other two. Light reappears.

![Diagram of the filtered light experiment.](../media/three-polarizing-filters.png)

How can adding a filter let *more* light through? Think about individual photons:

- After the vertical filter, every photon is in the "vertical" state.
- The 45° filter asks each photon a new question: are you polarized at 45° or at 135°? A vertical photon is in an equal superposition of these two answers, so each photon passes with 50% probability. Those that pass are now in the "45°" state. The filter's measurement erased the vertical information.
- The horizontal filter asks: are you horizontal or vertical? A 45° photon is an equal superposition of those two answers, so half of the remaining photons pass.

Ideally, one quarter of the light that left the first filter reaches the far side. The middle filter is a measurement in a different direction, and like the spin measurements in the previous unit, it changes the state.

## Amplitudes: numbers that can cancel

To explain what happens next, you need one more idea. A qubit's state is described by two numbers called **amplitudes**, one for state 0 and one for state 1.

- The **probability** of a measurement result is the *square* of its amplitude.
- The squared amplitudes always add up to 1, which is 100%.
- An amplitude can be **negative**.

For example, an equal superposition has amplitude +1/√2 for state 0 and +1/√2 for state 1. Since (+1/√2)² = 1/2, each result has a 50% probability. A different equal superposition has amplitudes +1/√2 and -1/√2. Because (-1/√2)² = 1/2 too, measuring it immediately gives the same 50/50 statistics.

Probabilities are never negative. Amplitude contributions can be positive or negative, so they can reinforce or cancel each other. This is a key difference between a superposition and an ordinary random bit.

> [!NOTE]
> In general, amplitudes can be complex numbers, and the probability is the square of an amplitude's magnitude. The difference between the two states above is called a relative phase. Signs alone are enough for every example in this module.

## The Hadamard gate

The **Hadamard gate**, abbreviated **H**, plays a role similar to the 45° filter. It translates between the "0 or 1" description of a qubit and a diagonal description, in the same way that the 45° filter translates between vertical/horizontal and diagonal polarization. Its effect on the two basic states is:

| Input state | Amplitude for 0 after H | Amplitude for 1 after H |
| --- | ---: | ---: |
| State 0 | +1/√2 | +1/√2 |
| State 1 | +1/√2 | **-1/√2** |

Both outputs have a 50% chance of measuring 0 or 1, but they differ by the sign of one amplitude.

## Compare one H gate with two H gates

Each row in the following diagram begins with a freshly prepared qubit in state 0.

![Diagram showing that one H gate creates an equal superposition, two uninterrupted H gates return the qubit to state 0, and  measuring between the gates changes the result of the experiment.](../media/one-h-two-h.png)

With one H gate, the qubit enters an equal superposition. The amplitudes for states 0 and 1 are both +1/√2. If you measure now, each result has probability (1/√2)² = 1/2, or 50%.

If you apply a second H gate without measuring between the gates, it reverses the first H gate. The qubit returns to state 0, so an ideal measurement gives 0 with certainty.

This reversal involves interference: the second H transforms the superposition so that contributions to the amplitude for state 0 reinforce, while contributions to the amplitude for state 1 cancel. Measuring between the gates changes the state and the final probabilities, as the next section explains.

## Measure between the gates

Now add a measurement between the two H gates, just like the middle polarizing filter:

1. Prepare the qubit in state 0.
2. Apply H.
3. Measure the qubit.
4. Apply H again.
5. Measure again.

The first measurement produces 0 or 1 and leaves the qubit in the state that matches that result. Applying H to either state gives equal probabilities, so the final result is 0 or 1 with equal probability.

The intermediate measurement prevents the interference that produced a certain result in the two-H experiment without a measurement. In the polarizer experiment, a middle measurement let light through. Here, a middle measurement changes the final probabilities. In both cases, a measurement changes what happens next.

## Why interference matters for algorithms

Many popular explanations say that a quantum computer "tries every answer at once." That's misleading. A superposition can involve many possibilities, but measurement returns only one of them, at random. On its own, that's no better than guessing.

ome quantum algorithms arrange gates so that amplitude contributions to useful outcomes reinforce while others cancel. Interference can make useful results more likely, although it doesn't guarantee a useful answer for every problem.

## Connect the layers: interference

| Layer | Two Hadamard gates |
| --- | --- |
| **Physics** | Amplitudes, unlike probabilities, can cancel. Polarized light and electron spin both show this behavior. |
| **Hardware** | Each gate is a carefully timed pulse of light or microwaves, as you'll see in a later unit. Errors in pulse timing or strength cause imperfect cancellation, so real hardware rarely gives exactly 100%. |
| **Software** | A Q# program for this experiment applies H twice and then measures. On a simulator, the QDK can also display the amplitudes at any step, which is impossible on real hardware. |

The following table compares the amplitudes in the ideal examples. The measurement column describes what you'd see if you measured at the indicated point:

| Step | Amplitude for 0 | Amplitude for 1 | Measurement result |
| --- | ---: | ---: | --- |
| After the first H | +1/√2 | +1/√2 | 0 or 1, 50% each |
| After the second H, without an intermediate measurement | +1 | 0 | Always 0 |
| After the second H, if the intermediate measurement was 0 | +1/√2 | +1/√2 | 0 or 1, 50% each |
| After the second H, if the intermediate measurement was 1 | +1/√2 | -1/√2 | 0 or 1, 50% each |

Some classical simulators can display the amplitudes they calculate. A single measurement on quantum hardware returns a classical result, not a display of the quantum state. Estimating a state requires many preparations and suitable measurements..

## Go further: rotate by any angle

H isn't the only way to create a superposition. Certain rotation gates turn a qubit's state by a chosen angle, allowing different measurement probabilities. For example, starting from state 0, a rotation about a suitable axis from 0° to 180° can gradually increase the chance of measuring 1. Further rotation doesn't necessarily continue to increase that chance.

> ### Check your understanding
>
> Two qubits each give 0 or 1 with 50% probability when measured immediately. One has amplitudes (+1/√2, +1/√2), and the other has (+1/√2, -1/√2). How could you tell them apart?
>
> ***Answer:** Apply H before measuring. The first qubit always gives 0, and the second always gives 1. The sign difference becomes a measurable difference through interference.*

::: zone-end
