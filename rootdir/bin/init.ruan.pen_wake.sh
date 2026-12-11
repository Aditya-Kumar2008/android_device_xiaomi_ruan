#!/vendor/bin/sh
PEN=/vendor/bin/xiaomi-pen
KEEP=120
EVERY=3

sleep 10

cyc() { "$PEN" disconnected; sleep 0.1; "$PEN" connected; }
now() { read up _ < /proc/uptime; echo "${up%.*}"; }

last=$(getprop vendor.pen.active)
idle_since=0
lastcyc=0

while true; do
    cur=$(getprop vendor.pen.active)
    t=$(now)
    if [ "$cur" = "1" ]; then
        if [ "$last" != "1" ]; then
            if [ $((t - idle_since)) -gt $KEEP ] && [ "$(getprop vendor.pen.state)" = "connected" ]; then
                cyc
            fi
        fi
    else
        if [ "$last" = "1" ]; then
            idle_since=$t
            lastcyc=$t
        elif [ $((t - idle_since)) -le $KEEP ] && [ $((t - lastcyc)) -ge $EVERY ] \
             && [ "$(getprop vendor.pen.state)" = "connected" ]; then
            cyc
            lastcyc=$t
        fi
    fi
    last=$cur
    if [ "$(getprop vendor.pen.state)" = "connected" ]; then sleep 0.5; else sleep 2; fi
done
