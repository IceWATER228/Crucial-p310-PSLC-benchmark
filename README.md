# Crucial P310 500GB NVMe SSD — Sustained Write & pSLC Cache Degradation Benchmark

Reproducibility package for the empirical study analyzing dynamic pseudo-SLC (pSLC) cache exhaustion, sustained post-cache throughput drops, and tail-latency spikes on a DRAM-less QLC NVMe drive (**Crucial P310 500GB**).

## Repository Structure
* `scripts/` — PowerShell automation scripts used to execute sequential FIO workloads and log telemetry.
* `logs/` — Raw FIO benchmark output logs across fresh-drive and 85%-filled states.

## Test Environment
* **System:** Acer Predator Helios Neo 16S AI (PHN16S-71)
* **CPU / RAM:** Intel Core Ultra 9 275HX / 32 GB DDR5-6400
* **DUT (Drive Under Test):** Crucial P310 500GB M.2 PCIe NVMe SSD (QLC, DRAM-less)
* **Benchmarking Tool:** Flexible I/O Tester (FIO)

## Authors
* Kirill Nazarenko
* Nikita Lebedynskyi
