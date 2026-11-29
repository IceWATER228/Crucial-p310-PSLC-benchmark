# ==============================================================================
# Crucial P310 500GB NVMe SSD — Sustained Sequential Write & pSLC Cache Benchmark
# Reproducibility Script (Matches Appendix A)
# ==============================================================================

$FioPath = "C:\Program Files\fio\fio.exe"
$LogDir  = "C:\fio_logs"

New-Item -ItemType Directory -Force -Path $LogDir | Out-Null
Set-Location $LogDir

# ------------------------------------------------------------------------------
# 1. Baseline Sequential Write Test (0% Drive Occupancy)
# ------------------------------------------------------------------------------
& $FioPath --name=p310_0_percent `
           --filename=D\:\fio_test.bin `
           --ioengine=windowsaio `
           --direct=1 `
           --rw=write `
           --bs=1M `
           --numjobs=1 `
           --iodepth=32 `
           --size=110G `
           --write_bw_log=log_0 `
           --write_lat_log=log_0 `
           --log_avg_msec=1000

# ------------------------------------------------------------------------------
# 2. Cleanup, Re-TRIM, and Drive Pre-Conditioning (50% Occupancy)
# ------------------------------------------------------------------------------
Remove-Item D:\fio_test.bin -Force
Optimize-Volume -DriveLetter D -ReTrim -Verbose

& $FioPath --name=fill_50 `
           --filename=D\:\dummy_50.bin `
           --ioengine=windowsaio `
           --direct=1 `
           --rw=write `
           --bs=1M `
           --numjobs=1 `
           --iodepth=32 `
           --size=232G

# ------------------------------------------------------------------------------
# 3. Saturated Sequential Write Tests (50% and 85% Drive Occupancy)
# ------------------------------------------------------------------------------
# 50% Drive Occupancy Test
& $FioPath --name=p310_50_percent `
           --filename=D\:\fio_test.bin `
           --ioengine=windowsaio `
           --direct=1 `
           --rw=write `
           --bs=1M `
           --numjobs=1 `
           --iodepth=32 `
           --size=110G `
           --write_bw_log=log_50 `
           --write_lat_log=log_50 `
           --log_avg_msec=1000

# Pre-condition to 85% occupancy (keeping dummy_50.bin + adding dummy_85.bin)
Remove-Item D:\fio_test.bin -Force
& $FioPath --name=fill_85 `
           --filename=D\:\dummy_85.bin `
           --ioengine=windowsaio `
           --direct=1 `
           --rw=write `
           --bs=1M `
           --numjobs=1 `
           --iodepth=32 `
           --size=163G

# 85% Drive Occupancy Test
& $FioPath --name=p310_85_percent `
           --filename=D\:\fio_test.bin `
           --ioengine=windowsaio `
           --direct=1 `
           --rw=write `
           --bs=1M `
           --numjobs=1 `
           --iodepth=32 `
           --size=55G `
           --write_bw_log=log_85 `
           --write_lat_log=log_85 `
           --log_avg_msec=1000