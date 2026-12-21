PyTorch, in common with other deep learning frameworks like TensorFlow, is designed to scale across multiple processors (CPUs or GPUs) on a single computer. In most cases, this approach to scaling *up* by using computers with more or faster processors provides adequate training performance.

However, when you need to work with complex neural networks or large volumes of training data, you can benefit from Apache Spark's inherent ability to scale *out* processing tasks across multiple worker nodes.

Azure Databricks uses Spark clusters that can include multiple worker nodes. To make optimal use of those clusters, you can use **TorchDistributor**, an open-source library that enables you to distribute PyTorch training jobs across the nodes in a cluster. TorchDistributor is available on Databricks Runtime ML 13.0 and above.

When you already trained a model with PyTorch, you can convert your single process training to distributed training with TorchDistributor by:

1. **Adapt your existing code**: Modify your single-node training code to be compatible with distributed training. Ensure that your training logic is encapsulated within a single function.
1. **Move imports within the training function**: Place necessary imports, such as `import torch`, inside the training function to avoid common pickling errors.
1. **Prepare the training function**: Include your model, optimizer, loss function, and training loop within the training function. Ensure that the model and data are moved to the appropriate device (CPU or GPU).
1. **Instantiate and run TorchDistributor**: Create an instance of `TorchDistributor` with the desired parameters and call `.run(*args)` to launch the distributed training.

## Adapt your existing code

Put the training code and its imports inside a function that each worker runs. In this CPU example, each process sees the same dataset but uses `DistributedSampler` to train on a different subset. `DistributedDataParallel` synchronizes model gradients across processes.

```python
def train_model():
    import torch
    import torch.distributed as dist
    import torch.nn as nn
    from torch.nn.parallel import DistributedDataParallel
    from torch.optim import SGD
    from torch.utils.data import DataLoader, DistributedSampler, TensorDataset

    dist.init_process_group("gloo")
    generator = torch.Generator().manual_seed(42)
    inputs = torch.randn(100, 10, generator=generator)
    targets = inputs.sum(dim=1, keepdim=True)
    dataset = TensorDataset(inputs, targets)
    sampler = DistributedSampler(dataset)
    dataloader = DataLoader(dataset, batch_size=10, sampler=sampler)

    model = DistributedDataParallel(nn.Linear(10, 1))
    optimizer = SGD(model.parameters(), lr=0.01)
    loss_fn = nn.MSELoss()

    for epoch in range(10):
        sampler.set_epoch(epoch)
        for inputs, targets in dataloader:
            optimizer.zero_grad()
            outputs = model(inputs)
            loss = loss_fn(outputs, targets)
            loss.backward()
            optimizer.step()

    dist.destroy_process_group()
```

## Instantiate and run TorchDistributor

Create an instance of `TorchDistributor` and call `.run()` with the training function. This example requires classic compute with at least two available Spark task slots.

```python
from pyspark.ml.torch.distributor import TorchDistributor

distributor = TorchDistributor(num_processes=2, local_mode=False, use_gpu=False)
distributor.run(train_model)
```

## Monitor and evaluate your training job

Use the compute metrics to monitor resource use. To evaluate the model after a distributed run, save a checkpoint from rank zero in the training function, then load it in a separate evaluation step and use a held-out dataset.

> [!Tip]
> Learn more about [distributed training with TorchDistributor](/azure/databricks/machine-learning/train-model/distributed-training/spark-pytorch-distributor?azure-portal=true).
