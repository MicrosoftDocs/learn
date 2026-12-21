::: zone pivot="video"

>[!VIDEO https://learn-video.azurefd.net/vod/player?id=b1ee81fb-2de3-41a9-96ab-1581dd687e52]

> [!TIP]
> See the **Text and images** tab for more details!

::: zone-end

::: zone pivot="text"

Electrons bound in an atom occupy specific, separate energy levels, like rungs on a ladder with no footholds in between. This quantization is related to the discrete measurement results you saw in the Stern-Gerlach experiment.

Electromagnetic radiation can drive transitions between energy levels. Visible light and microwaves are both forms of electromagnetic radiation: microwaves are also light, at a different frequency. For a simple resonant transition, the energy of a photon matches the gap between the levels. This matching is called resonance.

Some qubits use two controllable energy levels as states 0 and 1. For one such qubit, a suitable resonant pulse can control the state:

- A full **π pulse** with an appropriate phase can implement an X gate, flipping state 0 to state 1 or state 1 to state 0.
- Starting in state 0, applying the same constant-strength pulse for half as long can create an equal superposition. This isn't necessarily the same operation as an H gate.
- Changing the pulse's duration, strength, or phase can change how it rotates the qubit's state.

![Diagram of a two-level energy ladder labeled 0 and 1, connected by a wavy resonant-pulse arrow.](../media/resonant-pulse-energy-levels.png)

This is one example of a physical implementation. A quantum gate describes an operation on a quantum state; different hardware types can implement gates in different ways.

## Hardware: different ways to build a qubit

Engineers are pursuing several physical systems as qubits. Each approach needs a way to prepare and control qubits, create interactions or correlations between them, and measure results. The physical methods differ.

| Qubit type | What represents the qubit | Example control and measurement | Operating conditions |
| --- | --- | --- | --- |
| **Trapped ions** | Selected states of an electrically charged atom held in a trap. | Laser or microwave control; fluorescence can reveal the state. Ions can be coupled through shared motion. | Ultra-high vacuum and laser cooling. |
| **Superconducting circuits** | Selected energy levels of a tiny electrical circuit containing a Josephson junction. | Microwave control and readout through connected circuits. | A dilution refrigerator close to absolute zero. |
| **Neutral atoms** | Selected states of uncharged atoms held in optical tweezers. | Laser control and fluorescence imaging. Interactions between excited atoms can entangle them. | Vacuum and laser cooling. |
| **Photons** | A property of single particles of light, such as polarization or path. | Optical elements can change the state; single-photon detectors measure it. | Photons can travel at room temperature, although some sources and detectors require cooling. |
| **Spin qubits in silicon** | The spin states of an electron confined in a nanoscale structure. | Microwave or electrical control; spin information can be converted into a charge signal for readout. | Very low temperatures. |
| **Topological qubits** | Aims to encode quantum information in special states in engineered superconductor-semiconductor devices, with the goal of protection against some local disturbances. | Researchers investigate electrical measurements and measurement-based control. | Very low temperatures. Microsoft announced Majorana 1 in 2025 and Majorana 2 in 2026. This approach remains under development. |

Each approach involves trade-offs in control, noise, connectivity, and operating conditions. Software describes the computation at a level that can be translated for compatible devices.

### Measurement is a physical interaction

In the Stern-Gerlach experiment, measuring spin meant letting a magnetic field push the atom up or down. Qubit hardware also uses physical interactions to produce a readable signal, such as detected light, an electrical charge, or a microwave signal. Measurement can change the quantum state, and some measurement methods can destroy the qubit.

### Protect qubits from noise

Unwanted interactions with the environment can disturb a qubit's state. Heat, vibration, and electric or magnetic noise can contribute to errors and decoherence, which degrades the coherence needed for quantum computations.

Hardware engineering is a balancing act. Qubits must be protected well enough to preserve their state, yet controlled well enough to interact and be measured. Many technologies use very low temperatures or vacuum; the conditions depend on the physical system. Error correction, described in the next unit, is one way researchers work toward reliable computation.

## Software: from a program to results

A quantum program describes operations such as preparing qubits, applying gates, and measuring. To run a compatible program on hardware:

1. Software translates its logical operations into operations supported by the device.
1. Device controls implement those operations on physical qubits.
1. Readout hardware measures the qubits and returns classical results.
1. The program can be repeated for many shots, and classical software collects and analyzes the results.

![A diagram of the  workflow across software, classical control hardware, and quantum hardware and physics.](../media/qsharp-to-physical-qubits.png)

AA classical computer is involved throughout this process. Quantum hardware often works alongside classical software that prepares the work, controls the device, and interprets results.

### Ways to explore a quantum program

| Approach | What it does | What it's useful for |
| --- | --- | --- |
| **Simulation** | Uses a classical computer to model quantum behavior. Different simulators use different techniques and have different capabilities. | Learning, testing, and exploring compatible programs. |
| **Quantum hardware** | Runs a compatible program on physical qubits through a hardware provider. | Experiments with physical devices and their real-world noise. |
| **Resource estimation** | stimates resources, such as physical qubits and runtime, under assumptions about a future machine. | Planning algorithms for error-corrected hardware. |

## Connect the layers: one table for the whole module

| What the program describes | What the hardware does | The physics behind it |
| --- | --- | --- |
| **Prepare a qubit** | Initializes a physical system in a suitable state. | SThe system is prepared in a state used to represent 0. |
| **Apply a gate such as X or H** | Uses device-specific controls to implement the operation. | The operation can change the state's amplitudes and their relative phases. |
| **Entangle two qubits** | Uses a suitable joint operation or shared quantum resource. | The qubits can form an entangled joint state. |
| **Measure** | Produces a readable signal and records a classical result. | Measurement outcomes have probabilities and measurement can change the state. |
| **Repeat the program** | Prepares, runs, and measures the system for each shot. | Repeated measurements provide statistics about the results. |

> ### Check your understanding
>
> In the energy-level example, how can the same resonant control create a flip or an equal superposition from state 0?
>
> ***Answer:** With a suitable constant-strength pulse, a full π pulse can flip the qubit. A pulse applied for half as long can create an equal superposition. The details depend on the hardware.*
>
> Why doesn't one measurement on quantum hardware reveal a qubit's amplitudes?
>
> ***Answer**: A measurement returns a classical outcome, not the full quantum state. Repeating measurements on identically prepared qubits in suitable bases can help estimate the state. Some simulators can display the state they calculate.*

::: zone-end
