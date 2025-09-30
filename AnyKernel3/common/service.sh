#!/bin/sh

MODDIR=${0%/*}

find /data/adb/ksu/log -type f -name "*.old.log" -delete
# echo "disabled" | tee /sys/class/thermal/thermal_zone*/mode
echo "0" | tee /sys/class/kgsl/kgsl-3d0/throttling

profile_setup() {
	sleep 15
	echo "0" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/up_rate_limit_us
	echo "20000" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/down_rate_limit_us
	echo "0" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/up_rate_limit_us
	echo "20000" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/down_rate_limit_us
	echo "0" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/up_rate_limit_us
	echo "20000" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/down_rate_limit_us
	echo "1785600" > /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq
	echo "2419200" > /sys/devices/system/cpu/cpu4/cpufreq/scaling_max_freq
	echo "2841600" > /sys/devices/system/cpu/cpu7/cpufreq/scaling_max_freq
	echo "1478400" > /sys/module/cpu_input_boost/parameters/input_boost_freq_lp
	echo "1286400" > /sys/module/cpu_input_boost/parameters/input_boost_freq_hp
	echo "1286400" > /sys/module/cpu_input_boost/parameters/input_boost_freq_gold
	echo "1" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/pl
	echo "2" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/bit_shift1
	echo "2" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/bit_shift1_2
	echo "10" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/bit_shift2
	echo "25" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/target_load1
	echo "75" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/target_load2
	echo "844800" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/silver_suspend_max_freq
	echo "825600" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/gold_suspend_max_freq
	echo "1" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/pl
	echo "2" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/bit_shift1
	echo "2" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/bit_shift1_2
	echo "10" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/bit_shift2
	echo "25" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/target_load1
	echo "75" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/target_load2
	echo "844800" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/silver_suspend_max_freq
	echo "825600" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/gold_suspend_max_freq
	echo "1" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/pl
	echo "2" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/bit_shift1
	echo "2" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/bit_shift1_2
	echo "10" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/bit_shift2
	echo "25" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/target_load1
	echo "75" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/target_load2
	echo "Y" > /sys/module/workqueue/parameters/power_efficient
	echo "1478400" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/hispeed_freq
	echo "1612800" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/hispeed_freq
	echo "1612800" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/hispeed_freq
}

cpu_min_setup() {
	SilverMin=350000
	GoldMin=710400
	PrimeMin=825600
	GpuMinFreq=245
	echo $SilverMin > /sys/module/cpu_input_boost/parameters/input_boost_freq_lp
	echo $GoldMin > /sys/module/cpu_input_boost/parameters/input_boost_freq_hp
	echo $PrimeMin > /sys/module/cpu_input_boost/parameters/input_boost_freq_gold
	echo $SilverMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_lp
	echo $SilverMin > /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq
	echo $GoldMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_perf
	echo $GoldMin > /sys/devices/system/cpu/cpu4/cpufreq/scaling_min_freq
	echo $PrimeMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_gold
	echo $PrimeMin > /sys/devices/system/cpu/cpu7/cpufreq/scaling_min_freq
	echo $GpuMinFreq > /sys/module/cpu_input_boost/parameters/gpu_min_freq
}

sleep_setup() {
	echo "245" > /sys/module/cpu_input_boost/parameters/gpu_sleep_freq
}

boost_setup() {
for device in /sys/devices/platform/soc; do
	for llccbw in $device/*cpu-llcc-ddr-bw/devfreq/*cpu-llcc-ddr-bw; do
		echo "1720 2929 3879 5931 6881 8136" > $llccbw/bw_hwmon/mbps_zones
		echo "8136" > $llccbw/max_freq
	done
        for npubw in $device/*npu-npu-ddr-bw/devfreq/*npu-npu-ddr-bw; do
		echo "1720 2929 3879 5931 6881 8136" > $npubw/bw_hwmon/mbps_zones
	done
done
	echo "225" > /sys/module/cpu_input_boost/parameters/gpu_boost_freq
	echo "1720" > /sys/class/devfreq/soc:qcom,cpu0-llcc-ddr-lat/min_freq
	echo "1720" > /sys/class/devfreq/soc:qcom,cpu4-llcc-ddr-lat/min_freq
	echo "1720" > /sys/class/devfreq/soc:qcom,cpu7-llcc-ddr-lat/min_freq
	echo "1612800000" > /sys/class/devfreq/soc:qcom,cpu0-cpu-l3-lat/min_freq
	echo "1612800000" > /sys/class/devfreq/soc:qcom,cpu4-cpu-l3-lat/min_freq
	echo "1612800000" > /sys/class/devfreq/soc:qcom,cpu7-cpu-l3-lat/min_freq
	echo "-20" > /sys/module/cpu_input_boost/parameters/flex_stune_boost_offset
	echo "500" > /sys/module/cpu_input_boost/parameters/input_boost_duration
	echo "500" > /sys/module/devfreq_boost/parameters/input_boost_duration
	echo "500" > /sys/module/devfreq_boost_ddr/parameters/input_boost_ddr_duration
	echo "500" > /sys/module/devfreq_boost_gpu/parameters/input_boost_gpu_duration
	echo "15258" > /sys/module/devfreq_boost/parameters/devfreq_boost_freq
	echo "15258" > /sys/module/devfreq_boost/parameters/devfreq_boost_freq_low
	echo "8136" > /sys/module/devfreq_boost_ddr/parameters/devfreq_boost_ddr_freq
	echo "8136" > /sys/module/devfreq_boost_ddr/parameters/devfreq_boost_ddr_freq_low
	echo "8136" > /sys/module/devfreq_boost_gpu/parameters/devfreq_boost_gpu_freq
	echo "8136" > /sys/module/devfreq_boost_gpu/parameters/devfreq_boost_gpu_freq_low
	echo "500" > /sys/module/cpu_input_boost/parameters/stune_boost_extender_ms
	echo "250" > /sys/module/cpu_input_boost/parameters/max_stune_boost_extender_ms
	echo "1000" > /sys/module/cpu_input_boost/parameters/gpu_boost_extender_ms
	echo "1286400" > /sys/module/cpu_input_boost/parameters/flex_boost_freq_gold
	echo "1286400" > /sys/module/cpu_input_boost/parameters/flex_boost_freq_hp
	echo "1478400" > /sys/module/cpu_input_boost/parameters/flex_boost_freq_lp
	echo "10" > /sys/module/cpu_input_boost/parameters/flex_stune_boost_offset
	echo "40" > /sys/module/cpu_input_boost/parameters/base_stune_boost
	echo "25" > /sys/module/cpu_input_boost/parameters/input_stune_boost_offset
	echo "35" > /sys/module/cpu_input_boost/parameters/max_stune_boost_offset
	echo "Y" > /sys/module/cpu_input_boost/parameters/little_only
	echo "Y" > /sys/module/cpu_input_boost/parameters/boost_gold
	echo "2841600" > /sys/module/cpu_input_boost/parameters/max_boost_freq_gold
	echo "2419200" > /sys/module/cpu_input_boost/parameters/max_boost_freq_hp
	echo "1885600" > /sys/module/cpu_input_boost/parameters/max_boost_freq_lp
}

iosched_setup() {
for a in /sys/block/sd*/queue; do
	echo "cfq" > $a/scheduler
done
for i in /sys/block/*/queue; do
	echo "bfq" > $i/scheduler
	echo "0" > $i/add_random
     	echo "0" > $i/io_poll
     	echo "0" > $i/iostats
     	echo "0" > $i/nomerges
     	echo "10240" > $i/read_ahead_kb
     	echo "5" > $i/nr_requests
     	echo "0" > $i/rotational
     	echo "1" > $i/rq_affinity
     	echo "0" > $i/iosched/low_latency
     	echo "0" > $i/iosched/slice_async
     	echo "1" > $i/iosched/slice_async_rq
     	echo "1" > $i/iosched/slice_async_us
# Start Tuning CFQ for Fast Storage
	echo "0" > $i/iosched/slice_idle
	echo "64" > $i/iosched/quantum
	echo "1" > $i/iosched/group_idle
# End Tuning CFQ for Fast Storage
	echo "0" > $i/iosched/slice_idle_us
	echo "0" > $i/iosched/slice_sync
	echo "1" > $i/iosched/slice_sync_us
	echo "0" > $i/iosched/group_idle_us
done
}

vm_setup() {
        sleep 15
        echo "8192" > /proc/sys/vm/admin_reserve_kbytes
        echo "1" > /proc/sys/vm/compact_unevictable_allowed
        echo "5" > /proc/sys/vm/dirty_background_ratio
        echo "3000" > /proc/sys/vm/dirty_expire_centisecs
        echo "10" > /proc/sys/vm/dirty_ratio
        echo "500" > /proc/sys/vm/dirty_writeback_centisecs
        echo "43200" > /proc/sys/vm/dirtytime_expire_seconds
        echo "500" > /proc/sys/vm/extfrag_threshold
        echo "256	256	32	0	0" > /proc/sys/vm/lowmem_reserve_ratio
        echo "1048576" > /proc/sys/vm/max_map_count
        echo "67584" > /proc/sys/vm/min_free_kbytes
        echo "65536" > /proc/sys/vm/mmap_min_addr
        echo "24" > /proc/sys/vm/mmap_rnd_bits
        echo "16" > /proc/sys/vm/mmap_rnd_compat_bits
        echo "1" > /proc/sys/vm/oom_dump_tasks
        echo "1" > /proc/sys/vm/oom_kill_allocating_task
        echo "50" > /proc/sys/vm/overcommit_ratio
        echo "16" > /proc/sys/vm/page-cluster
        echo "1" > /proc/sys/vm/stat_interval
        echo "10" > /proc/sys/vm/swap_ratio
        echo "1" > /proc/sys/vm/swap_ratio_enable
        echo "10" > /proc/sys/vm/swappiness
        echo "131072" > /proc/sya/vm/user_reserve_kbytes
        echo "10" > /proc/sys/vm/vfs_cache_pressure
        echo "10" > /proc/sys/vm/watermark_scale_factor
}

fsync_setup() {
	echo "1" > /sys/kernel/dyn_fsync/Dyn_fsync_active
}

final_setup() {
for i in $(find /sys/ -name debug_mask); do
	echo "0" > $i
done
for i in $(find /sys/ -name debug_level); do
	echo "0" > $i
done
for i in $(find /sys/ -name edac_mc_log_ce); do
	echo "0" > $i
done
for i in $(find /sys/ -name edac_mc_log_ue); do
	echo "0" > $i
done
for i in $(find /sys/ -name enable_event_log); do
	echo "0" > $i
done
for i in $(find /sys/ -name log_ecn_error); do
	echo "0" > $i
done
for i in $(find /sys/ -name snapshot_crashdumper); do
	echo "0" > $i
done
if [ -e /sys/module/logger/parameters/log_mode ]; then
	echo "2" > /sys/module/logger/parameters/log_mode
fi;
	echo "0" > /sys/devices/system/cpu/cpu0/core_ctl/enable
	echo "0" > /sys/devices/system/cpu/cpu4/core_ctl/enable
	echo "1" > /sys/devices/system/cpu/cpu0/core_ctl/min_cpus
	echo "1" > /sys/devices/system/cpu/cpu4/core_ctl/min_cpus
	echo "4" > /sys/devices/system/cpu/cpu0/core_ctl/max_cpus
	echo "3" > /sys/devices/system/cpu/cpu4/core_ctl/max_cpus   
	echo "0" > /proc/sys/fs/dir-notfiy-enable
	echo "20" > /proc/sys/fs/lease-break-time
	sleep 1
	echo "80" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/hispeed_load
	echo "80" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/hispeed_load
	echo "80" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/hispeed_load
	echo "0" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/up_rate_limit_us
	echo "20000" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/down_rate_limit_us
	echo "0" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/up_rate_limit_us
	echo "20000" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/down_rate_limit_us
	echo "0" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/up_rate_limit_us
	echo "20000" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/down_rate_limit_us
	echo "1885600" > /sys/devices/system/cpu/cpu0/cpufreq/scaling_max_freq
	echo "2419200" > /sys/devices/system/cpu/cpu4/cpufreq/scaling_max_freq
	echo "2841600" > /sys/devices/system/cpu/cpu7/cpufreq/scaling_max_freq
	echo "1478400" > /sys/module/cpu_input_boost/parameters/input_boost_freq_lp
	echo "1286400" > /sys/module/cpu_input_boost/parameters/input_boost_freq_hp
	echo "1286400" > /sys/module/cpu_input_boost/parameters/input_boost_freq_gold
	echo "1" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/pl
	echo "2" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/bit_shift1
	echo "2" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/bit_shift1_2
	echo "10" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/bit_shift2
	echo "25" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/target_load1
	echo "75" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/target_load2
	echo "844800" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/silver_suspend_max_freq
	echo "825600" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/gold_suspend_max_freq
	echo "1" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/pl
	echo "2" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/bit_shift1
	echo "2" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/bit_shift1_2
	echo "10" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/bit_shift2
	echo "25" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/target_load1
	echo "75" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/target_load2
	echo "844800" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/silver_suspend_max_freq
	echo "825600" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/gold_suspend_max_freq
	echo "1" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/pl
	echo "2" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/bit_shift1
	echo "2" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/bit_shift1_2
	echo "10" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/bit_shift2
	echo "25" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/target_load1
	echo "75" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/target_load2
	echo "Y" > /sys/module/workqueue/parameters/power_efficient
	echo "1478400" > /sys/devices/system/cpu/cpu0/cpufreq/nindiLV/hispeed_freq
	echo "1612800" > /sys/devices/system/cpu/cpu4/cpufreq/nindiLV/hispeed_freq
	echo "1612800" > /sys/devices/system/cpu/cpu7/cpufreq/nindiLV/hispeed_freq
	echo $SilverMin > /sys/module/cpu_input_boost/parameters/input_boost_freq_lp
	echo $GoldMin > /sys/module/cpu_input_boost/parameters/input_boost_freq_hp
	echo $PrimeMin > /sys/module/cpu_input_boost/parameters/input_boost_freq_gold
	sleep 1
	echo $SilverMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_lp
	sleep 1
	echo $SilverMin > /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq
	sleep 1
	echo $GoldMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_perf
	sleep 1
	echo $GoldMin > /sys/devices/system/cpu/cpu4/cpufreq/scaling_min_freq
	sleep 1
	echo $PrimeMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_gold
	sleep 1
	echo $PrimeMin > /sys/devices/system/cpu/cpu7/cpufreq/scaling_min_freq
	echo $SilverMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_lp
	echo $SilverMin > /sys/devices/system/cpu/cpu0/cpufreq/scaling_min_freq
	echo $GoldMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_perf
	echo $GoldMin > /sys/devices/system/cpu/cpu4/cpufreq/scaling_min_freq
	echo $PrimeMin > /sys/module/cpu_input_boost/parameters/remove_input_boost_freq_gold
	echo $PrimeMin > /sys/devices/system/cpu/cpu7/cpufreq/scaling_min_freq
	echo "bbr" > /proc/sys/net/ipv4/tcp_congestion_control
}

disable_thermal() {
	sleep 15
	stop mi_thermald
	stop vendor.thermal-engine
	stop vendor.thermal-hal-1-0
}

optimized_dalvik_vm() {
   setprop dalvik.vm.bg-dex2oat-threads 0
   setprop dalvik.vm.boot-dex2oat-threads 0
   setprop dalvik.vm.dex2oat-Xms 128m
   setprop dalvik.vm.dex2oat-Xmx 256m
   setprop dalvik.vm.dex2oat-max-image-block-size 524288
   setprop dalvik.vm.dex2oat-minidebuginfo true
   setprop dalvik.vm.dex2oat-resolve-startup-strings true
   setprop dalvik.vm.dex2oat-threads 0
   setprop dalvik.vm.dexopt.secondary false # Default "true"
# Dalvik heap Configuration from me "Vuyume@Yume - 4096MB".
   setprop dalvik.vm.heapgrowthlimit 192m
   setprop dalvik.vm.heapmaxfree 16m
   setprop dalvik.vm.heapminfree 8m
   setprop dalvik.vm.heapsize 512m
   setprop dalvik.vm.heapstartsize 8m
   setprop dalvik.vm.heaptargetutilization 0.6
# ======================================
   setprop dalvik.vm.image-dex2oat-Xms 128m
   setprop dalvik.vm.image-dex2oat-Xmx 256m
   setprop dalvik.vm.image-dex2oat-threads 0
   setprop dalvik.vm.isa.arm.features default
   setprop dalvik.vm.isa.arm.variant cortex-a76
   setprop dalvik.vm.isa.arm64.features default
   setprop dalvik.vm.isa.arm64.variant generic
   setprop dalvik.vm.jitmaxsize 85m
   setprop dalvik.vm.jitprithreadweight 480
   setprop dalvik.vm.jitthreshold 1250
   setprop dalvik.vm.jittransitionweight 480
   setprop dalvik.vm.minidebuginfo false
   setprop dalvik.vm.usejit true
   setprop dalvik.vm.usejitprofiles false # Default "true"
   setprop persist.dalvik.vm.dex2oat-threads 0
   setprop persist.vm.stackdump.threshold 0
   setprop ro.boot.hypvm disable
   setprop ro.dalvik.vm.native.bridge 0

   setprop pm.dexopt.ab-ota speed-profile
   setprop pm.dexopt.bg-dexopt verify
   setprop pm.dexopt.boot verify
   setprop pm.dexopt.first-boot quicken
   setprop pm.dexopt.inactive verify
   setprop pm.dexopt.install verify
   setprop pm.dexopt.shared verify
   setprop pm.dexopt.disable_bg_dexopt true
   pm bg-dexopt-job --disable
}

setup() {
cpu_min_setup
profile_setup
sleep_setup
iosched_setup
fsync_setup
final_setup
boost_setup
disable_thermal
optimized_dalvik_vm
vm_setup
exit 0
}

setup
exit 0
