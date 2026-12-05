#!/vendor/bin/sh
SIZE_GB=$(getprop persist.sys.zram_size_gb)
case "$SIZE_GB" in
    2|4|6|8|12|16)
        swapoff /dev/block/zram0 2>/dev/null || true
        echo 1 > /sys/block/zram0/reset
        echo lz4 > /sys/block/zram0/comp_algorithm
        if [ -f /sys/block/zram0/use_dedup ]; then
            echo 1 > /sys/block/zram0/use_dedup
        fi
        echo "${SIZE_GB}G" > /sys/block/zram0/disksize
        mkswap /dev/block/zram0
        swapon /dev/block/zram0 -p 32758
        ;;
    *)
        ;;
esac
