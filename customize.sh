#!/system/bin/sh
# ============================================
# MCC Changer - customize.sh
# 模块安装时执行
# ============================================

ui_print "========================================="
ui_print "  MCC Changer v1.0"
ui_print "  运营商国家码修改模块"
ui_print "========================================="

# 检查 Magisk 版本
if [ "$MAGISK_VER_CODE" -lt 23000 ]; then
    ui_print "! 需要 Magisk 23.0 或更高版本"
    ui_print "! 当前版本: $MAGISK_VER ($MAGISK_VER_CODE)"
    abort "! 安装中止"
fi

# 确保 webroot 权限
MODDIR="${0%/*}"
if [ -d "$MODDIR/webroot" ]; then
    set_perm_recursive "$MODDIR/webroot" 0 0 0755 0644
    ui_print "- webroot 权限已配置"
fi

# 如果配置文件不存在，创建默认配置
CONFIG_FILE="/data/local/tmp/mcc_changer.conf"
if [ ! -f "$CONFIG_FILE" ]; then
    ui_print "- 创建默认配置文件..."
    cat > "$CONFIG_FILE" << 'CONFEOF'
# MCC Changer 配置文件
# 修改此文件后重启手机生效
# 可选的ISO代码: us jp kr uk tw sg hk ca au de fr ...
# MCC/MNC 查询: https://www.mcc-mnc.com/

ISO_COUNTRY=us
MCC=310
MNC=260
OPERATOR_NAME=T-Mobile
CONFEOF
    chmod 644 "$CONFIG_FILE"
    ui_print "- 配置文件已创建: $CONFIG_FILE"
else
    ui_print "- 配置文件已存在，跳过创建"
fi

ui_print "- 当前配置的国家码: $(grep ISO_COUNTRY "$CONFIG_FILE" | cut -d= -f2)"
ui_print "========================================="
ui_print "  可视化配置: 打开 KsuWebUI App 即可"
ui_print "  手动配置: 编辑 /data/local/tmp/mcc_changer.conf"
ui_print "  修改配置后重启手机生效"
ui_print "========================================="
