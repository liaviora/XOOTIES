#!/system/bin/sh

MODDIR=${0%/*}

spectrum_fkm_setup() {
if [ "$(getprop sys.boot_completed)" != "1" ]; then
    if [ ! -f /data/property/persist.spectrum.profile ]; then
		setprop persist.spectrum.profile 1
    fi

    if [ ! -f /data/property/persist.fku.profiles ]; then
		setprop persist.fku.profiles 1
    fi
    setprop fku.profiles 1
fi
}

set_props() {
     resetprop -v -n sys.lmk.minfree_levels "1536:0,2048:108,4096:217,5120:511,15360:956,23040:1000"
	 resetprop -v -n ro.lmk.use_minfree_levels true
	 resetprop -v -n ro.lmk.use_psi false
	 resetprop -v -n ro.lmk.config_low_ram false
	 resetprop -v -n ro.lmk.debug false
	 resetprop -v -n ro.lmk.kill_timeout_ms 0
	 resetprop -v -n ro.lmk.low 1001
	 resetprop -v -n ro.lmk.medium 900
	 resetprop -v -n ro.lmk.critical 0
	 resetprop -v -n ro.lmk.critical_upgrade false
	 resetprop -v -n ro.lmk.upgrade_pressure 100
	 resetprop -v -n ro.lmk.doenrade_pressure 100
	 resetprop -v -n ro.lmk.kill_heaviest_task true
}

  set_props &
  spectrum_fkm_setup &

exit 0
