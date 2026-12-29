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

Benchmark results for AWS instance types with LavinMQ version v2.12.2.

```shell
mqtt_bench.sh throughput -z 60 -x 1 -y 1 -s <size>
```

### Burstable General-Purpose

**t4g.micro** - 2 vCPU, 1 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           335,486 |           167,626 |        5.11 |        2.55 |
|    64 |           334,270 |           167,117 |       20.40 |       10.20 |
|   256 |           314,334 |           157,274 |       76.74 |       38.39 |
|   512 |           311,556 |           156,104 |      152.12 |       76.22 |
|  1024 |           328,792 |           166,320 |      321.08 |      162.42 |

**t4g.small** - 2 vCPU, 2 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           332,914 |           166,381 |        5.07 |        2.53 |
|    64 |           308,862 |           154,586 |       18.85 |        9.43 |
|   256 |           312,216 |           156,110 |       76.22 |       38.11 |
|   512 |           320,350 |           160,140 |      156.42 |       78.19 |
|  1024 |           303,646 |           151,578 |      296.52 |      148.02 |

**t4g.medium** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           338,788 |           169,486 |        5.16 |        2.58 |
|    64 |           320,692 |           160,479 |       19.57 |        9.79 |
|   256 |           327,104 |           163,525 |       79.85 |       39.92 |
|   512 |           311,586 |           155,713 |      152.14 |       76.03 |
|  1024 |           307,522 |           153,696 |      300.31 |      150.09 |

### Memory Optimized

**r7g.medium** - 1 vCPU, 8 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           327,846 |           163,196 |        5.00 |        2.49 |
|    64 |           310,688 |           155,257 |       18.96 |        9.47 |
|   256 |           318,794 |           159,386 |       77.83 |       38.91 |
|   512 |           302,428 |           151,156 |      147.66 |       73.80 |
|  1024 |           298,950 |           149,536 |      291.94 |      146.03 |

**r7g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           318,198 |           159,164 |        4.85 |        2.42 |
|    64 |           315,788 |           157,490 |       19.27 |        9.61 |
|   256 |           309,122 |           154,554 |       75.46 |       37.73 |
|   512 |           300,946 |           151,035 |      146.94 |       73.74 |
|  1024 |           290,724 |           145,506 |      283.91 |      142.09 |

**r7g.xlarge** - 4 vCPU, 32 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           333,656 |           166,869 |        5.09 |        2.54 |
|    64 |           325,110 |           162,550 |       19.84 |        9.92 |
|   256 |           314,304 |           157,139 |       76.73 |       38.36 |
|   512 |           323,820 |           162,337 |      158.11 |       79.26 |
|  1024 |           313,666 |           157,180 |      306.31 |      153.49 |

### CPU Optimized

**c8g.large** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton4)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           327,134 |           163,529 |        4.99 |        2.49 |
|    64 |           332,226 |           166,126 |       20.27 |       10.13 |
|   256 |           318,812 |           159,433 |       77.83 |       38.92 |
|   512 |           313,830 |           157,537 |      153.23 |       76.92 |
|  1024 |           292,886 |           146,417 |      286.02 |      142.98 |

**c7a.large** - 2 vCPU, 4 GiB RAM (AMD-based 4th gen EPYC)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           256,300 |           128,282 |        3.91 |        1.95 |
|    64 |           242,406 |           121,140 |       14.79 |        7.39 |
|   256 |           215,396 |           107,749 |       52.58 |       26.30 |
|   512 |           155,758 |            77,884 |       76.05 |       38.02 |
|  1024 |           209,894 |           104,942 |      204.97 |      102.48 |

### Storage Optimized

**i8g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton4, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           318,962 |           155,971 |        4.86 |        2.37 |
|    64 |           325,936 |           162,995 |       19.89 |        9.94 |
|   256 |           318,958 |           159,266 |       77.87 |       38.88 |
|   512 |           313,046 |           156,509 |      152.85 |       76.42 |
|  1024 |           306,327 |           152,369 |      299.14 |      148.79 |

**i7i.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon 5th gen, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           270,364 |           135,405 |        4.12 |        2.06 |
|    64 |           272,454 |           136,203 |       16.62 |        8.31 |
|   256 |           216,898 |            96,417 |       52.95 |       23.53 |
|   512 |           273,424 |           137,391 |      133.50 |       67.08 |
|  1024 |           241,708 |           120,858 |      236.04 |      118.02 |

### High Single-Threaded Performance

**z1d.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon Scalable)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           264,898 |           132,181 |        4.04 |        2.01 |
|    64 |           274,350 |           137,133 |       16.74 |        8.36 |
|   256 |           255,869 |           127,232 |       62.46 |       31.06 |
|   512 |           224,456 |           112,228 |      109.59 |       54.79 |
|  1024 |           267,326 |           133,711 |      261.06 |      130.57 |
