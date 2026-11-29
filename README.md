# Crucial P310 500GB NVMe SSD — Sustained Write & pSLC Cache Degradation Benchmark

Reproducibility package for the empirical study analyzing dynamic pseudo-SLC (pSLC) cache exhaustion, sustained post-cache throughput drops, and tail-latency spikes on a DRAM-less QLC NVMe drive (**Crucial P310 500GB**).

## Repository Structure
* `scripts/run_benchmark.ps1` — PowerShell automation script used to execute sequential FIO workloads and drive pre-conditioning across 0%, 50%, and 85% occupancy states (matches Appendix A).
* `fio_logs/` — Raw FIO bandwidth (`bw`), submission latency (`slat`), completion latency (`clat`), and total latency (`lat`) logs across 0%, 50%, and 85% drive fill states.
* `HWINFO logs/` — HWiNFO64 hardware sensor telemetry (`log1.CSV`–`log3.CSV`) tracking SSD temperature and write throughput during test runs.

## Test Environment
* **System:** Acer Predator Helios Neo 16S AI (PHN16S-71)
* **CPU / RAM:** Intel Core Ultra 9 275HX / 32 GB DDR5-6400
* **DUT (Drive Under Test):** Crucial P310 500GB M.2 PCIe NVMe SSD (QLC, DRAM-less)
* **Benchmarking & Telemetry Tools:** Flexible I/O Tester (FIO), HWiNFO64

## Authors
* Kirill Nazarenko
* Nikita Lebedynskyi
