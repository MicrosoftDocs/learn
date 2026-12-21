::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=a9debe62-6b21-4020-8d63-4dd7e0b3175c]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Quantum physics describes the behavior of matter and energy at very small scales, including atoms and electrons. Chemistry is ultimately a story about electrons: where they're likely to be found, how strongly they're bound, and how they rearrange when molecules react. That behavior determines properties such as a molecule's energy, stability, color, and reactivity.

Computer simulations help researchers study these properties before running a physical experiment. For example, a simulation might compare two candidate molecular structures or investigate how a catalyst could affect a reaction.

Classical computers already perform many useful molecular and materials simulations. However, some quantum systems become extremely difficult to simulate as their size and complexity increase. This unit explains why..

> **New terms ahead.** This unit gives a first, intuitive look at four terms: *qubit*, *measurement*, *quantum state*, and *amplitude*. You don't need to master them yet. A rough idea is enough for now. The next unit, "Compare bits and qubits," explains qubits and measurement in detail, and the unit after that, "Explain superposition, measurement, and interference," explains amplitudes.

## A first look at qubits

A classical **bit** is like a light switch: it's either off (0) or on (1). To describe ten switches, you just list ten values, one for each switch.

A **qubit** is the quantum version of a bit. It's a tiny physical object, such as a single electron or atom, that a quantum computer uses to hold information.

To get information out of a qubit, you **measure** it. For now, think of measurement as checking the qubit to get a definite answer. Every measurement gives either 0 or 1, just like reading a bit.

The surprising part is what happens *before* you measure. A qubit doesn't have to be definitely 0 or definitely 1. It can be in a combination of both, where each result has some chance of appearing when you measure.

Because a qubit can be more than just "0" or "1," you need a fuller description of it:

- The **quantum state** describes a qubit, or a group of qubits. It contains the information needed to predict possible measurement results and their probabilities.
- For the simple states in this module, the quantum state of one qubit is described by two numbers: one for result 0 and one for result 1. These numbers are called **amplitudes**. For now, think of each amplitude as a weight that determines how likely its result is. Amplitudes turn out to be more interesting than simple chances, as you'll see later in the module

## Why the description grows so fast

When you group qubits together, the quantum state needs one amplitude for every possible *pattern* of results, not just one per qubit.

For example, two qubits can be measured as 00, 01, 10, or 11. The quantum state of the pair needs four amplitudes, one for each pattern. Why not just two numbers for each qubit separately? Because qubits can become linked, so that the result of one depends on the result of the other. When that happens, you can't describe each qubit on its own, and only the full list of patterns captures the whole state. You'll explore this linking, called *entanglement*, later in the module.

Compare the number of values needed to describe light switches and qubits:

| Number of switches or qubits | Possible results when measured | Values to describe the switches | Amplitudes to describe the qubits exactly |
| ---: | --- | ---: | ---: |
| 1 | 0, 1 | 1 | 2 |
| 2 | 00, 01, 10, 11 | 2 | 4 |
| 3 | 000 through 111 | 3 | 8 |
| 10 | 0000000000 through 1111111111 | 10 | 1,024 |
| 50 | ... | 50 | about 1,000,000,000,000,000 |

Each additional classical bit adds one value to a particular bit pattern. Each additional qubit doubles the number of amplitudes in this full representation. Classical simulators can use different techniques to model quantum systems; some take advantage of structure or approximations rather than explicitly representing every amplitude.

Electrons in a molecule follow quantum rules too. As a molecule becomes more complex, its quantum behavior can become very difficult to simulate exactly.

This growth doesn't make every quantum system impossible to simulate classically. Researchers use clever approximations to simulate many important systems successfully. Quantum computers are interesting for the cases where those approximations break down.

## Use quantum systems to study quantum behavior

In 1981, physicist Richard Feynman pointed out that nature itself isn't classical, so a computer built from quantum parts might be the natural tool for simulating it:

> "Nature isn't classical ... and if you want to make a simulation of nature, you'd better make it quantum mechanical."

nstead of storing a huge list of amplitudes in classical memory, a quantum computer is a controllable quantum system. Its qubits physically hold the quantum state. A quantum algorithm, which is a step-by-step procedure for a quantum computer, changes that state using operations called quantum gates, and then measures the qubits to obtain an answer. You'll meet your first quantum gate in the next unit.

There's a catch. Measuring the qubits gives you only a pattern of 0s and 1s, not the full list of amplitudes. The algorithm must be designed so that this pattern provides useful information, such as an estimate of a molecule's energy.

To estimate probabilities or other quantities from measurements, you typically prepare the qubits and run the same quantum program many times. Each run is called a shot. The measurement results from those shots build up statistics that help estimate the quantity you want.

## Connect the layers

| Layer | In this unit |
| --- | --- |
| **Physics** | Electrons in molecules follow quantum rules. Describing them exactly requires a number of values that doubles with each added particle or qubit. |
| **Hardware** | A quantum computer holds the state in physical quantum objects, such as atoms or tiny circuits, instead of in a classical list of numbers. |
| **Software** | The Microsoft Quantum Development Kit (QDK) is a set of tools for writing quantum programs. It includes a *simulator*, a program that imitates a quantum computer by storing the full list of amplitudes on your ordinary computer. The simulator works well for small programs and shows the doubling problem directly: each added qubit doubles the memory it needs. |

## Other motivations

Quantum simulation is one important motivation. Researchers also study quantum algorithms for cryptography, search, optimization, and other tasks, and quantum computing is driving new fundamental physics experiments. All of these applications require suitable algorithms and sufficiently reliable quantum hardware, which you'll explore later in this module.

> ### Check your understanding
>
> A classical simulator stores 2 amplitudes for 1 qubit. How many does it store for 20 qubits?
>
> ***Answer:** 2 multiplied by itself 20 times, which is 1,048,576. Each added qubit doubles the requirement. By comparison, 20 light switches need only 20 values.*

::: zone-end
