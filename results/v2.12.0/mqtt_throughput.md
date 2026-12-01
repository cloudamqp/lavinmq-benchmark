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

Benchmark results for AWS instance types with LavinMQ version v2.12.0.

```shell
mqtt_bench.sh throughput -z 60 -x 1 -y 1 -s <size>
```

### CPU Optimized

**c8g.large** - 2 vCPU, 4 GiB RAM (ARM-based AWS Graviton4)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           335,218 |           167,613 |        5.11 |        2.55 |
|    64 |           328,076 |           164,049 |       20.02 |       10.01 |
|   256 |           323,294 |           161,600 |       78.92 |       39.45 |
|   512 |           314,704 |           157,282 |      153.66 |       76.79 |
|  1024 |           326,906 |           163,369 |      319.24 |      159.54 |

### High Single-Threaded Performance

**z1d.large** - 2 vCPU, 16 GiB RAM (AMD-based Intel Xeon Scalable)

|  Size | Avg. Publish Rate | Avg. Consume Rate |  Publish BW |  Consume BW |
|------:|------------------:|------------------:|------------:|------------:|
|    16 |           292,670 |           146,152 |        4.46 |        2.23 |
|    64 |           259,622 |           129,734 |       15.84 |        7.91 |
|   256 |           222,662 |           111,470 |       54.36 |       27.21 |
|   512 |           217,317 |           109,155 |      106.11 |       53.29 |
|  1024 |           223,534 |           111,954 |      218.29 |      109.33 |
