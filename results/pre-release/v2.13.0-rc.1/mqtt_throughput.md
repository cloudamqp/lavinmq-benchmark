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

Benchmark results for AWS instance types with LavinMQ version v2.13.0-rc.1.

```shell
mqtt_bench.sh throughput -z 60 -x 1 -y 1 -s <size>
```

### Burstable General-Purpose

**t4g.micro** - 2 vCPU, 1 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           339,348 |           169,788 |        5.17 |        2.59 |
|    64 |           337,174 |           168,678 |       20.57 |       10.29 |
|   256 |           322,188 |           160,999 |       78.65 |       39.30 |
|   512 |           317,112 |           158,586 |      154.83 |       77.43 |
|  1024 |           329,240 |           166,002 |      321.52 |      162.11 |

**t4g.small** - 2 vCPU, 2 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           332,708 |           166,339 |        5.07 |        2.53 |
|    64 |           330,858 |           165,514 |       20.19 |       10.10 |
|   256 |           334,784 |           167,323 |       81.73 |       40.85 |
|   512 |           319,552 |           160,035 |      156.03 |       78.14 |
|  1024 |           338,214 |           168,210 |      330.28 |      164.26 |

**t4g.medium** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton2)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           343,744 |           171,696 |        5.24 |        2.61 |
|    64 |           332,082 |           166,125 |       20.26 |       10.13 |
|   256 |           318,704 |           159,351 |       77.80 |       38.90 |
|   512 |           321,196 |           160,570 |      156.83 |       78.40 |
|  1024 |           326,636 |           161,196 |      318.98 |      157.41 |

### Memory Optimized

**r7g.medium** - 1 vCPU, 8 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           337,162 |           167,367 |        5.14 |        2.55 |
|    64 |           308,154 |           154,063 |       18.80 |        9.40 |
|   256 |           308,550 |           154,181 |       75.32 |       37.64 |
|   512 |           327,362 |           163,842 |      159.84 |       80.00 |
|  1024 |           295,784 |           147,916 |      288.85 |      144.44 |

**r7g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           310,604 |           155,357 |        4.73 |        2.37 |
|    64 |           313,074 |           156,539 |       19.10 |        9.55 |
|   256 |           316,301 |           159,545 |       77.22 |       38.95 |
|   512 |           299,826 |           150,304 |      146.39 |       73.39 |
|  1024 |           310,602 |           155,342 |      303.32 |      151.70 |

**r7g.xlarge** - 4 vCPU, 32 GiB RAM (ARM-based AWS Graviton3)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           324,766 |           162,196 |        4.95 |        2.47 |
|    64 |           314,468 |           157,245 |       19.19 |        9.59 |
|   256 |           303,980 |           151,978 |       74.21 |       37.10 |
|   512 |           286,064 |           143,034 |      139.67 |       69.84 |
|  1024 |           291,116 |           145,514 |      284.29 |      142.10 |

### CPU Optimized

**c8g.large** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton4)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           321,950 |           160,975 |        4.91 |        2.45 |
|    64 |           324,408 |           162,180 |       19.80 |        9.89 |
|   256 |           337,728 |           170,368 |       82.45 |       41.59 |
|   512 |           304,379 |           151,746 |      148.62 |       74.09 |
|  1024 |           312,482 |           156,277 |      305.15 |      152.61 |

**c7a.large** - 2 vCPU, 4 GiB RAM (AMD-based 4th gen EPYC)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           221,818 |           110,865 |        3.38 |        1.69 |
|    64 |           230,978 |           115,391 |       14.09 |        7.04 |
|   256 |           251,332 |           125,733 |       61.36 |       30.69 |
|   512 |           241,914 |           120,874 |      118.12 |       59.02 |
|  1024 |           244,014 |           121,974 |      238.29 |      119.11 |

### Storage Optimized

**i8g.large** - 2 vCPU, 16 GiB RAM (ARM-based AWS Graviton4, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           328,648 |           162,842 |        5.01 |        2.48 |
|    64 |           309,048 |           154,473 |       18.86 |        9.42 |
|   256 |           328,506 |           164,252 |       80.20 |       40.10 |
|   512 |           320,804 |           160,422 |      156.64 |       78.33 |
|  1024 |           314,084 |           157,037 |      306.72 |      153.35 |

**i7i.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon 5th gen, local NVMe)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           255,048 |           127,272 |        3.89 |        1.94 |
|    64 |           241,260 |           120,698 |       14.72 |        7.36 |
|   256 |           231,766 |           115,907 |       56.58 |       28.29 |
|   512 |           230,246 |           115,147 |      112.42 |       56.22 |
|  1024 |           235,690 |           117,719 |      230.16 |      114.95 |

### High Single-Threaded Performance

**z1d.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon Scalable)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           223,980 |           109,128 |        3.41 |        1.66 |
|    64 |           252,412 |           126,205 |       15.40 |        7.70 |
|   256 |           242,272 |           121,162 |       59.14 |       29.58 |
|   512 |           250,684 |           125,318 |      122.40 |       61.19 |
|  1024 |           267,120 |           133,591 |      260.85 |      130.45 |
