#!/bin/bash
# 在后台启动 OpenClaw 网关并记录日志

LOG_FILE="/tmp/openclaw-gateway.log"

# 检查是否已在运行
if pgrep -f "openclaw-gateway" > /dev/null; then
    echo "{\"status\":\"already_running\",\"pid\":$(pgrep -f 'openclaw-gateway' | head -1)}"
    exit 0
fi

# 在后台启动网关
nohup openclaw gateway > "$LOG_FILE" 2>&1 &

# 等待启动
sleep 3

# 验证启动状态
if pgrep -f "openclaw-gateway" > /dev/null; then
    echo "{\"status\":\"started\",\"pid\":$(pgrep -f 'openclaw-gateway' | head -1),\"log\":\"$LOG_FILE\"}"
else
    echo "{\"status\":\"failed\",\"log\":\"$LOG_FILE\"}"
    exit 1
fi
