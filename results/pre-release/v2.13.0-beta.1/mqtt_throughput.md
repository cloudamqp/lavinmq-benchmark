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

Benchmark results for AWS instance types with LavinMQ version v2.13.0-beta.1.

```shell
mqtt_bench.sh throughput -z 60 -x 1 -y 1 -s <size>
```

### Burstable General-Purpose

**t4g.micro** - 2 vCPU, 1 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           337,888 |           168,894 |        5.15 |        2.57 |
|    64 |           328,842 |           164,542 |       20.07 |       10.04 |
|   256 |           339,234 |           171,201 |       82.82 |       41.79 |
|   512 |           331,644 |           163,120 |      161.93 |       79.64 |
|  1024 |           331,854 |           166,681 |      324.07 |      162.77 |

**t4g.small** - 2 vCPU, 2 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           340,518 |           170,030 |        5.19 |        2.59 |
|    64 |           339,706 |           169,769 |       20.73 |       10.36 |
|   256 |           334,596 |           167,284 |       81.68 |       40.84 |
|   512 |           321,178 |           160,210 |      156.82 |       78.22 |
|  1024 |           320,150 |           160,902 |      312.64 |      157.13 |

**t4g.medium** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           339,992 |           170,000 |        5.18 |        2.59 |
|    64 |           331,184 |           165,665 |       20.21 |       10.11 |
|   256 |           317,310 |           158,701 |       77.46 |       38.74 |
|   512 |           328,900 |           164,458 |      160.59 |       80.30 |
|  1024 |           331,870 |           168,161 |      324.09 |      164.21 |

### Memory Optimized

**r7g.medium** - 1 vCPU, 8 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           327,420 |           163,644 |        4.99 |        2.49 |
|    64 |           304,114 |           151,957 |       18.56 |        9.27 |
|   256 |           282,358 |           141,161 |       68.93 |       34.46 |
|   512 |           311,250 |           155,587 |      151.97 |       75.97 |
|  1024 |           289,390 |           142,140 |      282.60 |      138.80 |

**r7g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           323,218 |           161,613 |        4.93 |        2.46 |
|    64 |           325,512 |           162,772 |       19.86 |        9.93 |
|   256 |           308,664 |           154,349 |       75.35 |       37.68 |
|   512 |           310,828 |           155,424 |      151.77 |       75.89 |
|  1024 |           313,120 |           156,557 |      305.78 |      152.88 |

**r7g.xlarge** - 4 vCPU, 32 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           334,318 |           167,098 |        5.10 |        2.54 |
|    64 |           320,878 |           161,143 |       19.58 |        9.83 |
|   256 |           308,616 |           154,324 |       75.34 |       37.67 |
|   512 |           315,374 |           157,600 |      153.99 |       76.95 |
|  1024 |           314,748 |           157,420 |      307.37 |      153.73 |

### CPU Optimized

**c8g.large** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton4)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           320,980 |           160,452 |        4.89 |        2.44 |
|    64 |           299,070 |           149,576 |       18.25 |        9.12 |
|   256 |           305,502 |           152,805 |       74.58 |       37.30 |
|   512 |           301,840 |           150,848 |      147.38 |       73.65 |
|  1024 |           309,052 |           154,518 |      301.80 |      150.89 |

**c7a.large** - 2 vCPU, 4 GiB RAM (AMD-based 4th gen EPYC)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           208,204 |           104,135 |        3.17 |        1.58 |
|    64 |           249,183 |           124,496 |       15.20 |        7.59 |
|   256 |           251,834 |           125,916 |       61.48 |       30.74 |
|   512 |           243,050 |           121,539 |      118.67 |       59.34 |
|  1024 |           253,798 |           126,686 |      247.84 |      123.71 |

### Storage Optimized

**i8g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton4, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           322,088 |           160,959 |        4.91 |        2.45 |
|    64 |           315,746 |           157,842 |       19.27 |        9.63 |
|   256 |           302,768 |           152,736 |       73.91 |       37.28 |
|   512 |           301,650 |           150,513 |      147.29 |       73.49 |
|  1024 |           291,300 |           145,731 |      284.47 |      142.31 |

**i7i.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon 5th gen, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           251,208 |           125,427 |        3.83 |        1.91 |
|    64 |           223,464 |           111,743 |       13.63 |        6.82 |
|   256 |           245,082 |           122,530 |       59.83 |       29.91 |
|   512 |           252,562 |           126,161 |      123.32 |       61.60 |
|  1024 |           255,150 |           127,571 |      249.16 |      124.58 |

### High Single-Threaded Performance

**z1d.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon Scalable)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           222,264 |           111,060 |        3.39 |        1.69 |
|    64 |           271,115 |           136,775 |       16.54 |        8.34 |
|   256 |           264,134 |           131,804 |       64.48 |       32.17 |
|   512 |           272,065 |           136,332 |      132.84 |       66.56 |
|  1024 |           247,932 |           124,365 |      242.12 |      121.45 |
