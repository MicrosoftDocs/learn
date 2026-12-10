::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=f990e3f8-e888-44ff-975c-c606cd630ff1]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Researchers and developers use today's quantum computers and classical simulators to study algorithms, investigate errors, and learn how quantum programs behave. Current hardware has limitations that affect the size and reliability of the computations it can perform.

Potential applications include chemistry, materials science, energy, and medicine. Even if useful quantum applications are developed, quantum computers aren't expected to replace classical computers. Future scientific work might combine quantum computing with high-performance computing and AI, using each where it is most useful.

## Understand hardware requirements

A **physical qubit** is a quantum system implemented in hardware, such as selected energy levels of a trapped ion or a superconducting circuit.

As you saw in the previous unit, noise and decoherence can affect physical qubits. Errors can occur during preparation, operations, measurement, or while qubits are idle. In a long computation, errors can accumulate, so reliable computation requires ways to reduce and correct them.

### Error correction without copying

Classical computers can protect a bit with redundancy. For example, instead of storing one 0, store three copies: 000. If one bit flips to produce 010, a majority vote still gives 0.

Quantum error correction faces two obstacles:

- The no-cloning theorem says that an unknown quantum state can't be copied.
- Directly measuring an unknown qubit generally changes its state and can destroy the superposition you want to preserve.

Instead of copying an unknown state, quantum error correction encodes its information across a physical system and checks for errors without directly measuring the encoded information.

For example, a simple bit-flip code encodes one qubit across three physical qubits. Encoded 0 corresponds to 000, and encoded 1 corresponds to 111. A superposition is encoded across both patterns. Helper qubits check whether neighboring pairs agree without revealing which encoded value is present.

If at most one of the three data qubits flips, and the checks are reliable, the pattern of disagreements indicates whether a flip occurred and which qubit needs correction. For example, a flip of the middle qubit makes both neighboring pairs disagree, whether the encoded value was 0 or 1. In the ideal code, these checks preserve the encoded superposition.

This simple code corrects a single bit-flip error, but it doesn't correct phase errors. More powerful codes can protect against both kinds of error, within the limits of the code.

A **logical qubit** encodes quantum information in a way that can protect it from errors, often using many physical qubits. Quantum error correction repeatedly checks for errors and applies corrections. Fault-tolerant computation aims to keep the calculation reliable even when its components are imperfect, using logical qubits together with protected operations.

![Diagram showing multiple noise-prone physical qubits encoded with error checks into one protected logical qubit.](../media/physical-to-logical-qubit.png)

## Connect the layers: estimating what's needed

| Layer | Fault tolerance |
| --- | --- |
| **Physics** | Noise and imperfect control can cause errors. Under suitable conditions, error-correcting codes can detect and correct errors without revealing the encoded information. |
| **Hardware** | Physical error rates, qubit connectivity, and the available controls affect the resources needed to protect logical qubits. |
| **Software** | A resource estimator uses an algorithm and assumptions about hardware to estimate resources, such as physical qubits and runtime, for a fault-tolerant computation. |

## Simulating molecules and materials

Quantum simulation helped motivate quantum computing. Quantum algorithms might eventually help estimate properties of molecules and materials, such as energy levels, reaction pathways, or how a catalyst works. Frequently discussed targets include:

- Catalysts for processes such as nitrogen fixation.
- Materials for batteries, solar cells, and superconductors.
- Molecules with strongly correlated electrons, which can challenge some classical approximations.

Quantum devices have been used to simulate very small molecules, such as hydrogen and lithium hydride, as demonstrations. Classical computers can handle these molecules, so these experiments test methods rather than demonstrate a practical advantage.

Classical methods already solve many important simulation problems. A useful quantum application would need an advantage for a specific calculation, accuracy requirement, and scale. Many proposed large-scale quantum simulations require fault-tolerant hardware that isn't available today.

## Factoring and cryptography

**Factoring** means finding whole numbers that multiply to produce another whole number. Multiplying two large prime numbers is straightforward, but no efficient classical algorithm is known for factoring sufficiently large RSA-like products. RSA and some other cryptographic systems rely on the difficulty of factoring.

Shor's quantum algorithm can factor large integers far more efficiently than the best known classical algorithms. It doesn't try every possible factor. Instead, it turns factoring into a problem of finding a repeating pattern. A quantum Fourier transform helps produce measurement results that classical processing can use to infer the pattern's period and, in suitable cases, recover factors.

Breaking practical RSA keys would require a large, reliable fault-tolerant quantum computer. Current quantum computers don't have that capability. Because encrypted data can be recorded today and decrypted later, organizations are adopting post-quantum cryptography: classical cryptographic algorithms designed to resist attacks by quantum as well as classical computers.

## Search and optimization

Grover's algorithm offers a quadratic improvement in the number of checks for certain unstructured search problems. For example, if one item matches among a million candidates, an ideal implementation uses roughly a thousand calls to a quantum checking routine, rather than up to a million classical checks.

This comparison counts calls to the checking routine, not the total work or elapsed time of an application. The routine must be implemented as a quantum circuit that can operate on superpositions, and costs such as accessing data, running gates, and correcting errors also matter. A reduction in checks doesn't automatically make the whole application faster.

Researchers also study quantum algorithms for optimization problems, such as scheduling and routing. Specialized devices called quantum annealers target certain optimization problems. There's no known general quantum speedup for every optimization problem; a proposed benefit needs to be evaluated for the specific problem and algorithm.

## Things quantum computers aren't expected to do

A quantum computer can in principle perform classical computations, but that doesn't make it a useful replacement for ordinary classical workloads. For example, quantum computers are not expected to:

- Replace classical computers for everyday tasks such as email, documents, games, or web browsing.
- "Try every answer at once and pick the best one." Measurement returns a result, and useful algorithms depend on carefully designed operations and interference.
- Solve every hard problem efficiently. Many problems are believed to remain hard even for quantum computers.

## Evaluate a proposed application

When assessing a potential quantum application, consider these questions:

- What result does the application need?
- Which quantum algorithm would produce that result, and how does it use interference?
- How would its total cost compare with the best relevant classical method?
- Does available hardware, including its error rates and number of logical qubits, meet the algorithm's requirements? If not, what does a resource estimate suggest it would need?

Small experiments are important for developing quantum computing. Practical advantage requires a suitable algorithm, reliable hardware, and a fair comparison with existing methods.

> ### Check your understanding
>
> A company announces a new device with more physical qubits than any before it. Does that mean it can run Shor's algorithm on real encryption keys?
>
> ***Answer:** Not necessarily. Breaking practical RSA keys requires a sufficiently large, reliable fault-tolerant computation. Whether a device can do that depends on its error rates, connectivity, error correction, and other resources—not only its physical-qubit count.*

::: zone-end
