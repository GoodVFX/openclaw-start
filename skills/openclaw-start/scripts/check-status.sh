#!/bin/bash
# 检查 OpenClaw 网关状态并返回 JSON
# 返回: {"running": true/false, "reachable": true/false, "pid": number or null}

OUTPUT=$(openclaw status 2>&1)

# 检查网关是否可达
if echo "$OUTPUT" | grep -q "reachable"; then
    REACHABLE=true
    RUNNING=true
elif echo "$OUTPUT" | grep -q "unreachable.*ECONNREFUSED"; then
    REACHABLE=false
    RUNNING=false
else
    REACHABLE=false
    RUNNING=false
fi

# 获取进程 ID
if [ "$RUNNING" = true ]; then
    PID=$(pgrep -f "openclaw-gateway" | head -1)
else
    PID="null"
fi

echo "{\"running\":$RUNNING,\"reachable\":$REACHABLE,\"pid\":$PID}"
