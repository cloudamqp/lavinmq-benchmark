# LavinMQ Throughput Results

## Benchmark Setup

- Network (VPC, internet gateway, subnet, route table, route table associated, ingress rule)
- Benchmark-broker (AWS instance, public IP)
- Benchmark-loadgen (AWS instance, public IP)

Load generator -> AMQP-URL (broker private IP) -> Broker

## Table Headers

- **Size**: Message size in bytes
- **Avg. Publish Rate**: Average publish rate in msgs/s
- **Avg. Consume Rate**: Average consume rate in msgs/s
- **Publish BW**: Publish bandwidth in MiB/s
- **Consume BW**: Consume bandwidth in MiB/s

## AWS Instance Types

Benchmark results for AWS instance types with LavinMQ version v2.12.0.

```shell
lavinmqperf throughput -z 60 -x 1 -y 1 -s <size>
```

### Burstable General-Purpose

**t4g.micro** - 2 vCPU, 1 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           457,008 |           456,796 |        6.97 |        6.97 |
|    64 |           423,668 |           423,542 |       25.85 |       25.85 |
|   256 |           337,650 |           337,592 |       82.43 |       82.41 |
|   512 |           279,377 |           279,313 |      136.41 |      136.38 |
|  1024 |           195,772 |           195,750 |      191.18 |      191.16 |
|  4096 |            79,189 |            79,166 |      309.33 |      309.24 |
| 16384 |            21,586 |            21,577 |      337.28 |      337.14 |

**t4g.medium** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           461,796 |           461,528 |        7.04 |        7.04 |
|    64 |           408,929 |           408,800 |       24.95 |       24.95 |
|   256 |           339,181 |           339,104 |       82.80 |       82.78 |
|   512 |           266,495 |           266,454 |      130.12 |      130.10 |
|  1024 |           180,443 |           180,414 |      176.21 |      176.18 |
|  4096 |            76,111 |            76,090 |      297.30 |      297.22 |
| 16384 |            21,821 |            21,813 |      340.95 |      340.82 |
| 65536 |             7,311 |             7,309 |      456.93 |      456.81 |

### Memory Optimized

**r7g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           714,647 |           714,500 |       10.90 |       10.90 |
|    64 |           680,645 |           680,547 |       41.54 |       41.53 |
|   256 |           558,527 |           558,479 |      136.35 |      136.34 |
|   512 |           459,307 |           459,265 |      224.27 |      224.25 |
|  1024 |           342,914 |           342,893 |      334.87 |      334.85 |
|  4096 |           140,631 |           140,623 |      549.33 |      549.30 |
| 16384 |            37,341 |            37,334 |      583.45 |      583.34 |
| 65536 |             9,460 |             9,458 |      591.25 |      591.12 |

**r7g.xlarge** - 4 vCPU, 32 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           730,263 |           730,085 |       11.14 |       11.14 |
|    64 |           690,723 |           690,583 |       42.15 |       42.14 |
|   256 |           574,177 |           574,104 |      140.17 |      140.16 |
|   512 |           481,889 |           481,857 |      235.29 |      235.28 |
|  1024 |           369,318 |           369,284 |      360.66 |      360.62 |
|  4096 |           139,522 |           139,484 |      545.00 |      544.85 |
| 16384 |            37,747 |            37,725 |      589.79 |      589.45 |
| 65536 |             9,461 |             9,459 |      591.31 |      591.18 |

### Storage Optimized

**i7i.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon 5th gen, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           706,531 |           706,527 |       10.78 |       10.78 |
|    64 |           692,642 |           692,636 |       42.27 |       42.27 |
|   256 |           632,240 |           632,130 |      154.35 |      154.32 |
|   512 |           536,987 |           536,897 |      262.20 |      262.15 |
|  1024 |           391,953 |           391,627 |      382.76 |      382.44 |
|  4096 |           100,095 |           100,061 |      390.99 |      390.86 |
| 16384 |            25,159 |            25,153 |      393.10 |      393.01 |
| 65536 |             6,301 |             6,298 |      393.81 |      393.62 |
