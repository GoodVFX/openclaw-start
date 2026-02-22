# OpenClaw 故障排除

## 网关无法启动

### 端口 18789 已被占用
```bash
lsof -i :18789          # 检查端口使用情况
kill -9 <PID>           # 终止进程
```

### 检查日志
```bash
openclaw logs --follow              # 实时日志
tail -f /tmp/openclaw/openclaw-*.log # 日志文件
cat /tmp/openclaw-gateway.log        # 启动日志
```

### 验证配置
```bash
openclaw config show
```

## 钉钉连接问题

### 验证钉钉凭据配置
```bash
openclaw config get channels.dingtalk-connector
```

### 检查日志中的钉钉 Stream 状态
查找：`[dingtalk-connector] 钉钉 Stream 客户端已连接`

### 确保网络连通性
```bash
ping open.dingtalk.com
curl -I https://open.dingtalk.com
```

## SystemD 服务设置（推荐用于持久化运行）

### 安装为 systemd 服务
```bash
openclaw gateway install
systemctl --user start openclaw-gateway.service
systemctl --user enable openclaw-gateway.service  # 开机自动启动
```

### 检查服务状态
```bash
systemctl --user status openclaw-gateway.service
```

## 常见状态解读

| 网关状态 | 含义 | 操作 |
|---------------|---------|--------|
| `reachable Xms` | 正常运行 | 无需操作 |
| `unreachable (ECONNREFUSED)` | 未运行 | 启动网关 |
| `unreachable (timeout)` | 运行中但无响应 | 检查日志，重启 |
