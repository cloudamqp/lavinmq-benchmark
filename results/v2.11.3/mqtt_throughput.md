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

Benchmark results for AWS instance types with LavinMQ version v2.11.3.

```shell
mqtt_bench.sh throughput -z 60 -x 1 -y 1 -s <size>
```

### Burstable General-Purpose

**t4g.micro** - 2 vCPU, 1 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           345,960 |           174,046 |        5.27 |        2.65 |
|    64 |           341,852 |           186,766 |       20.86 |       11.39 |
|   256 |           343,922 |           175,005 |       83.96 |       42.72 |
|   512 |           318,522 |           163,566 |      155.52 |       79.86 |
|  1024 |           260,730 |           126,320 |      254.61 |      123.35 |

**t4g.small** - 2 vCPU, 2 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           335,143 |           177,688 |        5.11 |        2.71 |
|    64 |           359,602 |           187,427 |       21.94 |       11.43 |
|   256 |           344,634 |           172,838 |       84.13 |       42.19 |
|   512 |           309,268 |           153,881 |      151.00 |       75.13 |
|  1024 |           254,434 |           127,221 |      248.47 |      124.23 |

**t4g.medium** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           345,204 |           172,634 |        5.26 |        2.63 |
|    64 |           338,440 |           169,265 |       20.65 |       10.33 |
|   256 |           327,492 |           169,615 |       79.95 |       41.40 |
|   512 |           339,888 |           169,693 |      165.96 |       82.85 |
|  1024 |           269,138 |           132,516 |      262.83 |      129.41 |

### Memory Optimized

**r7g.medium** - 1 vCPU, 8 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           338,986 |           169,445 |        5.17 |        2.58 |
|    64 |           329,474 |           164,650 |       20.10 |       10.04 |
|   256 |           315,144 |           157,598 |       76.93 |       38.47 |
|   512 |           318,302 |           159,118 |      155.42 |       77.69 |
|  1024 |           318,448 |           159,130 |      310.98 |      155.40 |

**r7g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           334,116 |           167,186 |        5.09 |        2.55 |
|    64 |           325,474 |           162,522 |       19.86 |        9.91 |
|   256 |           324,266 |           162,117 |       79.16 |       39.57 |
|   512 |           320,954 |           160,470 |      156.71 |       78.35 |
|  1024 |           307,336 |           153,733 |      300.13 |      150.12 |

**r7g.xlarge** - 4 vCPU, 32 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           352,438 |           176,251 |        5.37 |        2.68 |
|    64 |           339,442 |           170,030 |       20.71 |       10.37 |
|   256 |           319,046 |           159,559 |       77.89 |       38.95 |
|   512 |           300,872 |           150,363 |      146.91 |       73.41 |
|  1024 |           306,840 |           153,432 |      299.64 |      149.83 |

### CPU Optimized

**c8g.large** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton4)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           341,842 |           170,948 |        5.21 |        2.60 |
|    64 |           341,782 |           170,922 |       20.86 |       10.43 |
|   256 |           335,142 |           167,552 |       81.82 |       40.90 |
|   512 |           277,922 |           138,974 |      135.70 |       67.85 |
|  1024 |           328,748 |           164,382 |      321.04 |      160.52 |

**c7a.large** - 2 vCPU, 4 GiB RAM (AMD-based 4th gen EPYC)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           256,284 |           128,154 |        3.91 |        1.95 |
|    64 |           259,768 |           129,649 |       15.85 |        7.91 |
|   256 |           261,354 |           130,664 |       63.80 |       31.90 |
|   512 |           202,216 |           101,109 |       98.73 |       49.36 |
|  1024 |           185,028 |            92,479 |      180.69 |       90.31 |

### Storage Optimized

**i8g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton4, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           340,192 |           170,121 |        5.19 |        2.59 |
|    64 |           318,240 |           159,005 |       19.42 |        9.70 |
|   256 |           314,692 |           157,339 |       76.82 |       38.41 |
|   512 |           321,622 |           160,855 |      157.04 |       78.54 |
|  1024 |           320,738 |           160,348 |      313.22 |      156.58 |

**i7i.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon 5th gen, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           258,152 |           129,043 |        3.93 |        1.96 |
|    64 |           197,862 |            98,801 |       12.07 |        6.03 |
|   256 |           163,254 |            81,597 |       39.85 |       19.92 |
|   512 |           238,030 |           118,955 |      116.22 |       58.08 |
|  1024 |           247,246 |           123,625 |      241.45 |      120.72 |

### High Single-Threaded Performance

**z1d.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon Scalable)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           258,816 |           128,143 |        3.94 |        1.95 |
|    64 |           260,800 |           130,273 |       15.91 |        7.95 |
|   256 |           201,834 |           100,722 |       49.27 |       24.59 |
|   512 |           274,606 |           137,293 |      134.08 |       67.03 |
|  1024 |           246,528 |           123,255 |      240.75 |      120.36 |
