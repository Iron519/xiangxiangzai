#!/bin/bash
# =============================================
# Cloudflare Tunnel 管理脚本
# 将本地 8099 端口通过 tunnel 映射到 goodfoodiron.cn
#
# 用法：
#   ./app/tunnel.sh setup    # 首次配置：修改端口并重启服务
#   ./app/tunnel.sh restart  # 日常重启：杀掉进程后重新启动
#   ./app/tunnel.sh          # 默认等同于 restart
# =============================================

ACTION="${1:-restart}"

if [ "$ACTION" = "setup" ]; then
    echo "=== 配置 Cloudflare Tunnel ==="
    sudo sed -i '' 's|http://127.0.0.1:3000|http://127.0.0.1:8099|' /etc/cloudflared/config.yml
    echo "=== 当前 tunnel 配置 ==="
    cat /etc/cloudflared/config.yml
    sudo killall cloudflared 2>/dev/null
    sleep 1
    sudo launchctl start com.cloudflare.cloudflared
    echo "=== cloudflared 已重启 ==="
    echo "访问 https://goodfoodiron.cn 即可打开 MyAgent 服务"

elif [ "$ACTION" = "restart" ]; then
    echo "=== 重启 Cloudflare Tunnel ==="
    sudo killall cloudflared 2>/dev/null
    sleep 1
    sudo launchctl start com.cloudflare.cloudflared
    echo "=== cloudflared 已通过 launchctl 重启 ==="
    echo "访问 https://goodfoodiron.cn 即可打开 MyAgent 服务"

else
    echo "用法: ./app/tunnel.sh [setup|restart]"
    exit 1
fi
