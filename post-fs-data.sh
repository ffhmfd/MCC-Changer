#!/system/bin/sh
# ============================================
# MCC Changer - post-fs-data.sh
# 在 /data 挂载后立即执行，早于所有 App 启动
# ============================================

MODDIR=${0%/*}
CONFIG_FILE="/data/local/tmp/mcc_changer.conf"

# ============ 加载配置 ============
# 从配置文件读取，如果不存在则使用默认值（美国）
ISO="us"
MCC="310"
MNC="260"
OP_NAME="T-Mobile"

if [ -f "$CONFIG_FILE" ]; then
    # 读取配置文件中的值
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

# ============ 使用 resetprop 设置属性 ============
set_props() {
    local slot

    # 针对所有可能的 SIM 卡槽 (0, 1, 2)
    for slot in "0" "1" "2"; do
        resetprop -n "gsm.sim.operator.numeric.$slot" "$NUMERIC"
        resetprop -n "gsm.sim.operator.iso-country.$slot" "$ISO"
        resetprop -n "gsm.sim.operator.iso-country.$slot" "$ISO"
        resetprop -n "gsm.sim.operator.alpha.$slot" "$OP_NAME"
    done

    # 无后缀版本（默认数据卡）
    resetprop -n "gsm.sim.operator.numeric" "$NUMERIC"
    resetprop -n "gsm.sim.operator.iso-country" "$ISO"
    resetprop -n "gsm.sim.operator.alpha" "$OP_NAME"

    # 网络运营商相关属性
    for slot in "0" "1" "2"; do
        resetprop -n "gsm.operator.numeric.$slot" "$NUMERIC"
        resetprop -n "gsm.operator.iso-country.$slot" "$ISO"
        resetprop -n "gsm.operator.alpha.$slot" "$OP_NAME"
    done

    resetprop -n "gsm.operator.numeric" "$NUMERIC"
    resetprop -n "gsm.operator.iso-country" "$ISO"
    resetprop -n "gsm.operator.alpha" "$OP_NAME"

    # persist 属性 (部分机型需要)
    resetprop -n "persist.vendor.radio.mcc" "$MCC"
    resetprop -n "persist.vendor.radio.mnc" "$MNC"
}

set_props

# 写入日志
echo "[MCC-Changer] Applied: ISO=$ISO MCC=$MCC MNC=$MNC Numeric=$NUMERIC" >> /data/local/tmp/mcc_changer.log
