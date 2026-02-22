# OpenClaw 启动

检查并启动 OpenClaw 网关及钉钉连接器。

## 工作流程

1. 检查状态：`openclaw status`
2. 如网关未运行，启动它：`scripts/start-gateway.sh`
3. 验证启动：`openclaw status`
4. 报告状态及访问地址

## 状态输出模板

```
OpenClaw 状态
┌─────────────┬──────────┐
│ 网关        │ ✅/❌     │
│ 钉钉        │ ✅/❌     │
│ 代理        │ X 活跃   │
└─────────────┴──────────┘

控制台: http://127.0.0.1:18789/
画布: http://127.0.0.1:18789/__openclaw__/canvas/
进程ID: XXXXX | 日志: /tmp/openclaw/openclaw-YYYY-MM-DD.log
```

## 故障排除

**网关无法启动？** 请参考 [references/troubleshooting.md](references/troubleshooting.md)

**常见问题：**
- 端口 18789 被占用：`lsof -i :18789`
- 查看日志：`openclaw logs --follow`
- 钉钉问题：查看故障排除指南

## 可选：持久化服务

开机自动启动：
```bash
openclaw gateway install
systemctl --user enable --now openclaw-gateway.service
```
