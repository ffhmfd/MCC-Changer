#!/system/bin/sh
# ============================================
# MCC Changer - service.sh
# 开机完成后执行，持续监控确保属性不被覆盖
# ============================================

MODDIR=${0%/*}
CONFIG_FILE="/data/local/tmp/mcc_changer.conf"

ISO="us"
MCC="310"
MNC="260"
OP_NAME="T-Mobile"

if [ -f "$CONFIG_FILE" ]; then
    while IFS='=' read -r key value; do
        case "$key" in
            ISO_COUNTRY) ISO="$value" ;;
            MCC) MCC="$value" ;;
            MNC) MNC="$value" ;;
            OPERATOR_NAME) OP_NAME="$value" ;;
        esac
    done < "$CONFIG_FILE"
fi

NUMERIC="${MCC}${MNC}"

# 延时，等系统完全启动
sleep 10

# 持续检查并在被覆盖时重新设置（前60秒每5秒检查一次）
iteration=0
while [ $iteration -lt 12 ]; do
    current=$(getprop gsm.sim.operator.iso-country)
    if [ "$current" != "$ISO" ]; then
        for slot in "0" "1" "2"; do
            resetprop "gsm.sim.operator.numeric.$slot" "$NUMERIC" 2>/dev/null
            resetprop "gsm.sim.operator.iso-country.$slot" "$ISO" 2>/dev/null
            resetprop "gsm.sim.operator.alpha.$slot" "$OP_NAME" 2>/dev/null
            resetprop "gsm.operator.numeric.$slot" "$NUMERIC" 2>/dev/null
            resetprop "gsm.operator.iso-country.$slot" "$ISO" 2>/dev/null
            resetprop "gsm.operator.alpha.$slot" "$OP_NAME" 2>/dev/null
        done
        resetprop "gsm.sim.operator.numeric" "$NUMERIC" 2>/dev/null
        resetprop "gsm.sim.operator.iso-country" "$ISO" 2>/dev/null
        resetprop "gsm.sim.operator.alpha" "$OP_NAME" 2>/dev/null
        resetprop "gsm.operator.numeric" "$NUMERIC" 2>/dev/null
        resetprop "gsm.operator.iso-country" "$ISO" 2>/dev/null
        resetprop "gsm.operator.alpha" "$OP_NAME" 2>/dev/null
    fi
    iteration=$((iteration + 1))
    sleep 5
done

echo "[MCC-Changer] service.sh monitoring finished." >> /data/local/tmp/mcc_changer.log
