#!/system/bin/sh
# ============================================
# MCC Changer - action.sh
# 在 Magisk Manager 中点击模块时执行
# 用于手动刷新属性（无需重启）
# ============================================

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

# 强制覆盖所有属性
for slot in "" ".0" ".1" ".2"; do
    resetprop "gsm.sim.operator.numeric$slot" "$NUMERIC"
    resetprop "gsm.sim.operator.iso-country$slot" "$ISO"
    resetprop "gsm.sim.operator.alpha$slot" "$OP_NAME"
    resetprop "gsm.operator.numeric$slot" "$NUMERIC"
    resetprop "gsm.operator.iso-country$slot" "$ISO"
    resetprop "gsm.operator.alpha$slot" "$OP_NAME"
done

# 显示当前状态
echo ""
echo "==========================================="
echo "  MCC Changer - 手动刷新"
echo "==========================================="
echo "  目标国家: $ISO"
echo "  目标 MCC:  $MCC"
echo "  目标 MNC:  $MNC"
echo "  Numeric:   $NUMERIC"
echo "-------------------------------------------"
echo "  sim iso-country: $(getprop gsm.sim.operator.iso-country)"
echo "  sim numeric:     $(getprop gsm.sim.operator.numeric)"
echo "  operator iso:    $(getprop gsm.operator.iso-country)"
echo "  operator numeric:$(getprop gsm.operator.numeric)"
echo "==========================================="
echo "  如果显示的值未改变，请重启手机。"
echo "==========================================="
