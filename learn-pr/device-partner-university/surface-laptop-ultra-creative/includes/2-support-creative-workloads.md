:::image type="content" border="true" source="../media/surface-laptop-ultra.png" alt-text="Photo of Microsoft Surface Laptop Ultra for Business on a smooth surface with a creative workflow on the screen.":::

Creative applications increasingly rely on both CPU and GPU resources to process large files, render visual content, and perform complex calculations.

The Central Processing Unit (CPU) handles general computing tasks, while the Graphics Processing Unit (GPU) is designed to perform many calculations at the same time.

Although GPUs are commonly associated with displaying graphics, they can also help accelerate demanding creative tasks such as video processing, 3D rendering, and AI-powered applications in software that supports GPU acceleration for those features.

Surface Laptop Ultra is powered by the NVIDIA RTX Spark superchip, combining an NVIDIA Grace CPU with Blackwell RTX graphics. This architecture supports several types of creative work.

Application support varies by version, plug-in, and peripheral. Surface Laptop Ultra uses an Arm-based architecture (to learn more, see [Windows on Arm documentation](/windows/arm/overview)). Windows 11 on Arm supports compatible x86 and x64 applications through emulation, but drivers must support Arm64. Before evaluating a workflow, verify the application's Windows on Arm support and the GPU-accelerated features it provides.

## Video production

:::image type="content" border="true" source="../media/video-production.png" alt-text="Photo of video production workflow on a computer screen.":::

Professional video editing often involves working with high-resolution footage, multiple video tracks, effects, and color adjustments. These operations can place substantial demands on several resources: the CPU and GPU, which decode footage and process effects and color adjustments, and memory, which holds large files and multiple video tracks at once.

NVIDIA RTX Spark supports hardware-accelerated video encoding and decoding, including support for working with 4:2:2 footage in compatible applications. Hardware acceleration allows supported applications to use dedicated processing capabilities for handling video rather than relying entirely on general-purpose CPU resources. Availability depends on the application, codec, and media format.

For creators, this can improve responsiveness when navigating a timeline and reduce processing time during supported export operations. Results vary by application, codec, media format, and project.

## 3D modeling and rendering

:::image type="content" border="true" source="../media/3d-modeling.png" alt-text="Illustration representing 3D modeling workflow on a computer screen.":::

3D workflows involve manipulating complex scenes containing geometry, materials, textures, and lighting. As scenes become more complex, the amount of information the computer must process can increase substantially.

In supported applications and rendering engines, RTX graphics can be used to work with complex visual scenes and produce renders. For example, a 3D artist might adjust a scene's materials and lighting, then use a supported GPU renderer to preview those changes before producing the final render. Support and results depend on the application, rendering engine, and scene complexity.

## AI-assisted creation

AI is becoming part of many creative workflows, helping professionals generate assets, experiment with ideas, and automate repetitive production tasks.

Surface Laptop Ultra supports NVIDIA CUDA (Compute Unified Device Architecture), NVIDIA's platform for using a GPU for general-purpose computing, not just graphics. CUDA allows compatible software to use GPU resources for demanding workloads.

>[!NOTE]
> CUDA is NVIDIA's platform for accelerated computing, providing the software layer that enables applications to harness the power of GPUs. Developers can program in languages such as C++, Python, and Fortran or use GPU-accelerated libraries and frameworks like PyTorch. This flexibility lets developers integrate GPU computing into any layer of their software stack to achieve optimal functionality and performance.

In a local AI workflow, a supported model runs on the device rather than on a remote service. Running locally doesn't mean every model uses the GPU for acceleration; that depends on the model, the tool, and the acceleration features it supports. Cloud-based AI features instead rely on processing provided by a remote service. CUDA availability does not guarantee that every AI tool can run locally; verify the tool's Windows on Arm support, model requirements, and supported acceleration features.

## Why unified memory matters

Surface Laptop Ultra offers configurations with up to 128 GB of unified memory. In systems with separate CPU and GPU resources, each component can have its own dedicated pool. Unifying memory instead provides a shared pool that can support processing, graphics, and AI workloads.

This can be particularly useful when a creator is working with large files, demanding applications, or multiple workflows at the same time.

For example, a designer might have a large 3D scene open while using an AI application to experiment with visual assets. A larger shared memory pool can provide additional capacity for these workloads without requiring the same separation between CPU and GPU memory. Memory capacity is only one factor in application performance, but it can become increasingly important as project complexity increases.
