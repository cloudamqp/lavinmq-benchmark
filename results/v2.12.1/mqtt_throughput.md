# LavinMQ MQTT Throughput Results

## Benchmark Setup

- Network (VPC, internet gateway, subnet, route table, route table associated, ingress rule)
- Benchmark-broker (AWS instance, public IP)
- Benchmark-loadgen (AWS instance, public IP)

Load generator -> MQTT-URL (broker private IP) -> Broker

## Table Headers

- **Size**: Message size in bytes
- **Avg. Publish Rate**: Average publish rate in msgs/s
- **Avg. Consume Rate**: Average consume rate in msgs/s
- **Publish BW**: Publish bandwidth in MiB/s
- **Consume BW**: Consume bandwidth in MiB/s

## AWS Instance Types

Benchmark results for AWS instance types with LavinMQ version v2.12.1.

```shell
mqtt_bench.sh throughput -z 60 -x 1 -y 1 -s <size>
```

### Burstable General-Purpose

**t4g.micro** - 2 vCPU, 1 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           348,650 |           174,331 |        5.31 |        2.66 |
|    64 |           333,850 |           166,909 |       20.37 |       10.18 |
|   256 |           327,256 |           163,707 |       79.89 |       39.96 |
|   512 |           337,578 |           168,468 |      164.83 |       82.25 |
|  1024 |           340,116 |           170,100 |      332.14 |      166.11 |

**t4g.small** - 2 vCPU, 2 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           343,068 |           171,418 |        5.23 |        2.61 |
|    64 |           346,236 |           173,102 |       21.13 |       10.56 |
|   256 |           337,348 |           168,725 |       82.36 |       41.19 |
|   512 |           329,536 |           169,554 |      160.90 |       82.79 |
|  1024 |           335,416 |           167,832 |      327.55 |      163.89 |

**t4g.medium** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           335,530 |           167,774 |        5.11 |        2.56 |
|    64 |           339,196 |           169,570 |       20.70 |       10.34 |
|   256 |           322,246 |           161,038 |       78.67 |       39.31 |
|   512 |           315,652 |           157,806 |      154.12 |       77.05 |
|  1024 |           300,050 |           150,048 |      293.01 |      146.53 |

### Memory Optimized

**r7g.medium** - 1 vCPU, 8 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           325,612 |           162,846 |        4.96 |        2.48 |
|    64 |           321,340 |           160,647 |       19.61 |        9.80 |
|   256 |           316,334 |           158,167 |       77.22 |       38.61 |
|   512 |           312,256 |           156,159 |      152.46 |       76.24 |
|  1024 |           294,532 |           147,280 |      287.62 |      143.82 |

**r7g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           329,057 |           164,443 |        5.02 |        2.50 |
|    64 |           336,772 |           168,264 |       20.55 |       10.27 |
|   256 |           326,034 |           162,963 |       79.59 |       39.78 |
|   512 |           310,054 |           155,019 |      151.39 |       75.69 |
|  1024 |           298,778 |           149,435 |      291.77 |      145.93 |

**r7g.xlarge** - 4 vCPU, 32 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           337,304 |           164,894 |        5.14 |        2.51 |
|    64 |           332,368 |           166,236 |       20.28 |       10.14 |
|   256 |           328,164 |           164,073 |       80.11 |       40.05 |
|   512 |           322,008 |           161,253 |      157.23 |       78.73 |
|  1024 |           316,380 |           158,395 |      308.96 |      154.68 |

### CPU Optimized

**c8g.large** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton4)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           339,512 |           169,858 |        5.18 |        2.59 |
|    64 |           328,106 |           164,063 |       20.02 |       10.01 |
|   256 |           331,660 |           165,829 |       80.97 |       40.48 |
|   512 |           326,538 |           163,357 |      159.44 |       79.76 |
|  1024 |           319,416 |           159,675 |      311.92 |      155.93 |

**c7a.large** - 2 vCPU, 4 GiB RAM (AMD-based 4th gen EPYC)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           266,602 |           133,297 |        4.06 |        2.03 |
|    64 |           254,954 |           126,786 |       15.56 |        7.73 |
|   256 |           268,856 |           134,131 |       65.63 |       32.74 |
|   512 |           266,698 |           133,354 |      130.22 |       65.11 |
|  1024 |           253,086 |           126,506 |      247.15 |      123.54 |

### Storage Optimized

**i8g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton4, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           342,714 |           171,369 |        5.22 |        2.61 |
|    64 |           340,226 |           170,106 |       20.76 |       10.38 |
|   256 |           314,020 |           157,082 |       76.66 |       38.35 |
|   512 |           324,816 |           162,270 |      158.60 |       79.23 |
|  1024 |           322,650 |           161,325 |      315.08 |      157.54 |

**i7i.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon 5th gen, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           232,674 |           117,423 |        3.55 |        1.79 |
|    64 |           176,299 |            87,984 |       10.76 |        5.37 |
|   256 |           269,122 |           134,072 |       65.70 |       32.73 |
|   512 |           244,264 |           122,298 |      119.26 |       59.71 |
|  1024 |           233,032 |           116,689 |      227.57 |      113.95 |

### High Single-Threaded Performance

**z1d.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon Scalable)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           259,292 |           129,652 |        3.95 |        1.97 |
|    64 |           259,442 |           129,730 |       15.83 |        7.91 |
|   256 |           254,348 |           126,509 |       62.09 |       30.88 |
|   512 |           273,845 |           136,915 |      133.71 |       66.85 |
|  1024 |           213,630 |           106,755 |      208.62 |      104.25 |
